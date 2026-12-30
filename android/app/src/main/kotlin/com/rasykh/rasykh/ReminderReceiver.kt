package com.rasykh.rasykh

import android.app.AlarmManager
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.os.Build
import androidx.core.app.NotificationCompat
import java.util.Calendar
import java.util.TimeZone

/**
 * Shows the daily reminder and schedules the next one. Also runs after a
 * restart, an app update or a clock change, when Android drops alarms.
 */
class ReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val prefs = prefs(context)
        if (intent.action == ACTION_SHOW && prefs.getBoolean("enabled", false)) {
            show(context, prefs)
        }
        schedule(context)
    }

    private fun show(context: Context, prefs: SharedPreferences) {
        val now = System.currentTimeMillis()
        val today = Math.floorDiv(now + TimeZone.getDefault().getOffset(now), DAY_MS)
        val due = prefs.getString("dueDays", "").orEmpty()
            .split(',')
            .count { day -> day.toLongOrNull()?.let { it <= today } ?: false }
        // Nothing to review and already practised today: stay quiet.
        if (due == 0 && prefs.getInt("lastDay", 0).toLong() == today) return

        val manager = context.getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            manager.createNotificationChannel(
                NotificationChannel(
                    CHANNEL,
                    prefs.getString("channelName", "Rasykh"),
                    NotificationManager.IMPORTANCE_DEFAULT,
                )
            )
        }
        val text = if (due > 0) {
            "${prefs.getString("dueLabel", "")}: $due"
        } else {
            prefs.getString("body", "")
        }
        val open = PendingIntent.getActivity(
            context,
            0,
            Intent(context, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
            PendingIntent.FLAG_IMMUTABLE,
        )
        manager.notify(
            NOTIFICATION_ID,
            NotificationCompat.Builder(context, CHANNEL)
                .setSmallIcon(R.drawable.ic_notification)
                .setColor(0xFF10B981.toInt())
                .setContentTitle(prefs.getString("title", "Rasykh"))
                .setContentText(text)
                .setContentIntent(open)
                .setAutoCancel(true)
                .build(),
        )
    }

    companion object {
        private const val ACTION_SHOW = "com.rasykh.rasykh.SHOW_REMINDER"
        private const val CHANNEL = "daily_reminder"
        private const val NOTIFICATION_ID = 1
        private const val DAY_MS = 86_400_000L

        fun prefs(context: Context): SharedPreferences =
            context.getSharedPreferences("reminder", Context.MODE_PRIVATE)

        /** Sets the alarm for the next chosen time, or cancels it. */
        fun schedule(context: Context) {
            val prefs = prefs(context)
            val alarms = context.getSystemService(AlarmManager::class.java)
            val show = PendingIntent.getBroadcast(
                context,
                0,
                Intent(context, ReminderReceiver::class.java).setAction(ACTION_SHOW),
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
            )
            if (!prefs.getBoolean("enabled", false)) {
                alarms.cancel(show)
                return
            }
            val minutes = prefs.getInt("minutes", 20 * 60)
            val next = Calendar.getInstance().apply {
                set(Calendar.HOUR_OF_DAY, minutes / 60)
                set(Calendar.MINUTE, minutes % 60)
                set(Calendar.SECOND, 0)
                set(Calendar.MILLISECOND, 0)
                if (timeInMillis <= System.currentTimeMillis()) {
                    add(Calendar.DAY_OF_YEAR, 1)
                }
            }
            // Inexact on purpose: needs no special alarm permission.
            alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, next.timeInMillis, show)
        }
    }
}
