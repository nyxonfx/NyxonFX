package com.arman.firefoxvpn

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.security.MessageDigest
import java.util.concurrent.Executors

/**
 * NyxonFX's in-app update (app/lib/nyx/nyx_updater.dart), on channel
 * "nyx/updater". The app downloads the new APK itself (Dart, into
 * [updatesDir]); this hands it to Android's package installer through a
 * content:// URI (FileProvider, authority "<applicationId>.updates",
 * res/xml/nyx_update_paths.xml):
 *
 * - "updatesDir": the folder the APK is downloaded to (cache/updates),
 * - "canInstall": whether Android lets this app install packages
 *   (Android 8+: "Install unknown apps" for NyxonFX),
 * - "openInstallSettings": that setting's page for this app,
 * - "sha256": the downloaded file's SHA-256 (hex), off the UI thread,
 * - "install": opens the installer for the file; "permission" when the
 *   setting is off (its page opens), "started", or "failed".
 */
object NyxUpdater {
    private val worker = Executors.newSingleThreadExecutor()

    fun updatesDir(activity: Activity): File =
        File(activity.cacheDir, "updates").apply { mkdirs() }

    fun bind(activity: Activity, messenger: BinaryMessenger) {
        val ui = Handler(Looper.getMainLooper())
        MethodChannel(messenger, "nyx/updater").setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "updatesDir" -> result.success(updatesDir(activity).absolutePath)
                    "canInstall" -> result.success(canInstall(activity))
                    "openInstallSettings" -> result.success(openInstallSettings(activity))
                    "sha256" -> {
                        val path = call.argument<String>("path") ?: ""
                        worker.execute {
                            val value = runCatching { sha256(File(path)) }
                            ui.post {
                                value.fold(
                                    { result.success(it) },
                                    { result.error("sha256", it.message ?: it.toString(), null) },
                                )
                            }
                        }
                    }
                    "install" -> result.success(install(activity, call.argument<String>("path") ?: ""))
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("nyx_updater", e.message, null)
            }
        }
    }

    private fun canInstall(activity: Activity): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.O ||
            activity.packageManager.canRequestPackageInstalls()

    private fun openInstallSettings(activity: Activity): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        val own = Intent(
            Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
            Uri.parse("package:${activity.packageName}"),
        )
        return start(activity, own) ||
            start(activity, Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES))
    }

    private fun install(activity: Activity, path: String): String {
        val file = File(path)
        // Only a file in the app's own updates folder, never another path.
        val dir = updatesDir(activity).canonicalFile
        if (!file.canonicalFile.startsWith(dir) || !file.isFile || file.length() == 0L) {
            return "failed"
        }
        if (!canInstall(activity)) {
            openInstallSettings(activity)
            return "permission"
        }
        val uri = FileProvider.getUriForFile(activity, "${activity.packageName}.updates", file)
        @Suppress("DEPRECATION")
        val intent = Intent(Intent.ACTION_INSTALL_PACKAGE)
            .setDataAndType(uri, "application/vnd.android.package-archive")
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            .putExtra(Intent.EXTRA_RETURN_RESULT, false)
        if (start(activity, intent)) return "started"
        val view = Intent(Intent.ACTION_VIEW)
            .setDataAndType(uri, "application/vnd.android.package-archive")
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        return if (start(activity, view)) "started" else "failed"
    }

    private fun sha256(file: File): String {
        val digest = MessageDigest.getInstance("SHA-256")
        file.inputStream().use { input ->
            val buffer = ByteArray(1 shl 16)
            while (true) {
                val n = input.read(buffer)
                if (n < 0) break
                digest.update(buffer, 0, n)
            }
        }
        return digest.digest().joinToString("") { "%02x".format(it) }
    }

    private fun start(activity: Activity, intent: Intent): Boolean =
        try {
            activity.startActivity(intent)
            true
        } catch (e: ActivityNotFoundException) {
            false
        } catch (e: SecurityException) {
            false
        }
}
