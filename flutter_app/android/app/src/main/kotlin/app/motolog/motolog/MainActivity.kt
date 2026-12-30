package app.motolog.motolog

import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RadialGradient
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.Shader
import android.graphics.Typeface
import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaExtractor
import android.media.MediaFormat
import android.media.MediaMetadataRetriever
import android.media.MediaMuxer
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.Executors
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

class MainActivity : FlutterActivity() {
  private val renderer = AndroidRideVideoRenderer()

  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    val channel = MethodChannel(
      flutterEngine.dartExecutor.binaryMessenger,
      "app.motolog/ride_video",
    )
    renderer.attach(channel, applicationContext)
    channel.setMethodCallHandler { call, result -> renderer.handle(call, result) }
  }

  override fun onDestroy() {
    renderer.dispose()
    super.onDestroy()
  }
}

private class RenderException(val code: String, message: String) : Exception(message)

/** On-device storyboard renderer: Android Canvas frames -> MediaCodec H.264 -> MP4. */
private class AndroidRideVideoRenderer {
  private var channel: MethodChannel? = null
  private lateinit var context: Context
  private val handler = Handler(Looper.getMainLooper())
  private val executor = Executors.newSingleThreadExecutor()
  private val cancelled = ConcurrentHashMap.newKeySet<String>()
  private val active = ConcurrentHashMap.newKeySet<String>()

  private val bg = Color.parseColor("#0B0D10")
  private val surface = Color.parseColor("#15191F")
  private val surfaceAlt = Color.parseColor("#1C222A")
  private val accent = Color.parseColor("#FF6B2C")
  private val textColor = Color.parseColor("#F4F5F7")
  private val muted = Color.parseColor("#9299A4")
  private val green = Color.parseColor("#39C98A")

  fun attach(channel: MethodChannel, appContext: Context) {
    this.channel = channel
    this.context = appContext
  }

  fun dispose() {
    cancelled.add("*")
    executor.shutdownNow()
  }

  fun handle(call: MethodCall, result: MethodChannel.Result) {
    when (call.method) {
      "capabilities" -> {
        val activityManager = context.getSystemService(Context.ACTIVITY_SERVICE) as? ActivityManager
        val info = ActivityManager.MemoryInfo()
        activityManager?.getMemoryInfo(info)
        val total = info.totalMem
        val maxHeight = if (total >= 3L * 1024 * 1024 * 1024) 1080 else 720
        result.success(mapOf("maxHeight" to maxHeight))
      }
      "cancel" -> {
        val taskId = call.argument<String>("taskId")
        if (taskId != null) cancelled.add(taskId)
        result.success(null)
      }
      "render" -> {
        val args = call.arguments as? Map<*, *> ?: run {
          result.error("render_failed", "Argumen render tidak valid", null)
          return
        }
        val taskId = args["taskId"] as? String
        val outputPath = args["outputPath"] as? String
        if (taskId == null || outputPath == null) {
          result.error("render_failed", "Argumen render tidak valid", null)
          return
        }
        if (active.contains(taskId)) {
          result.error("render_failed", "Tugas render sudah berjalan", null)
          return
        }
        active.add(taskId)
        cancelled.remove(taskId)
        startRenderService()
        executor.execute {
          try {
            renderTask(taskId, args, outputPath)
            active.remove(taskId)
            stopRenderServiceIfIdle()
            handler.post { result.success(mapOf("path" to outputPath)) }
          } catch (error: RenderException) {
            active.remove(taskId)
            cancelled.remove(taskId)
            stopRenderServiceIfIdle()
            try {
              File(outputPath).delete()
            } catch (_: Exception) {
            }
            handler.post { result.error(error.code, error.message, null) }
          } catch (error: Exception) {
            active.remove(taskId)
            cancelled.remove(taskId)
            stopRenderServiceIfIdle()
            try {
              File(outputPath).delete()
            } catch (_: Exception) {
            }
            handler.post {
              result.error("render_failed", error.message ?: "Render video gagal", null)
            }
          }
        }
      }
      else -> result.notImplemented()
    }
  }

