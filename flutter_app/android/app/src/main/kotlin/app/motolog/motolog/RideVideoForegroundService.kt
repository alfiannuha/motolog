package app.motolog.motolog

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.IBinder

/** Keeps the process alive while the video encoder runs when the app is backgrounded. */
class RideVideoForegroundService : Service() {
  override fun onBind(intent: Intent?): IBinder? = null

  override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
    val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      val channelId = "ride_video_render"
      val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
      if (manager.getNotificationChannel(channelId) == null) {
        manager.createNotificationChannel(
          NotificationChannel(
            channelId,
            "Render video",
            NotificationManager.IMPORTANCE_LOW,
          ),
        )
      }
      Notification.Builder(this, channelId)
    } else {
      @Suppress("DEPRECATION")
      Notification.Builder(this)
    }
    val notification = builder
      .setContentTitle("MotoLog")
      .setContentText("Merender video perjalanan…")
      .setSmallIcon(android.R.drawable.ic_media_play)
      .setOngoing(true)
      .build()
    startForeground(4201, notification)
    return START_NOT_STICKY
  }
}
