package com.example.rp_music

import android.content.Context
import android.content.ContentUris
import android.media.MediaMetadataRetriever
import android.net.Uri
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.os.Build
import java.util.concurrent.Executors
import java.util.concurrent.ExecutorCompletionService

/** Discovery first, bounded metadata workers, and fingerprint cache reuse. */
class LibraryScanner(private val context: Context,
    private val progress: (Map<String, Any>) -> Unit) {
    private val extensions = setOf("mp3", "flac", "m4a", "mp4", "wav", "opus")
    fun scan(root: Uri, cached: List<Map<String, Any>>): Map<String, Any> {
        val tracks = mutableListOf<Map<String, Any>>()
        val known = cached.associateBy { it["id"] as String }
        val pending = java.util.ArrayDeque<Pair<String, String>>()
        val seen = mutableSetOf<String>()
        pending.add(DocumentsContract.getTreeDocumentId(root) to ".")
        var skipped = 0
        var publishedDiscovery = false
        val discovered = mutableListOf<Map<String, Any>>()
        fun publishDiscovery(finalBatch: Boolean = false) {
            if (discovered.isEmpty() && !finalBatch) return
            progress(mapOf("tracks" to discovered.toList(), "processed" to 0,
                "total" to if (finalBatch) tracks.size else 0,
                "discovery" to true, "append" to publishedDiscovery))
            publishedDiscovery = true
            discovered.clear()
        }
        fun reusable(file: Map<String, Any>): Map<String, Any>? {
            val old = known[file["id"]] ?: return null
            val modified = (file["modifiedMs"] as Number).toLong()
            return old.takeIf { old["metadataLoaded"] == true &&
                ((old["metadataVersion"] as? Number)?.toInt() ?: 0) >= 3 && modified > 0 &&
                (old["modifiedMs"] as? Number)?.toLong() == modified &&
                (old["size"] as? Number)?.toLong() == (file["size"] as Number).toLong() }
        }
        val columns = arrayOf(DocumentsContract.Document.COLUMN_DOCUMENT_ID,
            DocumentsContract.Document.COLUMN_DISPLAY_NAME, DocumentsContract.Document.COLUMN_MIME_TYPE,
            DocumentsContract.Document.COLUMN_SIZE, DocumentsContract.Document.COLUMN_LAST_MODIFIED)
        while (pending.isNotEmpty()) {
            val (documentId, folder) = pending.removeLast()
            if (!seen.add(documentId)) continue
            try {
                val children = DocumentsContract.buildChildDocumentsUriUsingTree(root, documentId)
                val cursor = context.contentResolver.query(children, columns, null, null, null)
                    ?: throw IllegalStateException("Carpeta no disponible")
                cursor.use {
                    while (it.moveToNext()) {
                        val id = it.getString(0)
                        val name = it.getString(1) ?: "Sin nombre"
                        if (it.getString(2) == DocumentsContract.Document.MIME_TYPE_DIR) {
                            pending.add(id to if (folder == ".") name else "$folder/$name"); continue
                        }
                        if (name.substringAfterLast('.', "").lowercase() !in extensions) continue
                        val uri = DocumentsContract.buildDocumentUriUsingTree(root, id)
                        tracks.add(mapOf("id" to uri.toString(), "title" to name.substringBeforeLast('.'),
                            "artist" to "Artista desconocido", "album" to "Sin álbum", "folder" to folder,
                            "durationMs" to 0L, "size" to if (it.isNull(3)) 0L else it.getLong(3),
                            "modifiedMs" to if (it.isNull(4)) 0L else it.getLong(4)))
                        val file = tracks.last()
                        val ready = reusable(file) ?: file
                        tracks[tracks.lastIndex] = ready
                        discovered.add(ready)
                        if (discovered.size >= 128) publishDiscovery()
                    }
                }
            } catch (e: Exception) { if (folder == ".") throw e; skipped++ }
        }
        publishDiscovery(finalBatch = true)
        val missing = tracks.indices.filter { reusable(tracks[it]) == null }
        if (missing.isNotEmpty()) {
            val workers = Executors.newFixedThreadPool(2)
            val completed = ExecutorCompletionService<TagResult>(workers)
            try {
                for (index in missing) {
                    val file = tracks[index]
                    completed.submit {
                        val (track, failed) = readTags(file)
                        TagResult(index, track, failed)
                    }
                }
                var batch = mutableListOf<Map<String, Any>>()
                var last = System.nanoTime()
                repeat(missing.size) { finished ->
                    val result = completed.take().get()
                    if (result.failed) skipped++
                    tracks[result.index] = result.track
                    batch.add(result.track)
                    if (batch.size >= 128 || System.nanoTime() - last >= 160_000_000L || finished == missing.lastIndex) {
                        progress(mapOf("tracks" to batch.toList(),
                            "processed" to tracks.size - missing.size + finished + 1,
                            "total" to tracks.size, "discovery" to false))
                        batch = mutableListOf()
                        last = System.nanoTime()
                    }
                }
            } finally { workers.shutdownNow() }
        }
        return mapOf("tracks" to tracks.sortedBy { (it["title"] as String).lowercase() }, "skipped" to skipped)
    }

    fun scanDevice(): Map<String, Any> {
        val modern = Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q
        val volumes = if (modern) MediaStore.getExternalVolumeNames(context)
            else setOf("external")
        val tracks = mutableListOf<Map<String, Any>>()
        var skipped = 0
        check(volumes.isNotEmpty()) { "Almacenamiento de audio no disponible" }
        for (volume in volumes) {
            val uri = MediaStore.Audio.Media.getContentUri(volume)
            val pathColumn = if (modern) MediaStore.MediaColumns.RELATIVE_PATH else "_data"
            val columns = arrayOf("_id", "_display_name", "title", "artist", "album",
                "duration", "_size", "date_modified", "track", pathColumn)
            val cursor = try {
                context.contentResolver.query(uri, columns + "genre", null, null, null)
            } catch (_: IllegalArgumentException) {
                context.contentResolver.query(uri, columns, null, null, null)
            }
            checkNotNull(cursor) { "Volumen de audio temporalmente no disponible" }
            cursor.use {
                while (it.moveToNext()) {
                    val name = it.getString(1) ?: continue
                    if (name.substringAfterLast('.', "").lowercase() !in extensions) continue
                    val relative = if (modern) it.getString(9)?.trimEnd('/') ?: "" else {
                        val absolute = it.getString(9) ?: ""
                        val storage = android.os.Environment.getExternalStorageDirectory().path
                        absolute.removePrefix("$storage/").substringBeforeLast('/', "")
                    }
                    val storageKey = if (volume == "external_primary" || !modern) "primary" else volume
                    val number = it.getInt(8)
                    tracks.add(mapOf(
                        "id" to ContentUris.withAppendedId(uri, it.getLong(0)).toString(),
                        "title" to (it.getString(2)?.takeIf { name -> name.isNotBlank() } ?: name.substringBeforeLast('.')),
                        "artist" to (it.getString(3)?.takeIf { name -> name.isNotBlank() && name != "<unknown>" } ?: "Artista desconocido"),
                        "album" to (it.getString(4)?.takeIf { name -> name.isNotBlank() && name != "<unknown>" } ?: "Sin álbum"),
                        "durationMs" to it.getLong(5), "size" to it.getLong(6),
                        "modifiedMs" to (it.getLong(7) * 1000),
                        "trackNumber" to (number % 1000), "discNumber" to (number / 1000),
                        "folder" to "$storageKey:$relative", "metadataLoaded" to true,
                        "metadataVersion" to 3,
                        "genre" to (if (it.columnCount > 10) it.getString(10).orEmpty() else ""),
                    ))
                }
            }
        }
        check(volumes.isEmpty() || skipped < volumes.size)
        return mapOf("tracks" to tracks, "skipped" to skipped)
    }

    private data class TagResult(val index: Int, val track: Map<String, Any>, val failed: Boolean)

    private fun readTags(file: Map<String, Any>): Pair<Map<String, Any>, Boolean> {
        // Reuse Android's media index when the granted document can be mapped.
        // No broad media permission is requested; unsupported providers fall back.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                val mediaUri = MediaStore.getMediaUri(context, Uri.parse(file["id"] as String))
                if (mediaUri != null) {
                    val columns = arrayOf(MediaStore.Audio.Media.TITLE, MediaStore.Audio.Media.ARTIST,
                        MediaStore.Audio.Media.ALBUM, MediaStore.Audio.Media.DURATION, "album_artist", MediaStore.Audio.Media.TRACK, "genre")
                    context.contentResolver.query(mediaUri, columns, null, null, null)?.use { cursor ->
                        if (cursor.moveToFirst() && !cursor.isNull(3) && cursor.getLong(3) > 0) {
                            val data = file.toMutableMap()
                            for ((index, field) in listOf("title", "artist", "album").withIndex()) {
                                cursor.getString(index)?.takeIf { it.isNotBlank() && it != "<unknown>" }?.let { data[field] = it }
                            }
                            cursor.getString(4)?.takeIf { it.isNotBlank() && it != "<unknown>" }?.let { data["albumArtist"] = it }
                            data["genre"] = cursor.getString(6).orEmpty()
                            val track = cursor.getInt(5)
                            data["trackNumber"] = track % 1000
                            data["discNumber"] = track / 1000
                            data["durationMs"] = cursor.getLong(3)
                            data["metadataLoaded"] = true
                            data["metadataVersion"] = 3
                            return data to false
                        }
                    }
                }
            } catch (e: Exception) { /* Fall back to the granted document itself. */ }
        }
        val retriever = MediaMetadataRetriever()
        try {
            retriever.setDataSource(context, Uri.parse(file["id"] as String))
            val data = file.toMutableMap()
            for ((field, key) in listOf("title" to MediaMetadataRetriever.METADATA_KEY_TITLE,
                "artist" to MediaMetadataRetriever.METADATA_KEY_ARTIST, "album" to MediaMetadataRetriever.METADATA_KEY_ALBUM, "albumArtist" to MediaMetadataRetriever.METADATA_KEY_ALBUMARTIST,
                "genre" to MediaMetadataRetriever.METADATA_KEY_GENRE)) {
                retriever.extractMetadata(key)?.takeIf { it.isNotBlank() }?.let { data[field] = it }
            }
            data["trackNumber"] = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_CD_TRACK_NUMBER)?.substringBefore("/")?.toIntOrNull() ?: 0
            data["discNumber"] = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DISC_NUMBER)?.substringBefore("/")?.toIntOrNull() ?: 0
            data["durationMs"] = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)?.toLongOrNull() ?: 0L
            data["metadataLoaded"] = true
            data["metadataVersion"] = 3
            return data to false
        } catch (e: Exception) { return file to true }
        finally { retriever.release() }
    }
}