  private fun startRenderService() {
    try {
      val intent = Intent(context, RideVideoForegroundService::class.java)
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
        context.startForegroundService(intent)
      } else {
        context.startService(intent)
      }
    } catch (_: Exception) {
      // Foreground service is best effort; rendering still runs while process lives.
    }
  }

  private fun stopRenderServiceIfIdle() {
    if (active.isEmpty()) {
      try {
        context.stopService(Intent(context, RideVideoForegroundService::class.java))
      } catch (_: Exception) {
      }
    }
  }

  private fun isCancelled(taskId: String): Boolean =
    cancelled.contains(taskId) || cancelled.contains("*")

  private fun reportProgress(taskId: String, progress: Double) {
    val clamped = min(1.0, max(0.0, progress))
    handler.post {
      channel?.invokeMethod(
        "progress",
        mapOf("taskId" to taskId, "progress" to clamped),
      )
    }
  }

  private fun renderTask(taskId: String, args: Map<*, *>, outputPath: String) {
    val width = (args["width"] as? Number)?.toInt() ?: 1080
    val height = (args["height"] as? Number)?.toInt() ?: 1920
    val fps = (args["fps"] as? Number)?.toInt() ?: 30
    val duration = (args["durationSeconds"] as? Number)?.toDouble() ?: 8.0
    val template = args["template"] as? String ?: "cinematic"
    val title = args["title"] as? String ?: "Perjalanan MotoLog"
    val dateText = args["dateText"] as? String ?: "-"
    val distanceText = args["distanceText"] as? String ?: "-"
    val durationText = args["durationText"] as? String ?: "-"
    val avgSpeedText = args["avgSpeedText"] as? String ?: "-"
    val maxSpeedText = args["maxSpeedText"] as? String ?: "-"
    val routePoints = ArrayList<Float>()
    (args["routePoints"] as? List<*>)?.forEach { item ->
      val map = item as? Map<*, *> ?: return@forEach
      val x = (map["x"] as? Number)?.toFloat() ?: return@forEach
      val y = (map["y"] as? Number)?.toFloat() ?: return@forEach
      routePoints.add(x)
      routePoints.add(y)
    }
    val totalFrames = max(1, (duration * fps).roundToInt())
    val rawMedia = args["media"] as? List<*> ?: emptyList<Any>()
    val media = loadMedia(rawMedia)

    val outputFile = File(outputPath)
    outputFile.parentFile?.mkdirs()
    if (outputFile.exists()) outputFile.delete()

    val mime = MediaFormat.MIMETYPE_VIDEO_AVC
    val codec = MediaCodec.createEncoderByType(mime)
    val capabilities = codec.codecInfo.getCapabilitiesForType(mime)
    val supported = capabilities.colorFormats
    val useSemiPlanar = supported.contains(MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420SemiPlanar)
    val colorFormat = if (useSemiPlanar) {
      MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420SemiPlanar
    } else if (supported.contains(MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420Flexible)) {
      MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420Flexible
    } else {
      throw RenderException("render_failed", "Format warna encoder tidak didukung")
    }
    val format = MediaFormat.createVideoFormat(mime, width, height).apply {
      setInteger(
        MediaFormat.KEY_BIT_RATE,
        max(2_000_000, width * height * 3),
      )
      setInteger(MediaFormat.KEY_FRAME_RATE, fps)
      setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 1)
      setInteger(MediaFormat.KEY_COLOR_FORMAT, colorFormat)
    }
    codec.configure(format, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
    codec.start()

    val muxer = MediaMuxer(outputPath, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)
    var muxerStarted = false
    var trackIndex = -1
    var audioMuxerTrack = -1
    var audioFormat: MediaFormat? = null
    var extractor: MediaExtractor? = null
    val audioPath = args["audioPath"] as? String
    if (!audioPath.isNullOrEmpty() && File(audioPath).exists()) {
      try {
        val ex = MediaExtractor()
        ex.setDataSource(audioPath)
        for (i in 0 until ex.trackCount) {
          val format = ex.getTrackFormat(i)
          val mime = format.getString(MediaFormat.KEY_MIME)
          if (mime != null && mime.startsWith("audio/")) {
            ex.selectTrack(i)
            audioFormat = format
            break
          }
        }
        if (audioFormat != null) extractor = ex else ex.release()
      } catch (_: Exception) {
        extractor = null
      }
    }
    var audioStarted = false
    var audioLoopOffsetUs = 0L
    var audioEnded = false
    val audioBuffer = ByteArray(64 * 1024)
    val audioInfo = MediaCodec.BufferInfo()
    val info = MediaCodec.BufferInfo()
    val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
    val canvas = Canvas(bitmap)
    val pixels = IntArray(width * height)
    val frameSize = width * height
    val yuv = ByteArray(frameSize + frameSize / 2)
    var lastReported = -1

    fun drain(endOfStream: Boolean): Boolean {
      while (true) {
        val outputIndex = codec.dequeueOutputBuffer(info, if (endOfStream) 10_000 else 0)
        when {
          outputIndex == MediaCodec.INFO_TRY_AGAIN_LATER -> return false
          outputIndex == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED -> {
            if (trackIndex < 0) {
              trackIndex = muxer.addTrack(codec.outputFormat)
              val format = audioFormat
              if (format != null && !audioStarted) {
                audioMuxerTrack = muxer.addTrack(format)
                audioStarted = true
              }
              muxer.start()
              muxerStarted = true
            }
          }
          outputIndex == MediaCodec.INFO_OUTPUT_BUFFERS_CHANGED -> continue
          outputIndex >= 0 -> {
            val buffer = codec.getOutputBuffer(outputIndex)
            val flags = info.flags
            if (
              buffer != null &&
              info.size > 0 &&
              (flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG) == 0 &&
              muxerStarted
            ) {
              buffer.position(info.offset)
              buffer.limit(info.offset + info.size)
              muxer.writeSampleData(trackIndex, buffer, info)
            }
            codec.releaseOutputBuffer(outputIndex, false)
            if (flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM != 0) return true
          }
          else -> return false
        }
      }
    }

    fun writeAudioUntil(limitUs: Long) {
      val ex = extractor ?: return
      if (!muxerStarted || audioMuxerTrack < 0 || audioEnded) return
      while (true) {
        val size = ex.readSampleData(audioBuffer, 0)
        if (size < 0) {
          val lastTime = if (ex.sampleTime >= 0) ex.sampleTime else 0L
          val durationUs = try {
            audioFormat?.getLong(MediaFormat.KEY_DURATION) ?: 0L
          } catch (_: Exception) {
            0L
          }
          val loopLen = if (durationUs > 0) durationUs else lastTime
          if (loopLen <= 0) {
            audioEnded = true
            return
          }
          audioLoopOffsetUs += loopLen
          ex.seekTo(0, MediaExtractor.SEEK_TO_CLOSEST_SYNC)
          continue
        }
        val sampleTime = ex.sampleTime
        if (sampleTime < 0) {
          audioEnded = true
          return
        }
        val presentationUs = sampleTime + audioLoopOffsetUs
        if (presentationUs > limitUs) {
          // Rewind one sample by seeking back; keep it simple by seeking to this sample.
          ex.seekTo(sampleTime, MediaExtractor.SEEK_TO_CLOSEST_SYNC)
          return
        }
        audioInfo.set(0, size, presentationUs, 0)
        muxer.writeSampleData(audioMuxerTrack, java.nio.ByteBuffer.wrap(audioBuffer, 0, size), audioInfo)
        ex.advance()
      }
    }

    try {
      for (frame in 0 until totalFrames) {
        if (isCancelled(taskId)) throw RenderException("cancelled", "Render dibatalkan")
        val progress = frame.toDouble() / max(1, totalFrames - 1)
        drawFrame(
          canvas, width, height, progress, template, title, dateText,
          distanceText, durationText, avgSpeedText, maxSpeedText, routePoints,
          media,
        )
        bitmap.getPixels(pixels, 0, width, 0, 0, width, height)
        convertToYuv(pixels, yuv, width, height, useSemiPlanar)

        var inputIndex = -1
        var attempts = 0
        while (inputIndex < 0) {
          if (isCancelled(taskId)) throw RenderException("cancelled", "Render dibatalkan")
          inputIndex = codec.dequeueInputBuffer(10_000)
          attempts += 1
          if (inputIndex < 0 && attempts > 200) {
            throw RenderException("render_failed", "Encoder video macet")
          }
        }
        val inputBuffer = codec.getInputBuffer(inputIndex)
          ?: throw RenderException("render_failed", "Buffer encoder tidak tersedia")
        inputBuffer.clear()
        inputBuffer.put(yuv)
        val presentationUs = (frame.toLong() * 1_000_000L) / fps
        codec.queueInputBuffer(inputIndex, 0, yuv.size, presentationUs, 0)
        drain(false)
        writeAudioUntil((frame.toLong() + 1L) * 1_000_000L / fps)
        val percent = ((frame + 1) * 100 / totalFrames)
        if (percent != lastReported && percent % 2 == 0) {
          lastReported = percent
          reportProgress(taskId, (frame + 1).toDouble() / totalFrames)
        }
      }

      if (isCancelled(taskId)) throw RenderException("cancelled", "Render dibatalkan")
      var eosIndex = -1
      var attempts = 0
      while (eosIndex < 0) {
        eosIndex = codec.dequeueInputBuffer(10_000)
        attempts += 1
        if (eosIndex < 0 && attempts > 200) {
          throw RenderException("render_failed", "Encoder video macet")
        }
      }
      val endUs = (totalFrames.toLong() * 1_000_000L) / fps
      codec.queueInputBuffer(eosIndex, 0, 0, endUs, MediaCodec.BUFFER_FLAG_END_OF_STREAM)
      var drained = false
      var drainAttempts = 0
      while (!drained && drainAttempts < 500) {
        if (isCancelled(taskId)) throw RenderException("cancelled", "Render dibatalkan")
        drained = drain(true)
        drainAttempts += 1
      }
      writeAudioUntil(duration * 1_000_000L)
      reportProgress(taskId, 1.0)
    } finally {
      bitmap.recycle()
      for (clip in media) {
        for (frame in clip) {
          try {
            frame.recycle()
          } catch (_: Exception) {
          }
        }
      }
      try {
        extractor?.release()
      } catch (_: Exception) {
      }
      try {
        codec.stop()
      } catch (_: Exception) {
      }
      codec.release()
      try {
        if (muxerStarted) muxer.stop()
      } catch (_: Exception) {
      }
      muxer.release()
    }
  }

  private fun convertToYuv(
    pixels: IntArray,
    out: ByteArray,
    width: Int,
    height: Int,
    semiPlanar: Boolean,
  ) {
    val frameSize = width * height
    var uvIndex = frameSize
    var uIndex = frameSize
    val vIndex = frameSize + frameSize / 4
    var uv = 0
    for (row in 0 until height step 2) {
      for (col in 0 until width step 2) {
        var rSum = 0
        var gSum = 0
        var bSum = 0
        for (dy in 0 until 2) {
          for (dx in 0 until 2) {
            val x = min(col + dx, width - 1)
            val y = min(row + dy, height - 1)
            val pixel = pixels[y * width + x]
            val r = (pixel shr 16) and 0xFF
            val g = (pixel shr 8) and 0xFF
            val b = pixel and 0xFF
            rSum += r
            gSum += g
            bSum += b
            val luma = (((66 * r + 129 * g + 25 * b + 128) shr 8) + 16).coerceIn(0, 255)
            out[y * width + x] = luma.toByte()
          }
        }
        val r = rSum / 4
        val g = gSum / 4
        val b = bSum / 4
        val u = (((-38 * r - 74 * g + 112 * b + 128) shr 8) + 128).coerceIn(0, 255)
        val v = (((112 * r - 94 * g - 18 * b + 128) shr 8) + 128).coerceIn(0, 255)
        if (semiPlanar) {
          out[uvIndex++] = u.toByte()
          out[uvIndex++] = v.toByte()
        } else {
          out[uIndex++] = u.toByte()
          out[vIndex + uv++] = v.toByte()
        }
      }
    }
  }

  private fun loadMedia(raw: List<*>): List<List<Bitmap>> {
    val clips = ArrayList<List<Bitmap>>()
    for (entry in raw) {
      if (clips.size >= 12) break
      val map = entry as? Map<*, *> ?: continue
      val kind = map["kind"] as? String ?: continue
      val path = map["path"] as? String ?: continue
      if (!File(path).exists()) continue
      if (kind == "image") {
        val bitmap = decodeScaledImage(path)
        if (bitmap != null) clips.add(listOf(bitmap))
        continue
      }
      val frames = ArrayList<Bitmap>()
      val retriever = MediaMetadataRetriever()
      try {
        retriever.setDataSource(path)
        val durationMs = retriever
          .extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)
          ?.toLongOrNull() ?: 0L
        if (durationMs > 0) {
          val sampleCount = 8
          for (i in 0 until sampleCount) {
            val timeUs = ((i + 0.5) / sampleCount * durationMs * 1000).toLong()
            val frame = retriever.getFrameAtTime(
              timeUs,
              MediaMetadataRetriever.OPTION_CLOSEST_SYNC,
            ) ?: retriever.getFrameAtTime(timeUs)
            if (frame != null) {
              frames.add(scaleDown(frame, 1440))
            }
          }
        }
      } catch (_: Exception) {
      } finally {
        try {
          retriever.release()
        } catch (_: Exception) {
        }
      }
      if (frames.isNotEmpty()) clips.add(frames)
    }
    return clips
  }

  private fun decodeScaledImage(path: String): Bitmap? {
    val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
    BitmapFactory.decodeFile(path, bounds)
    var sample = 1
    val maxDim = max(bounds.outWidth, bounds.outHeight)
    while (maxDim / sample > 1440) sample *= 2
    val options = BitmapFactory.Options().apply { inSampleSize = sample }
    return BitmapFactory.decodeFile(path, options)
  }

  private fun scaleDown(bitmap: Bitmap, maxSide: Int): Bitmap {
    val maxDim = max(bitmap.width, bitmap.height)
    if (maxDim <= maxSide) return bitmap
    val scale = maxSide.toFloat() / maxDim
    val scaled = Bitmap.createScaledBitmap(
      bitmap,
      max(1, (bitmap.width * scale).roundToInt()),
      max(1, (bitmap.height * scale).roundToInt()),
      true,
    )
    if (scaled != bitmap) bitmap.recycle()
    return scaled
  }

  private fun smooth(value: Double): Float {
    val t = min(1.0, max(0.0, value)).toFloat()
    return t * t * (3 - 2 * t)
  }

  private fun phase(progress: Double, start: Double, end: Double): Float =
    smooth((progress - start) / (end - start))

  private fun alpha(color: Int, opacity: Float): Int {
    val a = ((Color.alpha(color) * min(1f, max(0f, opacity))).roundToInt()).coerceIn(0, 255)
    return Color.argb(a, Color.red(color), Color.green(color), Color.blue(color))
  }

  private fun drawFrame(
    canvas: Canvas,
    width: Int,
    height: Int,
    progress: Double,
    template: String,
    title: String,
    dateText: String,
    distanceText: String,
    durationText: String,
    avgSpeedText: String,
    maxSpeedText: String,
    routePoints: List<Float>,
    media: List<List<Bitmap>>,
  ) {
    val w = width.toFloat()
    val h = height.toFloat()
    val minSide = min(w, h)
    canvas.drawColor(bg)
    val glowCenter = arrayOf(w * 0.3f, h * 0.28f)
    val glowColor = if (template == "social_media") Color.parseColor("#2A1A12") else Color.parseColor("#17202B")
    val glow = Paint().apply {
      shader = RadialGradient(
        glowCenter[0], glowCenter[1], max(w, h) * 0.9f,
        intArrayOf(glowColor, bg), floatArrayOf(0f, 1f), Shader.TileMode.CLAMP,
      )
    }
    canvas.drawRect(0f, 0f, w, h, glow)
    if (media.isNotEmpty()) {
      val position = (progress * media.size).coerceIn(0.0, media.size - 0.0001)
      val slot = position.toInt().coerceIn(0, media.size - 1)
      val frames = media[slot]
      if (frames.isNotEmpty()) {
        val local = position - slot
        val frameIndex = (local * frames.size).toInt().coerceIn(0, frames.size - 1)
        val frame = frames[frameIndex]
        val scale = max(w / frame.width, h / frame.height)
        val dw = frame.width * scale
        val dh = frame.height * scale
        val src = Rect(0, 0, frame.width, frame.height)
        val dst = RectF(
          (w - dw) / 2f,
          (h - dh) / 2f,
          (w + dw) / 2f,
          (h + dh) / 2f,
        )
        canvas.drawBitmap(
          frame,
          src,
          dst,
          Paint(Paint.ANTI_ALIAS_FLAG).apply { filterBitmap = true },
        )
        canvas.drawRect(
          0f,
          0f,
          w,
          h,
          Paint().apply { color = alpha(bg, 0.62f) },
        )
      }
    }
    val stats = listOf(
      "Jarak" to distanceText,
      "Durasi" to durationText,
      "Rata-rata" to avgSpeedText,
      "Tertinggi" to maxSpeedText,
    )
    when (template) {
      "animated_route" -> {
        drawTitle(canvas, title, dateText, RectF(w * 0.08f, h * 0.06f, w * 0.92f, h * 0.18f), minSide, phase(progress, 0.0, 0.14), false, false)
        drawRoute(canvas, RectF(w * 0.06f, h * 0.18f, w * 0.94f, h * 0.76f), routePoints, phase(progress, 0.18, 0.65), minSide, true, 1f)
        drawStatsRow(canvas, RectF(w * 0.06f, h * 0.8f, w * 0.94f, h * 0.92f), minSide, phase(progress, 0.62, 0.84), stats)
      }
      "social_media" -> {
        val opening = phase(progress, 0.0, 0.14)
        val band = RectF(w * 0.05f, h * 0.05f, w * 0.95f, h * 0.25f)
        canvas.drawRoundRect(band, minSide * 0.05f, minSide * 0.05f, Paint(Paint.ANTI_ALIAS_FLAG).apply { color = alpha(accent, 0.18f * opening) })
        drawTitle(canvas, title, dateText, RectF(w * 0.09f, h * 0.085f, w * 0.91f, h * 0.225f), minSide, opening, false, true)
        drawRoute(canvas, RectF(w * 0.1f, h * 0.28f, w * 0.9f, h * 0.62f), routePoints, phase(progress, 0.18, 0.65), minSide, false, 1f)
        drawStatsGrid(canvas, RectF(w * 0.06f, h * 0.65f, w * 0.94f, h * 0.91f), minSide, phase(progress, 0.62, 0.84), stats, true)
      }
      "minimal_statistics" -> {
        drawTitle(canvas, title, dateText, RectF(w * 0.08f, h * 0.06f, w * 0.92f, h * 0.18f), minSide, phase(progress, 0.0, 0.14), false, false)
        drawStatsGrid(canvas, RectF(w * 0.08f, h * 0.22f, w * 0.92f, h * 0.7f), minSide, phase(progress, 0.62, 0.84), stats, true)
        drawRoute(canvas, RectF(w * 0.3f, h * 0.72f, w * 0.7f, h * 0.9f), routePoints, phase(progress, 0.18, 0.65), minSide, false, 0.55f)
      }
      else -> {
        val opening = phase(progress, 0.0, 0.16)
        val introFade = max(0f, 1 - phase(progress, 0.2, 0.3))
        drawTitle(canvas, title, dateText, RectF(w * 0.08f, h * 0.12f, w * 0.92f, h * 0.28f), minSide, opening * introFade, true, true)
        drawRoute(canvas, RectF(w * 0.1f, h * 0.3f, w * 0.9f, h * 0.7f), routePoints, phase(progress, 0.18, 0.65), minSide, true, 1f)
        drawStatsRow(canvas, RectF(w * 0.06f, h * 0.78f, w * 0.94f, h * 0.9f), minSide, phase(progress, 0.62, 0.84), stats)
      }
    }

    if (progress >= 0.86) {
      val closing = phase(progress, 0.86, 1.0)
      canvas.drawRect(0f, 0f, w, h, Paint().apply { color = alpha(bg, 0.78f * closing) })
      drawText(canvas, "MotoLog", RectF(0f, h * 0.44f, w, h * 0.59f), minSide * 0.12f, Typeface.BOLD, alpha(textColor, closing), true)
      drawText(canvas, "Catat. Rawat. Jalan terus.", RectF(0f, h * 0.58f, w, h * 0.64f), minSide * 0.038f, Typeface.NORMAL, alpha(muted, closing), true)
    }
  }

  private fun drawTitle(
    canvas: Canvas, title: String, date: String, rect: RectF, minSide: Float,
    opacity: Float, centered: Boolean, large: Boolean,
  ) {
    if (opacity <= 0f) return
    drawText(canvas, title, RectF(rect.left, rect.top, rect.right, rect.top + rect.height() * 0.72f), minSide * (if (large) 0.075f else 0.055f), Typeface.BOLD, alpha(textColor, opacity), centered)
    drawText(canvas, date, RectF(rect.left, rect.top + rect.height() * (if (large) 0.72f else 0.78f), rect.right, rect.bottom), minSide * 0.035f, Typeface.NORMAL, alpha(muted, opacity), centered)
  }

  private fun drawRoute(
    canvas: Canvas, rect: RectF, points: List<Float>, progress: Float, minSide: Float,
    glow: Boolean, strokeScale: Float,
  ) {
    canvas.drawRoundRect(rect, minSide * 0.04f, minSide * 0.04f, Paint(Paint.ANTI_ALIAS_FLAG).apply { color = alpha(surface, 0.65f) })
    val count = points.size / 2
    if (count < 2) {
      drawText(canvas, "Rute tidak tersedia", RectF(rect.left, rect.centerY() - minSide * 0.025f, rect.right, rect.centerY() + minSide * 0.035f), minSide * 0.038f, Typeface.NORMAL, muted, true)
      return
    }
    if (progress <= 0f) return
    val pad = 0.06f
    val innerLeft = rect.left + rect.width() * pad
    val innerTop = rect.top + rect.height() * pad
    val innerWidth = rect.width() * (1 - pad * 2)
    val innerHeight = rect.height() * (1 - pad * 2)
    fun px(index: Int) = innerLeft + points[index * 2] * innerWidth
    fun py(index: Int) = innerTop + points[index * 2 + 1] * innerHeight
    val total = count - 1
    val visible = total * min(1f, max(0f, progress))
    val path = Path()
    path.moveTo(px(0), py(0))
    var lastX = px(0)
    var lastY = py(0)
    for (i in 0 until total) {
      val sx = px(i)
      val sy = py(i)
      val ex = px(i + 1)
      val ey = py(i + 1)
      val whole = visible.toInt()
      if (i < whole) {
        path.lineTo(ex, ey)
        lastX = ex
        lastY = ey
      } else if (i < visible) {
        val t = visible - i
        val partialX = sx + (ex - sx) * t
        val partialY = sy + (ey - sy) * t
        path.lineTo(partialX, partialY)
        lastX = partialX
        lastY = partialY
        break
      } else {
        break
      }
    }
    val stroke = Paint(Paint.ANTI_ALIAS_FLAG).apply {
      style = Paint.Style.STROKE
      strokeCap = Paint.Cap.ROUND
      strokeJoin = Paint.Join.ROUND
    }
    if (glow) {
      stroke.color = alpha(accent, 0.25f)
      stroke.strokeWidth = minSide * 0.05f * strokeScale
      canvas.drawPath(path, stroke)
    }
    stroke.color = accent
    stroke.strokeWidth = minSide * 0.018f * strokeScale
    canvas.drawPath(path, stroke)
    canvas.drawCircle(px(0), py(0), minSide * 0.014f, Paint(Paint.ANTI_ALIAS_FLAG).apply { color = green })
    canvas.drawCircle(lastX, lastY, minSide * 0.014f, Paint(Paint.ANTI_ALIAS_FLAG).apply { color = textColor })
  }

  private fun drawStatsRow(
    canvas: Canvas, rect: RectF, minSide: Float, opacity: Float,
    stats: List<Pair<String, String>>,
  ) {
    if (opacity <= 0f) return
    val gap = rect.width() * 0.02f
    val cellWidth = (rect.width() - gap * 3) / 4
    stats.forEachIndexed { index, stat ->
      val cell = RectF(
        rect.left + index * (cellWidth + gap), rect.top,
        rect.left + index * (cellWidth + gap) + cellWidth, rect.bottom,
      )
      canvas.drawRoundRect(cell, minSide * 0.03f, minSide * 0.03f, Paint(Paint.ANTI_ALIAS_FLAG).apply { color = alpha(surfaceAlt, opacity) })
      drawText(canvas, stat.first, RectF(cell.left, cell.top + cell.height() * 0.18f, cell.right, cell.top + cell.height() * 0.48f), minSide * 0.026f, Typeface.NORMAL, alpha(muted, opacity), true)
      drawText(canvas, stat.second, RectF(cell.left, cell.top + cell.height() * 0.46f, cell.right, cell.top + cell.height() * 0.84f), minSide * 0.04f, Typeface.BOLD, alpha(textColor, opacity), true)
    }
  }

  private fun drawStatsGrid(
    canvas: Canvas, rect: RectF, minSide: Float, opacity: Float,
    stats: List<Pair<String, String>>, large: Boolean,
  ) {
    if (opacity <= 0f) return
    val labels = listOf(
      stats[0],
      stats[1],
      "Kecepatan rata-rata" to stats[2].second,
      "Kecepatan tertinggi" to stats[3].second,
    )
    val gap = rect.width() * 0.03f
    val cellWidth = (rect.width() - gap) / 2
    val cellHeight = (rect.height() - gap) / 2
    labels.forEachIndexed { index, stat ->
      val col = index % 2
      val row = index / 2
      val cell = RectF(
        rect.left + col * (cellWidth + gap), rect.top + row * (cellHeight + gap),
        rect.left + col * (cellWidth + gap) + cellWidth, rect.top + row * (cellHeight + gap) + cellHeight,
      )
      canvas.drawRoundRect(cell, minSide * 0.035f, minSide * 0.035f, Paint(Paint.ANTI_ALIAS_FLAG).apply { color = alpha(surfaceAlt, opacity) })
      drawText(canvas, stat.first, RectF(cell.left + cell.width() * 0.08f, cell.top + cell.height() * 0.18f, cell.right - cell.width() * 0.08f, cell.top + cell.height() * 0.46f), minSide * 0.028f, Typeface.NORMAL, alpha(muted, opacity), false)
      drawText(canvas, stat.second, RectF(cell.left + cell.width() * 0.08f, cell.top + cell.height() * (if (large) 0.42f else 0.46f), cell.right - cell.width() * 0.08f, cell.bottom - cell.height() * 0.12f), minSide * (if (large) 0.06f else 0.05f), Typeface.BOLD, alpha(textColor, opacity), false)
    }
  }

  private fun drawText(
    canvas: Canvas, value: String, rect: RectF, fontSize: Float, typefaceStyle: Int,
    color: Int, centered: Boolean,
  ) {
    if (Color.alpha(color) == 0 || rect.width() <= 0f || rect.height() <= 0f) return
    val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
      this.color = color
      textSize = fontSize
      typeface = Typeface.create(Typeface.DEFAULT, typefaceStyle)
      textAlign = if (centered) Paint.Align.CENTER else Paint.Align.LEFT
    }
    var measured = paint.measureText(value)
    if (measured > rect.width() && measured > 0f) {
      paint.textSize = fontSize * (rect.width() / measured)
      measured = paint.measureText(value)
    }
    val metrics = paint.fontMetrics
    val textHeight = metrics.descent - metrics.ascent
    val baseline = rect.top + (rect.height() - textHeight) / 2 - metrics.ascent
    val x = if (centered) rect.centerX() else rect.left
    canvas.save()
    canvas.clipRect(rect)
    canvas.drawText(value, x, baseline, paint)
    canvas.restore()
  }
}
