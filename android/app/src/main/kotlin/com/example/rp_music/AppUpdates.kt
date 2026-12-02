package com.example.rp_music

import android.content.Intent
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.security.MessageDigest
import java.util.concurrent.ExecutorService

class AppUpdates(private val activity: MainActivity, private val worker: ExecutorService) {
    companion object { const val SAVE_APK = 9412 }
    private var exportResult: MethodChannel.Result? = null
    private val verifiedFile get() = File(activity.filesDir, "updates/rp-music-update.apk")

    fun finishExport(uri: Uri?) {
        val result = exportResult ?: return
        exportResult = null
        if (uri == null) { result.success(false); return }
        worker.execute {
            try {
                checkNotNull(activity.contentResolver.openOutputStream(uri, "wt")).use { output ->
                    verifiedFile.inputStream().use { it.copyTo(output) }
                }
                activity.runOnUiThread { result.success(true) }
            } catch (_: Exception) {
                activity.runOnUiThread { result.error("save", "No se pudo guardar el APK completo.", null) }
            }
        }
    }

    private fun directInstallationAvailable(): Boolean =
        activity.packageManager.getPackageInfo(activity.packageName, PackageManager.GET_PERMISSIONS)
            .requestedPermissions?.contains(android.Manifest.permission.REQUEST_INSTALL_PACKAGES) == true
    @Suppress("DEPRECATION")
    private fun signatures(info: PackageInfo): Set<String> {
        val values = if (Build.VERSION.SDK_INT >= 28) info.signingInfo?.apkContentsSigners else info.signatures
        return values?.map { hash(it.toByteArray()) }?.toSet() ?: emptySet()
    }
    private fun hash(bytes: ByteArray): String = MessageDigest.getInstance("SHA-256").digest(bytes).joinToString("") { "%02x".format(it) }
    private fun acceptsSigner(installed: PackageInfo, archive: PackageInfo): Boolean {
        val current = signatures(installed)
        if (current.isEmpty()) return false
        if (current == signatures(archive)) return true
        if (Build.VERSION.SDK_INT < 28) return false
        val signing = archive.signingInfo ?: return false
        if (signing.hasMultipleSigners()) return false
        // Android verifies the cryptographic proof of rotation again during
        // installation. Only a descendant of the installed signer is allowed;
        // never accept an older APK merely because it shares an ancestor.
        val history = signing.signingCertificateHistory?.map { hash(it.toByteArray()) }?.toSet() ?: emptySet()
        return history.containsAll(current)
    }
    @Suppress("DEPRECATION")
    private fun code(info: PackageInfo): Long = if (Build.VERSION.SDK_INT >= 28) info.longVersionCode else info.versionCode.toLong()

    @Suppress("DEPRECATION")
    fun handle(call: io.flutter.plugin.common.MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "info" -> result.success(mapOf(
                "githubUpdates" to BuildConfig.GITHUB_UPDATES,
                "directInstall" to directInstallationAvailable(),
                "arm64" to Build.SUPPORTED_ABIS.contains("arm64-v8a"),
                "directory" to File(activity.filesDir, "updates").canonicalPath
            ))
            "saveApk" -> {
                if (!BuildConfig.GITHUB_UPDATES || exportResult != null || !verifiedFile.isFile) {
                    result.error("unavailable", "Descarga no disponible", null); return
                }
                try {
                    exportResult = result
                    val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                        addCategory(Intent.CATEGORY_OPENABLE)
                        type = "application/vnd.android.package-archive"
                        putExtra(Intent.EXTRA_TITLE, "RP-Music-actualizacion.apk")
                    }
                    activity.startActivityForResult(intent, SAVE_APK)
                } catch (_: Exception) {
                    exportResult = null
                    result.error("picker", "No se pudo abrir Archivos.", null)
                }
            }
            "openPage" -> {
                val url = call.argument<String>("url") ?: ""
                if (!url.startsWith("https://github.com/Joao-s02/rp_music/releases/tag/")) { result.error("url", "Enlace no permitido", null); return }
                try { activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url))); result.success(null) }
                catch (_: Exception) { result.error("browser", "No se pudo abrir el navegador", null) }
            }
            "install" -> worker.execute {
                try {
                    require(directInstallationAvailable()) { "Esta edición utiliza la página oficial de descarga." }
                    val file = File(call.argument<String>("path") ?: "").canonicalFile
                    require(file.parentFile == File(activity.filesDir, "updates").canonicalFile && file.name == "rp-music-update.apk")
                    val digest = MessageDigest.getInstance("SHA-256")
                    file.inputStream().use { input -> val buffer = ByteArray(65536); var n = input.read(buffer); while (n >= 0) { if (n > 0) digest.update(buffer, 0, n); n = input.read(buffer) } }
                    val actualHash = digest.digest().joinToString("") { "%02x".format(it) }
                    require(actualHash == call.argument<String>("sha256"))
                    val flags = if (Build.VERSION.SDK_INT >= 28) PackageManager.GET_SIGNING_CERTIFICATES else PackageManager.GET_SIGNATURES
                    val installed = activity.packageManager.getPackageInfo(activity.packageName, flags)
                    val archive = activity.packageManager.getPackageArchiveInfo(file.path, flags) ?: error("APK ilegible")
                    require(archive.packageName == activity.packageName && code(archive) > code(installed))
                    require(archive.versionName == call.argument<String>("version"))
                    require(acceptsSigner(installed, archive))
                    activity.runOnUiThread {
                        try {
                            if (Build.VERSION.SDK_INT >= 26 && !activity.packageManager.canRequestPackageInstalls()) {
                                activity.startActivity(Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:${activity.packageName}")))
                                result.success(false)
                            } else {
                                val uri = FileProvider.getUriForFile(activity, "${activity.packageName}.updates", file)
                                activity.startActivity(Intent(Intent.ACTION_VIEW).setDataAndType(uri, "application/vnd.android.package-archive").addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION))
                                result.success(true)
                            }
                        } catch (_: Exception) { result.error("installer", "No se pudo abrir el instalador", null) }
                    }
                } catch (_: Exception) { activity.runOnUiThread { result.error("invalid_update", "Firma, versión o integridad de actualización no válida", null) } }
            }
            else -> result.notImplemented()
        }
    }
}
