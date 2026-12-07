package com.example.rp_music

import android.app.Activity
import android.Manifest
import android.app.NotificationManager
import android.content.pm.PackageManager
import android.os.Build
import android.provider.Settings
import android.content.Intent
import android.content.ClipData
import android.media.MediaMetadataRetriever
import android.net.Uri
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

class MainActivity : AudioServiceActivity() {
    private lateinit var updates: AppUpdates
    private var writeRequest: MethodChannel.Result? = null
    private var writeRoot: Uri? = null
    private var picker: MethodChannel.Result? = null
    private var persistPickedFolder = true
    private var deviceAudioRequest: MethodChannel.Result? = null
    private var notificationRequest: MethodChannel.Result? = null
    private val worker = Executors.newSingleThreadExecutor()
    private var playerCutoutMode: Int? = null
    private var restoredBars: Int? = null
    private var restoredBehavior = 0
    private val mixerInputs = mutableMapOf<Int, android.os.ParcelFileDescriptor>()
    private val waveWorker = Executors.newSingleThreadExecutor()
    private val wavePreviewWorker = Executors.newSingleThreadExecutor()
    private val artworkWorker = Executors.newFixedThreadPool(2)


    override fun configureFlutterEngine(engine: FlutterEngine) {
        super.configureFlutterEngine(engine)
        registerAudioOutput(this, engine.dartExecutor.binaryMessenger)
        registerLauncherIcon(this, engine.dartExecutor.binaryMessenger)
        val mediaTools = MediaToolsBridge(this, worker)
        MethodChannel(engine.dartExecutor.binaryMessenger, "rp_music/media_tools").setMethodCallHandler(mediaTools::handle)
        updates = AppUpdates(this, worker)
        MethodChannel(engine.dartExecutor.binaryMessenger, "rp_music/updates").setMethodCallHandler(updates::handle)
        MethodChannel(engine.dartExecutor.binaryMessenger, "rp_music/system").setMethodCallHandler { call, result ->
            when (call.method) {
                "playerImmersive" -> {
                    val showPlayer = call.arguments == true
                    if (Build.VERSION.SDK_INT >= 28) {
                        val params = window.attributes
                        if (showPlayer && playerCutoutMode == null) {
                            playerCutoutMode = params.layoutInDisplayCutoutMode
                            params.layoutInDisplayCutoutMode = if (Build.VERSION.SDK_INT >= 30)
                                android.view.WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS
                            else android.view.WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
                            window.attributes = params
                        } else if (!showPlayer) {
                            playerCutoutMode?.let { params.layoutInDisplayCutoutMode = it; window.attributes = params }
                            playerCutoutMode = null
                        }
                    }
                    val decor = window.decorView
                    if (Build.VERSION.SDK_INT >= 30) {
                        val bars = android.view.WindowInsets.Type.systemBars()
                        val controller = window.insetsController
                        if (showPlayer && restoredBars == null) {
                            val insets = decor.rootWindowInsets
                            val visible = listOf(android.view.WindowInsets.Type.statusBars(), android.view.WindowInsets.Type.navigationBars())
                                .filter { insets?.isVisible(it) != false }.fold(0) { mask, type -> mask or type }
                            restoredBars = visible
                            restoredBehavior = controller?.systemBarsBehavior ?: 0
                            controller?.systemBarsBehavior = android.view.WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
                            controller?.hide(bars)
                        } else if (!showPlayer) {
                            restoredBars?.let { controller?.show(it); controller?.systemBarsBehavior = restoredBehavior }
                            restoredBars = null
                        }
                    } else {
                        @Suppress("DEPRECATION")
                        if (showPlayer && restoredBars == null) {
                            restoredBars = decor.systemUiVisibility
                            decor.systemUiVisibility = decor.systemUiVisibility or android.view.View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY or android.view.View.SYSTEM_UI_FLAG_FULLSCREEN or android.view.View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        } else if (!showPlayer) {
                            restoredBars?.let { decor.systemUiVisibility = it }
                            restoredBars = null
                        }
                    }
                    result.success(null)
                }
                "shareRewind" -> {
                    val bytes = call.argument<ByteArray>("bytes")
                    if (bytes == null) {
                        result.error("image", "Falta la imagen", null)
                    } else worker.execute {
                        try {
                            val dir = java.io.File(cacheDir, "media_tools/rewind").apply { mkdirs() }
                            dir.listFiles()?.filter { System.currentTimeMillis() - it.lastModified() > 86400000 }?.forEach { it.delete() }
                            val file = java.io.File.createTempFile("RP-Rewind-", ".png", dir)
                            file.writeBytes(bytes)
                            val uri = androidx.core.content.FileProvider.getUriForFile(this, "$packageName.media_tools", file)
                            runOnUiThread {
                                try {
                                    val send = Intent(Intent.ACTION_SEND).setType("image/png")
                                        .putExtra(Intent.EXTRA_STREAM, uri).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                                    send.clipData = ClipData.newRawUri("RP Rewind", uri)
                                    startActivity(Intent.createChooser(send, "Compartir RP Rewind"))
                                    result.success(null)
                                } catch (e: Exception) { result.error("share", e.message, null) }
                            }
                        } catch (e: Exception) { runOnUiThread { result.error("image", e.message, null) } }
                    }
                }
                "openProjectLink" -> {
                    val url = when (call.argument<String>("destination")) {
                        "profile" -> "https://github.com/Joao-s02"
                        "santander" -> "https://github.com/Santander2023"
                        "jhon" -> "https://github.com/jhon-mvp25X"
                        "source" -> "https://github.com/Joao-s02/rp_music"
                        "issues" -> "https://github.com/Joao-s02/rp_music/issues"
                        else -> null
                    }
                    if (url == null) {
                        result.error("url", "Enlace no permitido", null)
                    } else {
                        try {
                            startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                            result.success(null)
                        } catch (_: android.content.ActivityNotFoundException) {
                            result.error("browser", "No se pudo abrir el navegador", null)
                        }
                    }
                }
                "shareTrack" -> {
                    val uri = Uri.parse(call.argument<String>("id").orEmpty())
                    if (uri.scheme != "content" || uri.authority.isNullOrEmpty()) {
                        result.error("invalid_track", "No se encontró un archivo de audio local.", null)
                    } else {
                        worker.execute {
                            try {
                                checkNotNull(contentResolver.openAssetFileDescriptor(uri, "r")).close()
                                val mime = contentResolver.getType(uri)
                                    ?.takeIf { it.startsWith("audio/") } ?: "audio/*"
                                runOnUiThread {
                                    try {
                                        val send = Intent(Intent.ACTION_SEND).apply {
                                            type = mime
                                            putExtra(Intent.EXTRA_STREAM, uri)
                                            clipData = ClipData.newRawUri("Canción", uri)
                                            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                                        }
                                        startActivity(Intent.createChooser(send, "Compartir canción"))
                                        result.success(null)
                                    } catch (e: Exception) {
                                        result.error("share_unavailable", "No se pudo abrir el selector para compartir.", null)
                                    }
                                }
                            } catch (e: Exception) {
                                runOnUiThread {
                                    result.error("track_unreadable", "No se pudo leer el archivo de la canción.", null)
                                }
                            }
                        }
                    }
                }
                "connectWidget" -> {
                    val manager = android.appwidget.AppWidgetManager.getInstance(this)
                    if (manager.getAppWidgetIds(android.content.ComponentName(this, MusicWidget::class.java)).isNotEmpty()) MusicWidget.observe(applicationContext)
                    result.success(null)
                }
                "pinWidget" -> {
                    val manager = android.appwidget.AppWidgetManager.getInstance(this)
                    result.success(Build.VERSION.SDK_INT >= 26 && manager.isRequestPinAppWidgetSupported && manager.requestPinAppWidget(android.content.ComponentName(this, MusicWidget::class.java), null, null))
                }
                "notificationsEnabled" -> result.success(notificationsEnabled())
                "playbackDiagnostics" -> {
                    val manager = getSystemService(NotificationManager::class.java)
                    val notifications = manager.activeNotifications.filter { it.notification.category == "transport" }
                    val channel = if (Build.VERSION.SDK_INT >= 26) manager.getNotificationChannel("rp_music.playback") else null
                    result.success(mapOf(
                        "notificationsEnabled" to notificationsEnabled(),
                        "android" to Build.VERSION.RELEASE,
                        "api" to Build.VERSION.SDK_INT,
                        "manufacturer" to Build.MANUFACTURER,
                        "model" to Build.MODEL,
                        "batteryUnrestricted" to getSystemService(android.os.PowerManager::class.java).isIgnoringBatteryOptimizations(packageName),
                        "mediaNotifications" to notifications.size,
                        "channelImportance" to channel?.importance,
                        "hasMediaSession" to notifications.any { it.notification.extras.containsKey("android.mediaSession") },
                        "foreground" to notifications.any { (it.notification.flags and android.app.Notification.FLAG_FOREGROUND_SERVICE) != 0 },
                        "ongoing" to notifications.any { (it.notification.flags and android.app.Notification.FLAG_ONGOING_EVENT) != 0 }
                    ))
                }
                "testWidgetState" -> {
                    if ((applicationInfo.flags and android.content.pm.ApplicationInfo.FLAG_DEBUGGABLE) != 0) result.success(MusicWidget.diagnostics(this))
                    else result.notImplemented()
                }
                "testWidgetControl" -> {
                    if ((applicationInfo.flags and android.content.pm.ApplicationInfo.FLAG_DEBUGGABLE) != 0) {
                        val command = call.argument<String>("command")
                        if (command !in setOf("toggle", "previous", "next")) result.error("command", "Acción inválida", null)
                        else MusicWidget.observe(applicationContext, command) { result.success(null) }
                    } else result.notImplemented()
                }
                "testMoveToBackground" -> {
                    if ((applicationInfo.flags and android.content.pm.ApplicationInfo.FLAG_DEBUGGABLE) != 0) {
                        moveTaskToBack(true); result.success(null)
                    } else result.notImplemented()
                }
                "batterySettings" -> {
                    startActivity(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)); result.success(null)
                }
                "keepScreenOn" -> {
                    val enabled = call.arguments == true
                    if (enabled) window.addFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    else window.clearFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    result.success(null)
                }
                "notificationSettings" -> {
                    val intent = if (Build.VERSION.SDK_INT >= 26) {
                        Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                    } else Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName"))
                    startActivity(intent); result.success(null)
                }
                "requestNotifications" -> {
                    val prefs = getSharedPreferences("system_permissions", MODE_PRIVATE)
                    val firstLaunch = call.argument<Boolean>("firstLaunch") == true
                    if (Build.VERSION.SDK_INT < 33 || checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED ||
                        (firstLaunch && prefs.getBoolean("notificationAsked", false))) {
                        result.success(notificationsEnabled())
                    } else if (notificationRequest != null) {
                        result.success(notificationsEnabled())
                    } else {
                        notificationRequest = result
                        prefs.edit().putBoolean("notificationAsked", true).apply()
                        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 811)
                    }
                }
                else -> result.notImplemented()
            }
        }
        val channel = MethodChannel(engine.dartExecutor.binaryMessenger, "rp_music/library")
        channel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "decodeMixerOverview", "decodeMixerWaveform" -> (if (call.hasArgument("startMs")) wavePreviewWorker else waveWorker).execute {
                        val analysis = runCatching {
                            val estimator = if (call.method == "decodeMixerOverview") MixerKeyEstimator() else null
                            val duration = call.argument<Int>("durationMs")!!
                            val peaks = decodeMixerWaveform(this, call.argument<String>("id")!!, duration,
                                call.argument<Int>("startMs") ?: 0, call.argument<Int>("endMs") ?: duration, estimator)
                            if (estimator != null && peaks != null) mapOf("peaks" to peaks, "key" to estimator.result()) else peaks
                        }.getOrNull()
                        runOnUiThread { result.success(analysis) }
                    }
                    "openMixerInput" -> worker.execute {
                        try {
                            val uri = Uri.parse(call.argument<String>("id").orEmpty())
                            require(uri.scheme == "content")
                            val input = requireNotNull(contentResolver.openFileDescriptor(uri, "r"))
                            runOnUiThread { mixerInputs[input.fd] = input; result.success(input.fd) }
                        } catch (e: Exception) { runOnUiThread { result.error("mixer_input", e.message, null) } }
                    }
                    "closeMixerInput" -> {
                        mixerInputs.remove(call.argument<Int>("fd"))?.close()
                        result.success(null)
                    }
                    "lyricsFile" -> worker.execute {
                        var temporary: java.io.File? = null
                        try {
                            val uri = Uri.parse(call.argument<String>("id")!!)
                            require(uri.scheme == "content")
                            val directory = java.io.File(cacheDir, "lyrics_read").apply { mkdirs() }
                            // Clean interrupted reads without deleting a current reader's file.
                            directory.listFiles()?.filter { System.currentTimeMillis() - it.lastModified() > 3600000 }?.forEach { it.delete() }
                            val copy = java.io.File.createTempFile("tags", ".audio", directory)
                            temporary = copy
                            val deadline = android.os.SystemClock.elapsedRealtime() + 30000
                            contentResolver.openInputStream(uri)!!.use { input ->
                                copy.outputStream().use { output ->
                                    val buffer = ByteArray(65536)
                                    var total = 0L
                                    while (true) {
                                        val count = input.read(buffer)
                                        if (count < 0) break
                                        total += count
                                        check(total <= 256L * 1024 * 1024 && android.os.SystemClock.elapsedRealtime() < deadline)
                                        output.write(buffer, 0, count)
                                    }
                                }
                            }
                            val path = copy.absolutePath
                            runOnUiThread { result.success(path) }
                        } catch (e: Exception) {
                            temporary?.delete()
                            runOnUiThread { result.error("lyrics", "No se pudieron leer las etiquetas del archivo", null) }
                        }
                    }
                    "hasWriteAccess" -> {
                        val root = Uri.parse(call.argument<String>("root")!!)
                        result.success(contentResolver.persistedUriPermissions.any { it.uri == root && it.isWritePermission })
                    }
                    "ensureWritable" -> {
                        val root = Uri.parse(call.argument<String>("root")!!)
                        if (contentResolver.persistedUriPermissions.any { it.uri == root && it.isWritePermission }) result.success(true)
                        else if (writeRequest != null || picker != null) result.error("busy", "Selector abierto", null)
                        else {
                            writeRequest = result; writeRoot = root
                            try {
                                startActivityForResult(Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
                                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION or Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION or Intent.FLAG_GRANT_PREFIX_URI_PERMISSION)
                                    if (Build.VERSION.SDK_INT >= 26) putExtra(android.provider.DocumentsContract.EXTRA_INITIAL_URI, root)
                                }, 812)
                            } catch (e: Exception) {
                                writeRequest = null; writeRoot = null
                                result.error("permission", "No se pudo abrir el selector de escritura", null)
                            }
                        }
                    }
                    "requestDeviceAudio" -> {
                        val permission = if (Build.VERSION.SDK_INT >= 33)
                            Manifest.permission.READ_MEDIA_AUDIO else Manifest.permission.READ_EXTERNAL_STORAGE
                        if (checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED) {
                            result.success(true)
                        } else if (deviceAudioRequest != null) {
                            result.success(false)
                        } else {
                            deviceAudioRequest = result
                            requestPermissions(arrayOf(permission), 812)
                        }
                    }
                    "scanDevice" -> worker.execute {
                        try {
                            val tracks = LibraryScanner(this) {}.scanDevice()
                            runOnUiThread { result.success(tracks) }
                        } catch (_: Exception) {
                            runOnUiThread { result.error("scan", "No se pudo leer el audio del dispositivo", null) }
                        }
                    }
                    "chooseRoot" -> {
                        if (picker != null || writeRequest != null) result.error("busy", "Selector abierto", null)
                        else {
                            picker = result
                            persistPickedFolder = call.argument<Boolean>("persist") != false
                            try {
                                startActivityForResult(Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
                                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or
                                        Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION or
                                        Intent.FLAG_GRANT_PREFIX_URI_PERMISSION)
                                }, 810)
                            } catch (e: Exception) {
                                picker = null
                                result.error("picker", "No se pudo abrir el selector", null)
                            }
                        }
                    }
                    "scan" -> worker.execute {
                        try {
                            val root = Uri.parse(call.argument<String>("root")!!)
                            val cached = call.argument<List<Map<String, Any>>>("cached") ?: emptyList()
                            val value = LibraryScanner(this) { update ->
                                runOnUiThread { channel.invokeMethod("scanProgress", update) }
                            }.scan(root, cached)
                            runOnUiThread { result.success(value) }
                        } catch (e: Exception) {
                            runOnUiThread { result.error("scan", "No se pudo leer la carpeta", null) }
                        }
                    }
                    "deleteTrack" -> worker.execute {
                        try {
                            val uri = Uri.parse(call.argument<String>("id")!!)
                            check(android.provider.DocumentsContract.deleteDocument(contentResolver, uri))
                            runOnUiThread { result.success(null) }
                        } catch (e: Exception) {
                            runOnUiThread { result.error("delete", "No se pudo eliminar. Vuelve a elegir la carpeta y permite escritura.", null) }
                        }
                    }
                    "artworkUri" -> worker.execute {
                        val retriever = MediaMetadataRetriever()
                        try {
                            retriever.setDataSource(this, Uri.parse(call.argument<String>("id")!!))
                            val bytes = retriever.embeddedPicture
                            val dir = java.io.File(cacheDir, "notification_art").apply { mkdirs() }
                            val file = if (bytes == null) null else java.io.File.createTempFile("cover", ".img", dir).apply { writeBytes(bytes) }
                            dir.listFiles()?.sortedByDescending { it.lastModified() }?.drop(8)?.forEach { it.delete() }
                            runOnUiThread { result.success(file?.toURI()?.toString()) }
                        } catch (e: Exception) {
                            runOnUiThread { result.success(null) }
                        } finally { retriever.release() }
                    }
                    "artwork" -> artworkWorker.execute {
                        val retriever = MediaMetadataRetriever()
                        try {
                            retriever.setDataSource(this, Uri.parse(call.argument<String>("id")!!))
                            val original = retriever.embeddedPicture
                            val bytes = if (original != null && call.argument<Boolean>("thumbnail") == true) {
                                val options = android.graphics.BitmapFactory.Options().apply { inJustDecodeBounds = true }
                                android.graphics.BitmapFactory.decodeByteArray(original, 0, original.size, options)
                                var sample = 1
                                while (maxOf(options.outWidth, options.outHeight) / sample > 256) sample *= 2
                                options.inJustDecodeBounds = false
                                options.inSampleSize = sample
                                android.graphics.BitmapFactory.decodeByteArray(original, 0, original.size, options)?.let { bitmap ->
                                    try {
                                        java.io.ByteArrayOutputStream().use { output ->
                                            if (bitmap.compress(android.graphics.Bitmap.CompressFormat.JPEG, 85, output)) output.toByteArray() else null
                                        }
                                    } finally { bitmap.recycle() }
                                }
                            } else original
                            runOnUiThread { result.success(bytes) }
                        } catch (e: Exception) {
                            runOnUiThread { result.success(null) }
                        } finally { retriever.release() }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
        mixerInputs.values.forEach { runCatching { it.close() } }
        mixerInputs.clear()
        wavePreviewWorker.shutdown()
        waveWorker.shutdown()
        artworkWorker.shutdown()
        super.onDestroy()
    }

    private fun notificationsEnabled(): Boolean = if (Build.VERSION.SDK_INT >= 24) {
        getSystemService(NotificationManager::class.java).areNotificationsEnabled()
    } else true

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == 812) {
            val result = deviceAudioRequest
            deviceAudioRequest = null
            result?.success(grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED)
        }
        if (requestCode == 811) {
            val result = notificationRequest; notificationRequest = null
            result?.success(notificationsEnabled())
        }
    }

    @Deprecated("Uses the platform document picker result")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == AppUpdates.SAVE_APK && ::updates.isInitialized) {
            updates.finishExport(if (resultCode == Activity.RESULT_OK) data?.data else null)
            return
        }
        if (requestCode == 812) {
            val pending = writeRequest ?: return
            val root = writeRoot
            writeRequest = null; writeRoot = null
            val selected = data?.data
            if (resultCode != Activity.RESULT_OK || selected == null || root == null) { pending.success(false); return }
            try {
                if (selected.authority != root.authority || android.provider.DocumentsContract.getTreeDocumentId(selected) != android.provider.DocumentsContract.getTreeDocumentId(root)) {
                    pending.error("folder", "Selecciona la misma carpeta para autorizar el borrado", null); return
                }
                val flags = data.flags and (Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
                contentResolver.takePersistableUriPermission(selected, flags)
                pending.success(contentResolver.persistedUriPermissions.any { it.uri == root && it.isWritePermission })
            } catch (e: Exception) { pending.error("permission", "No se pudo conservar escritura", null) }
            return
        }
        if (requestCode != 810) return
        val result = picker ?: return
        picker = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) { result.success(null); return }
        try {
            if (persistPickedFolder) contentResolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
            result.success(uri.toString())
        } catch (e: Exception) { result.error("permission", "No se pudo conservar el acceso", null) }
    }

}
