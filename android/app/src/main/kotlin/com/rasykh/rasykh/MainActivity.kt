package com.rasykh.rasykh

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.File

class MainActivity : FlutterActivity() {
    private var pendingPick: MethodChannel.Result? = null
    private var pendingSave: Pair<MethodChannel.Result, ByteArray>? = null
    private var pendingPermission: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        MethodChannel(messenger, "rasykh/share")
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "shareFile" -> {
                            shareFile(
                                call.argument<ByteArray>("bytes")!!,
                                call.argument<String>("name") ?: "rasykh",
                                call.argument<String>("mime") ?: "application/octet-stream",
                                call.argument<String>("text"),
                            )
                            result.success(null)
                        }
                        "saveFile" -> saveFile(
                            call.argument<ByteArray>("bytes")!!,
                            call.argument<String>("name") ?: "rasykh",
                            call.argument<String>("mime") ?: "application/octet-stream",
                            result,
                        )
                        "pickFile" -> pickFile(result)
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) {
                    result.error("share_failed", e.message, null)
                }
            }
        MethodChannel(messenger, "rasykh/reminder")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "requestPermission" -> requestNotificationPermission(result)
                    "sync" -> {
                        syncReminder(call)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /** Writes the bytes to the app cache and opens the system share sheet. */
    private fun shareFile(bytes: ByteArray, name: String, mime: String, text: String?) {
        val dir = File(cacheDir, "shared").apply { mkdirs() }
        dir.listFiles()?.forEach { it.delete() }
        val file = File(dir, name).apply { writeBytes(bytes) }
        val uri = FileProvider.getUriForFile(this, "$packageName.share", file)

        val send = Intent(Intent.ACTION_SEND).apply {
            type = mime
            putExtra(Intent.EXTRA_STREAM, uri)
            if (text != null) putExtra(Intent.EXTRA_TEXT, text)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        startActivity(Intent.createChooser(send, null))
    }

    /** Lets the user choose where to save the bytes; returns false if they cancel. */
    private fun saveFile(
        bytes: ByteArray,
        name: String,
        mime: String,
        result: MethodChannel.Result,
    ) {
        pendingSave?.first?.success(false)
        pendingSave = result to bytes
        val create = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = mime
            putExtra(Intent.EXTRA_TITLE, name)
        }
        @Suppress("DEPRECATION")
        startActivityForResult(create, SAVE_FILE)
    }

    private fun finishSave(uri: Uri?) {
        val (result, bytes) = pendingSave ?: return
        pendingSave = null
        if (uri == null) {
            result.success(false)
            return
        }
        try {
            contentResolver.openOutputStream(uri, "wt")!!.use { it.write(bytes) }
            result.success(true)
        } catch (e: Exception) {
            result.error("write_failed", e.message, null)
        }
    }

    /** Lets the user pick a file (e.g. a backup) and returns its bytes, or null. */
    private fun pickFile(result: MethodChannel.Result) {
        pendingPick?.success(null)
        pendingPick = result
        val pick = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
        }
        @Suppress("DEPRECATION")
        startActivityForResult(pick, PICK_FILE)
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == SAVE_FILE) {
            finishSave(if (resultCode == Activity.RESULT_OK) data?.data else null)
            return
        }
        if (requestCode != PICK_FILE) return
        val result = pendingPick ?: return
        pendingPick = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return
        }
        try {
            result.success(readSmallFile(uri))
        } catch (e: Exception) {
            result.error("read_failed", e.message, null)
        }
    }

    /** Backups are well under 1 MB; refuses anything huge, such as a video. */
    private fun readSmallFile(uri: Uri): ByteArray {
        val out = ByteArrayOutputStream()
        contentResolver.openInputStream(uri)!!.use { input ->
            val buffer = ByteArray(64 * 1024)
            while (true) {
                val n = input.read(buffer)
                if (n < 0) break
                out.write(buffer, 0, n)
                require(out.size() <= MAX_FILE_BYTES) { "File too large" }
            }
        }
        return out.toByteArray()
    }

    private fun notificationsAllowed() =
        NotificationManagerCompat.from(this).areNotificationsEnabled()

    private fun requestNotificationPermission(result: MethodChannel.Result) {
        val permission = Manifest.permission.POST_NOTIFICATIONS
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU ||
            checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED
        ) {
            result.success(notificationsAllowed())
            return
        }
        pendingPermission?.success(false)
        pendingPermission = result
        requestPermissions(arrayOf(permission), NOTIFICATIONS)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != NOTIFICATIONS) return
        pendingPermission?.success(notificationsAllowed())
        pendingPermission = null
    }

    private fun syncReminder(call: MethodCall) {
        ReminderReceiver.prefs(this).edit()
            .putBoolean("enabled", call.argument<Boolean>("enabled") ?: false)
            .putInt("minutes", call.argument<Int>("minutes") ?: (20 * 60))
            .putInt("lastDay", call.argument<Int>("lastDay") ?: 0)
            .apply {
                for (key in listOf("channelName", "title", "dueLabel", "body", "dueDays")) {
                    putString(key, call.argument<String>(key))
                }
            }
            .apply()
        ReminderReceiver.schedule(this)
    }

    companion object {
        private const val PICK_FILE = 4711
        private const val NOTIFICATIONS = 4712
        private const val SAVE_FILE = 4713
        private const val MAX_FILE_BYTES = 5 * 1024 * 1024
    }
}
