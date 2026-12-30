import AVFoundation
import CoreGraphics
import CoreVideo
import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let videoRenderer = RideVideoRenderer()

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let channel = FlutterMethodChannel(
      name: "app.motolog/ride_video",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    videoRenderer.attach(channel: channel)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(FlutterError(code: "render_failed", message: "Renderer tidak tersedia", details: nil))
        return
      }
      self.videoRenderer.handle(call, result: result)
    }
  }
}

/// On-device storyboard renderer using CoreGraphics frames + AVAssetWriter H.264.
final class RideVideoRenderer {
  private weak var channel: FlutterMethodChannel?
  private let stateQueue = DispatchQueue(label: "app.motolog.ride_video.state")
  private var cancelledTasks = Set<String>()
  private var activeTasks = Set<String>()
  private var backgroundTasks: [String: UIBackgroundTaskIdentifier] = [:]
  private let renderQueue = DispatchQueue(
    label: "app.motolog.ride_video.render",
    qos: .userInitiated
  )

  private let bg = UIColor(hex: 0x0B0D10)
  private let surface = UIColor(hex: 0x15191F)
  private let surfaceAlt = UIColor(hex: 0x1C222A)
  private let accent = UIColor(hex: 0xFF6B2C)
  private let textColor = UIColor(hex: 0xF4F5F7)
  private let muted = UIColor(hex: 0x9299A4)
  private let green = UIColor(hex: 0x39C98A)

  func attach(channel: FlutterMethodChannel) {
    self.channel = channel
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "capabilities":
      let memory = ProcessInfo.processInfo.physicalMemory
      let maxHeight = memory >= 3 * 1024 * 1024 * 1024 ? 1080 : 720
      result(["maxHeight": maxHeight])
    case "cancel":
      if let args = call.arguments as? [String: Any],
        let taskId = args["taskId"] as? String
      {
        stateQueue.sync { cancelledTasks.insert(taskId) }
      }
      result(nil)
    case "render":
      guard let args = call.arguments as? [String: Any],
        let taskId = args["taskId"] as? String,
        let outputPath = args["outputPath"] as? String
      else {
        result(FlutterError(code: "render_failed", message: "Argumen render tidak valid", details: nil))
        return
      }
      if ProcessInfo.processInfo.physicalMemory < 1_500_000_000 {
        result(FlutterError(code: "low_memory", message: "Memori perangkat tidak cukup", details: nil))
        return
      }
      let alreadyActive = stateQueue.sync { () -> Bool in
        if activeTasks.contains(taskId) { return true }
        activeTasks.insert(taskId)
        cancelledTasks.remove(taskId)
        return false
      }
      if alreadyActive {
        result(FlutterError(code: "render_failed", message: "Tugas render sudah berjalan", details: nil))
        return
      }
      let bgTask = UIApplication.shared.beginBackgroundTask(
        withName: "MotoLogRideVideo-\(taskId)"
      ) { [weak self] in
        self?.stateQueue.sync { self?.cancelledTasks.insert(taskId) }
      }
      stateQueue.sync { backgroundTasks[taskId] = bgTask }
      renderQueue.async { [weak self] in
        guard let self else { return }
        do {
          try self.render(taskId: taskId, spec: args, outputPath: outputPath)
          self.finishTask(taskId)
          DispatchQueue.main.async { result(["path": outputPath]) }
        } catch let error as RenderError {
          self.finishTask(taskId)
          if error.code != "cancelled" {
            try? FileManager.default.removeItem(atPath: outputPath)
          } else {
            try? FileManager.default.removeItem(atPath: outputPath)
          }
          DispatchQueue.main.async {
            result(FlutterError(code: error.code, message: error.message, details: nil))
          }
        } catch {
          self.finishTask(taskId)
          try? FileManager.default.removeItem(atPath: outputPath)
          DispatchQueue.main.async {
            result(FlutterError(code: "render_failed", message: error.localizedDescription, details: nil))
          }
        }
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func finishTask(_ taskId: String) {
    let bgTask = stateQueue.sync { () -> UIBackgroundTaskIdentifier in
      activeTasks.remove(taskId)
      cancelledTasks.remove(taskId)
      return backgroundTasks.removeValue(forKey: taskId) ?? .invalid
    }
    if bgTask != .invalid {
      DispatchQueue.main.async {
        UIApplication.shared.endBackgroundTask(bgTask)
      }
    }
  }

  private func isCancelled(_ taskId: String) -> Bool {
    stateQueue.sync { cancelledTasks.contains(taskId) }
  }

  private struct RenderError: Error {
    let code: String
    let message: String
  }

  private func render(taskId: String, spec: [String: Any], outputPath: String) throws {
    let width = (spec["width"] as? NSNumber)?.intValue ?? 1080
    let height = (spec["height"] as? NSNumber)?.intValue ?? 1920
    let fps = (spec["fps"] as? NSNumber)?.intValue ?? 30
    let duration = (spec["durationSeconds"] as? NSNumber)?.doubleValue ?? 8.0
    let template = spec["template"] as? String ?? "cinematic"
    let title = spec["title"] as? String ?? "Perjalanan MotoLog"
    let dateText = spec["dateText"] as? String ?? "-"
    let distanceText = spec["distanceText"] as? String ?? "-"
    let durationText = spec["durationText"] as? String ?? "-"
    let avgSpeedText = spec["avgSpeedText"] as? String ?? "-"
    let maxSpeedText = spec["maxSpeedText"] as? String ?? "-"
    let rawPoints = spec["routePoints"] as? [[String: Any]] ?? []
    let points: [CGPoint] = rawPoints.compactMap { item in
      guard let x = (item["x"] as? NSNumber)?.doubleValue,
        let y = (item["y"] as? NSNumber)?.doubleValue
      else { return nil }
      return CGPoint(x: x, y: y)
    }
    let media = loadMedia(spec["media"] as? [[String: Any]] ?? [])
    let totalFrames = max(1, Int((duration * Double(fps)).rounded()))

    let url = URL(fileURLWithPath: outputPath)
    try? FileManager.default.createDirectory(
      at: url.deletingLastPathComponent(),
      withIntermediateDirectories: true
    )
    if FileManager.default.fileExists(atPath: outputPath) {
      try FileManager.default.removeItem(at: url)
    }

    let writer = try AVAssetWriter(outputURL: url, fileType: .mp4)
    let bitrate = max(2_000_000, width * height * 3)
    let settings: [String: Any] = [
      AVVideoCodecKey: AVVideoCodecType.h264,
      AVVideoWidthKey: width,
      AVVideoHeightKey: height,
      AVVideoCompressionPropertiesKey: [
        AVVideoAverageBitRateKey: bitrate,
        AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel,
        AVVideoMaxKeyFrameIntervalKey: fps,
      ],
    ]
    let input = AVAssetWriterInput(mediaType: .video, outputSettings: settings)
    input.expectsMediaDataInRealTime = false
    let attributes: [String: Any] = [
      kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
      kCVPixelBufferWidthKey as String: width,
      kCVPixelBufferHeightKey as String: height,
    ]
    let adaptor = AVAssetWriterInputPixelBufferAdaptor(
      assetWriterInput: input,
      sourcePixelBufferAttributes: attributes
    )
    guard writer.canAdd(input) else {
      throw RenderError(code: "render_failed", message: "Encoder video tidak tersedia")
    }
    writer.add(input)
    guard writer.startWriting() else {
      throw RenderError(
        code: "render_failed",
        message: writer.error?.localizedDescription ?? "Tidak bisa memulai encoder"
      )
    }
    writer.startSession(atSourceTime: .zero)

    var lastReported = -1
    for frame in 0..<totalFrames {
      if isCancelled(taskId) {
        writer.cancelWriting()
        throw RenderError(code: "cancelled", message: "Render dibatalkan")
      }
      var waited = 0
      while !input.isReadyForMoreMediaData {
        if isCancelled(taskId) {
          writer.cancelWriting()
          throw RenderError(code: "cancelled", message: "Render dibatalkan")
        }
        usleep(2000)
        waited += 1
        if waited > 15000 {
          writer.cancelWriting()
          throw RenderError(code: "render_failed", message: "Encoder video macet")
        }
      }
      guard let pool = adaptor.pixelBufferPool else {
        writer.cancelWriting()
        throw RenderError(code: "render_failed", message: "Buffer video tidak tersedia")
      }
      var buffer: CVPixelBuffer?
      CVPixelBufferPoolCreatePixelBuffer(nil, pool, &buffer)
      guard let pixelBuffer = buffer else {
        writer.cancelWriting()
        throw RenderError(code: "low_memory", message: "Gagal membuat frame video")
      }
      autoreleasepool {
        drawFrame(
          pixelBuffer: pixelBuffer,
          width: width,
          height: height,
          progress: Double(frame) / Double(max(1, totalFrames - 1)),
          template: template,
          title: title,
          dateText: dateText,
          distanceText: distanceText,
          durationText: durationText,
          avgSpeedText: avgSpeedText,
          maxSpeedText: maxSpeedText,
          points: points,
          media: media
        )
      }
      let time = CMTime(value: CMTimeValue(frame), timescale: CMTimeScale(fps))
      if !adaptor.append(pixelBuffer, withPresentationTime: time) {
        writer.cancelWriting()
        throw RenderError(
          code: "render_failed",
          message: writer.error?.localizedDescription ?? "Gagal menulis frame video"
        )
      }
      let percent = Int((Double(frame + 1) / Double(totalFrames)) * 100)
      if percent != lastReported && percent % 2 == 0 {
        lastReported = percent
        reportProgress(taskId: taskId, progress: Double(frame + 1) / Double(totalFrames))
      }
    }

    if isCancelled(taskId) {
      writer.cancelWriting()
      throw RenderError(code: "cancelled", message: "Render dibatalkan")
    }
    input.markAsFinished()
    let semaphore = DispatchSemaphore(value: 0)
    writer.finishWriting { semaphore.signal() }
    semaphore.wait()
    if writer.status != .completed {
      throw RenderError(
        code: "render_failed",
        message: writer.error?.localizedDescription ?? "Render video gagal"
      )
    }
    if let audioPath = spec["audioPath"] as? String,
      !audioPath.isEmpty,
      FileManager.default.fileExists(atPath: audioPath)
    {
      let videoTemp = URL(fileURLWithPath: outputPath + ".video.mp4")
      try? FileManager.default.removeItem(at: videoTemp)
      // Move the encoded video aside, then mux audio into the final path.
      try FileManager.default.moveItem(at: url, to: videoTemp)
      do {
        try muxAudio(
          videoURL: videoTemp,
          audioURL: URL(fileURLWithPath: audioPath),
          outputURL: url
        )
        try? FileManager.default.removeItem(at: videoTemp)
      } catch {
        try? FileManager.default.removeItem(at: videoTemp)
        throw error
      }
    }
  }

  private struct MediaClip {
    let frames: [CGImage]
  }

  private func downsample(_ image: UIImage, maxSide: CGFloat = 1440) -> CGImage? {
    let w = image.size.width
    let h = image.size.height
    guard w > 0, h > 0 else { return nil }
    let scale = min(1, maxSide / max(w, h))
    let target = CGSize(width: w * scale, height: h * scale)
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    let renderer = UIGraphicsImageRenderer(size: target, format: format)
    let rendered = renderer.image { _ in
      image.draw(in: CGRect(origin: .zero, size: target))
    }
    return rendered.cgImage
  }

  private func loadMedia(_ raw: [[String: Any]]) -> [MediaClip] {
    var clips: [MediaClip] = []
    for item in raw {
      if clips.count >= 12 { break }
      guard let kind = item["kind"] as? String,
        let path = item["path"] as? String,
        FileManager.default.fileExists(atPath: path)
      else { continue }
      if kind == "image" {
        if let image = UIImage(contentsOfFile: path),
          let cg = downsample(image)
        {
          clips.append(MediaClip(frames: [cg]))
        }
        continue
      }
      let asset = AVURLAsset(url: URL(fileURLWithPath: path))
      let seconds = CMTimeGetSeconds(asset.duration)
      guard seconds.isFinite, seconds > 0 else { continue }
      let generator = AVAssetImageGenerator(asset: asset)
      generator.appliesPreferredTrackTransform = true
      generator.maximumSize = CGSize(width: 1440, height: 1440)
      generator.requestedTimeToleranceBefore = CMTime(seconds: 0.1, preferredTimescale: 600)
      generator.requestedTimeToleranceAfter = CMTime(seconds: 0.1, preferredTimescale: 600)
      var frames: [CGImage] = []
      let sampleCount = 8
      for index in 0..<sampleCount {
        let time = CMTime(
          seconds: seconds * (Double(index) + 0.5) / Double(sampleCount),
          preferredTimescale: 600
        )
        if let cg = try? generator.copyCGImage(at: time, actualTime: nil) {
          frames.append(cg)
        }
      }
      if !frames.isEmpty {
        clips.append(MediaClip(frames: frames))
      }
    }
    return clips
  }

  private func drawCover(image: CGImage, in context: CGContext, bounds: CGRect) {
    let iw = CGFloat(image.width)
    let ih = CGFloat(image.height)
    guard iw > 0, ih > 0 else { return }
    let scale = max(bounds.width / iw, bounds.height / ih)
    let dw = iw * scale
    let dh = ih * scale
    let rect = CGRect(
      x: bounds.midX - dw / 2,
      y: bounds.midY - dh / 2,
      width: dw,
      height: dh
    )
    context.saveGState()
    context.clip(to: bounds)
    context.translateBy(x: rect.minX, y: rect.maxY)
    context.scaleBy(x: 1, y: -1)
    context.draw(
      image,
      in: CGRect(x: 0, y: 0, width: rect.width, height: rect.height)
    )
    context.restoreGState()
  }

  private func muxAudio(videoURL: URL, audioURL: URL, outputURL: URL) throws {
    let videoAsset = AVURLAsset(url: videoURL)
    let audioAsset = AVURLAsset(url: audioURL)
    guard let videoSource = videoAsset.tracks(withMediaType: .video).first else {
      throw RenderError(code: "render_failed", message: "Video hasil render tidak valid")
    }
    let composition = AVMutableComposition()
    guard
      let videoTrack = composition.addMutableTrack(
        withMediaType: .video,
        preferredTrackID: kCMPersistentTrackID_Invalid
      )
    else {
      throw RenderError(code: "render_failed", message: "Gagal menyiapkan trek video")
    }
    let videoDuration = videoAsset.duration
    try videoTrack.insertTimeRange(
      CMTimeRange(start: .zero, duration: videoDuration),
      of: videoSource,
      at: .zero
    )
    videoTrack.preferredTransform = videoSource.preferredTransform
    if let audioSource = audioAsset.tracks(withMediaType: .audio).first,
      let audioTrack = composition.addMutableTrack(
        withMediaType: .audio,
        preferredTrackID: kCMPersistentTrackID_Invalid
      ),
      audioAsset.duration.isValid,
      CMTimeGetSeconds(audioAsset.duration) > 0.05
    {
      let audioDuration = audioAsset.duration
      var cursor = CMTime.zero
      while CMTimeCompare(cursor, videoDuration) < 0 {
        let remaining = CMTimeSubtract(videoDuration, cursor)
        let chunk = CMTimeCompare(audioDuration, remaining) < 0 ? audioDuration : remaining
        try audioTrack.insertTimeRange(
          CMTimeRange(start: .zero, duration: chunk),
          of: audioSource,
          at: cursor
        )
        cursor = CMTimeAdd(cursor, chunk)
      }
    }
    try exportComposition(
      composition,
      preset: AVAssetExportPresetPassthrough,
      outputURL: outputURL
    )
  }

  private func exportComposition(
    _ composition: AVComposition,
    preset: String,
    outputURL: URL
  ) throws {
    try? FileManager.default.removeItem(at: outputURL)
    guard let session = AVAssetExportSession(asset: composition, presetName: preset) else {
      throw RenderError(code: "render_failed", message: "Encoder audio tidak tersedia")
    }
    session.outputURL = outputURL
    session.outputFileType = .mp4
    session.shouldOptimizeForNetworkUse = false
    let semaphore = DispatchSemaphore(value: 0)
    session.exportAsynchronously { semaphore.signal() }
    semaphore.wait()
    if session.status != .completed {
      throw RenderError(
        code: "render_failed",
        message: session.error?.localizedDescription ?? "Gagal menggabungkan musik"
      )
    }
  }

  private func reportProgress(taskId: String, progress: Double) {
    let clamped = min(1.0, max(0.0, progress))
    DispatchQueue.main.async { [weak self] in
      self?.channel?.invokeMethod(
        "progress",
        arguments: ["taskId": taskId, "progress": clamped]
      )
    }
  }

  private func smooth(_ value: Double) -> CGFloat {
    let t = CGFloat(min(1.0, max(0.0, value)))
    return t * t * (3 - 2 * t)
  }

  private func phase(_ progress: Double, _ start: Double, _ end: Double) -> CGFloat {
    smooth((progress - start) / (end - start))
  }

  private func drawFrame(
    pixelBuffer: CVPixelBuffer,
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
    points: [CGPoint],
    media: [MediaClip]
  ) {
    CVPixelBufferLockBaseAddress(pixelBuffer, [])
    defer { CVPixelBufferUnlockBaseAddress(pixelBuffer, []) }
    guard let base = CVPixelBufferGetBaseAddress(pixelBuffer) else { return }
    let bytesPerRow = CVPixelBufferGetBytesPerRow(pixelBuffer)
    let colorSpace = CGColorSpaceCreateDeviceRGB()
    let bitmapInfo = CGBitmapInfo.byteOrder32Little.rawValue
      | CGImageAlphaInfo.noneSkipFirst.rawValue
    guard
      let context = CGContext(
        data: base,
        width: width,
        height: height,
        bitsPerComponent: 8,
        bytesPerRow: bytesPerRow,
        space: colorSpace,
        bitmapInfo: bitmapInfo
      )
    else { return }

    // Flip to a top-left origin so layout matches the Dart preview.
    context.translateBy(x: 0, y: CGFloat(height))
    context.scaleBy(x: 1, y: -1)
    UIGraphicsPushContext(context)
    defer { UIGraphicsPopContext() }

    let w = CGFloat(width)
    let h = CGFloat(height)
    let minSide = min(w, h)
    let bounds = CGRect(x: 0, y: 0, width: w, height: h)
    bg.setFill()
    context.fill(bounds)
    drawBackgroundGlow(in: context, bounds: bounds, template: template)
    if !media.isEmpty {
      let position = max(0, min(Double(media.count) - 0.0001, progress * Double(media.count)))
      let slot = Int(position)
      let clip = media[slot]
      if !clip.frames.isEmpty {
        let local = position - Double(slot)
        let frameIndex = min(
          clip.frames.count - 1,
          max(0, Int(local * Double(clip.frames.count)))
        )
        drawCover(image: clip.frames[frameIndex], in: context, bounds: bounds)
        bg.withAlphaComponent(0.62).setFill()
        context.fill(bounds)
      }
    }
    let stats: [(String, String)] = [
      ("Jarak", distanceText),
      ("Durasi", durationText),
      ("Rata-rata", avgSpeedText),
      ("Tertinggi", maxSpeedText),
    ]

    switch template {
    case "animated_route":
      drawAnimatedRoute(
        context: context, w: w, h: h, minSide: minSide, progress: progress,
        title: title, dateText: dateText, points: points, stats: stats)
    case "social_media":
      drawSocial(
        context: context, w: w, h: h, minSide: minSide, progress: progress,
        title: title, dateText: dateText, points: points, stats: stats)
    case "minimal_statistics":
      drawMinimal(
        context: context, w: w, h: h, minSide: minSide, progress: progress,
        title: title, dateText: dateText, points: points, stats: stats)
    default:
      drawCinematic(
        context: context, w: w, h: h, minSide: minSide, progress: progress,
        title: title, dateText: dateText, points: points, stats: stats)
    }

    if progress >= 0.86 {
      let closing = phase(progress, 0.86, 1.0)
      bg.withAlphaComponent(0.78 * closing).setFill()
      context.fill(bounds)
      drawText(
        "MotoLog",
        in: CGRect(x: 0, y: h * 0.44, width: w, height: minSide * 0.15),
        fontSize: minSide * 0.12,
        weight: .black,
        color: textColor.withAlphaComponent(closing),
        alignment: .center
      )
      drawText(
        "Catat. Rawat. Jalan terus.",
        in: CGRect(x: 0, y: h * 0.58, width: w, height: minSide * 0.05),
        fontSize: minSide * 0.038,
        weight: .medium,
        color: muted.withAlphaComponent(closing),
        alignment: .center
      )
    }
  }

  private func drawBackgroundGlow(in context: CGContext, bounds: CGRect, template: String) {
    let colors: [CGColor] = template == "social_media"
      ? [UIColor(hex: 0x2A1A12).cgColor, bg.cgColor]
      : [UIColor(hex: 0x17202B).cgColor, bg.cgColor]
    if let gradient = CGGradient(
      colorsSpace: CGColorSpaceCreateDeviceRGB(),
      colors: colors as CFArray,
      locations: [0, 1]
    ) {
      let center = CGPoint(x: bounds.width * 0.3, y: bounds.height * 0.28)
      context.drawRadialGradient(
        gradient,
        startCenter: center,
        startRadius: 0,
        endCenter: center,
        endRadius: max(bounds.width, bounds.height) * 0.9,
        options: [.drawsAfterEndLocation]
      )
    }
  }

  private func drawCinematic(
    context: CGContext, w: CGFloat, h: CGFloat, minSide: CGFloat, progress: Double,
    title: String, dateText: String, points: [CGPoint], stats: [(String, String)]
  ) {
    let opening = phase(progress, 0, 0.16)
    let introFade = max(0, 1 - phase(progress, 0.2, 0.3))
    drawTitle(
      title: title, date: dateText,
      rect: CGRect(x: w * 0.08, y: h * 0.12, width: w * 0.84, height: h * 0.16),
      minSide: minSide, opacity: opening * introFade, centered: true, large: true
    )
    drawRoute(
      context: context,
      rect: CGRect(x: w * 0.1, y: h * 0.3, width: w * 0.8, height: h * 0.4),
      points: points,
      progress: phase(progress, 0.18, 0.65),
      minSide: minSide,
      glow: true
    )
    drawStatsRow(
      context: context,
      rect: CGRect(x: w * 0.06, y: h * 0.78, width: w * 0.88, height: h * 0.12),
      minSide: minSide,
      opacity: phase(progress, 0.62, 0.84),
      stats: stats
    )
  }

  private func drawAnimatedRoute(
    context: CGContext, w: CGFloat, h: CGFloat, minSide: CGFloat, progress: Double,
    title: String, dateText: String, points: [CGPoint], stats: [(String, String)]
  ) {
    drawTitle(
      title: title, date: dateText,
      rect: CGRect(x: w * 0.08, y: h * 0.06, width: w * 0.84, height: h * 0.12),
      minSide: minSide, opacity: phase(progress, 0, 0.14), centered: false, large: false
    )
    drawRoute(
      context: context,
      rect: CGRect(x: w * 0.06, y: h * 0.18, width: w * 0.88, height: h * 0.58),
      points: points,
      progress: phase(progress, 0.18, 0.65),
      minSide: minSide,
      glow: true
    )
    drawStatsRow(
      context: context,
      rect: CGRect(x: w * 0.06, y: h * 0.8, width: w * 0.88, height: h * 0.12),
      minSide: minSide,
      opacity: phase(progress, 0.62, 0.84),
      stats: stats
    )
  }

  private func drawSocial(
    context: CGContext, w: CGFloat, h: CGFloat, minSide: CGFloat, progress: Double,
    title: String, dateText: String, points: [CGPoint], stats: [(String, String)]
  ) {
    let opening = phase(progress, 0, 0.14)
    let band = CGRect(x: w * 0.05, y: h * 0.05, width: w * 0.9, height: h * 0.2)
    accent.withAlphaComponent(0.18 * opening).setFill()
    UIBezierPath(roundedRect: band, cornerRadius: minSide * 0.05).fill()
    drawTitle(
      title: title, date: dateText,
      rect: CGRect(x: w * 0.09, y: h * 0.085, width: w * 0.82, height: h * 0.14),
      minSide: minSide, opacity: opening, centered: false, large: true
    )
    drawRoute(
      context: context,
      rect: CGRect(x: w * 0.1, y: h * 0.28, width: w * 0.8, height: h * 0.34),
      points: points,
      progress: phase(progress, 0.18, 0.65),
      minSide: minSide,
      glow: false
    )
    drawStatsGrid(
      context: context,
      rect: CGRect(x: w * 0.06, y: h * 0.65, width: w * 0.88, height: h * 0.26),
      minSide: minSide,
      opacity: phase(progress, 0.62, 0.84),
      stats: stats,
      large: true
    )
  }

  private func drawMinimal(
    context: CGContext, w: CGFloat, h: CGFloat, minSide: CGFloat, progress: Double,
    title: String, dateText: String, points: [CGPoint], stats: [(String, String)]
  ) {
    drawTitle(
      title: title, date: dateText,
      rect: CGRect(x: w * 0.08, y: h * 0.06, width: w * 0.84, height: h * 0.12),
      minSide: minSide, opacity: phase(progress, 0, 0.14), centered: false, large: false
    )
    drawStatsGrid(
      context: context,
      rect: CGRect(x: w * 0.08, y: h * 0.22, width: w * 0.84, height: h * 0.48),
      minSide: minSide,
      opacity: phase(progress, 0.62, 0.84),
      stats: stats,
      large: true
    )
    drawRoute(
      context: context,
      rect: CGRect(x: w * 0.3, y: h * 0.72, width: w * 0.4, height: h * 0.18),
      points: points,
      progress: phase(progress, 0.18, 0.65),
      minSide: minSide,
      glow: false,
      strokeScale: 0.55
    )
  }

  private func drawTitle(
    title: String, date: String, rect: CGRect, minSide: CGFloat,
    opacity: CGFloat, centered: Bool, large: Bool
  ) {
    if opacity <= 0 { return }
    let alignment: NSTextAlignment = centered ? .center : .left
    drawText(
      title,
      in: CGRect(
        x: rect.minX, y: rect.minY, width: rect.width,
        height: rect.height * (large ? 0.72 : 0.72)
      ),
      fontSize: minSide * (large ? 0.075 : 0.055),
      weight: .heavy,
      color: textColor.withAlphaComponent(opacity),
      alignment: alignment,
      maxLines: 2
    )
    drawText(
      date,
      in: CGRect(
        x: rect.minX, y: rect.minY + rect.height * (large ? 0.72 : 0.78),
        width: rect.width, height: minSide * 0.05
      ),
      fontSize: minSide * 0.035,
      weight: .medium,
      color: muted.withAlphaComponent(opacity),
      alignment: alignment
    )
  }

  private func drawRoute(
    context: CGContext, rect: CGRect, points: [CGPoint], progress: CGFloat,
    minSide: CGFloat, glow: Bool, strokeScale: CGFloat = 1
  ) {
    let card = UIBezierPath(roundedRect: rect, cornerRadius: minSide * 0.04)
    surface.withAlphaComponent(0.65).setFill()
    card.fill()
    guard points.count >= 2, progress > 0 else {
      if points.count < 2 {
        drawText(
          "Rute tidak tersedia",
          in: CGRect(
            x: rect.minX, y: rect.midY - minSide * 0.025,
            width: rect.width, height: minSide * 0.06
          ),
          fontSize: minSide * 0.038,
          weight: .medium,
          color: muted,
          alignment: .center
        )
      }
      return
    }
    let pad = 0.06
    let inner = CGRect(
      x: rect.minX + rect.width * pad,
      y: rect.minY + rect.height * pad,
      width: rect.width * (1 - pad * 2),
      height: rect.height * (1 - pad * 2)
    )
    func project(_ point: CGPoint) -> CGPoint {
      CGPoint(
        x: inner.minX + point.x * inner.width,
        y: inner.minY + point.y * inner.height
      )
    }
    let total = points.count - 1
    let visible = Double(total) * Double(max(0, min(1, progress)))
    let path = UIBezierPath()
    let first = project(points[0])
    path.move(to: first)
    var last = first
    for i in 0..<total {
      let start = project(points[i])
      let end = project(points[i + 1])
      if Double(i) < visible.rounded(.down) {
        path.addLine(to: end)
        last = end
      } else if Double(i) < visible {
        let t = CGFloat(visible - Double(i))
        let partial = CGPoint(
          x: start.x + (end.x - start.x) * t,
          y: start.y + (end.y - start.y) * t
        )
        path.addLine(to: partial)
        last = partial
        break
      } else {
        break
      }
    }
    path.lineCapStyle = .round
    path.lineJoinStyle = .round
    if glow {
      path.lineWidth = minSide * 0.05 * strokeScale
      accent.withAlphaComponent(0.25).setStroke()
      path.stroke()
    }
    path.lineWidth = minSide * 0.018 * strokeScale
    accent.setStroke()
    path.stroke()
    green.setFill()
    UIBezierPath(ovalIn: circle(first, radius: minSide * 0.014)).fill()
    textColor.setFill()
    UIBezierPath(ovalIn: circle(last, radius: minSide * 0.014)).fill()
  }

  private func circle(_ center: CGPoint, radius: CGFloat) -> CGRect {
    CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)
  }

  private func drawStatsRow(
    context: CGContext, rect: CGRect, minSide: CGFloat, opacity: CGFloat,
    stats: [(String, String)]
  ) {
    if opacity <= 0 { return }
    let gap = rect.width * 0.02
    let cellWidth = (rect.width - gap * 3) / 4
    for (index, stat) in stats.enumerated() {
      let cell = CGRect(
        x: rect.minX + CGFloat(index) * (cellWidth + gap),
        y: rect.minY, width: cellWidth, height: rect.height
      )
      surfaceAlt.withAlphaComponent(opacity).setFill()
      UIBezierPath(roundedRect: cell, cornerRadius: minSide * 0.03).fill()
      drawText(
        stat.0,
        in: CGRect(
          x: cell.minX, y: cell.minY + cell.height * 0.18,
          width: cell.width, height: cell.height * 0.3
        ),
        fontSize: minSide * 0.026,
        weight: .medium,
        color: muted.withAlphaComponent(opacity),
        alignment: .center
      )
      drawText(
        stat.1,
        in: CGRect(
          x: cell.minX, y: cell.minY + cell.height * 0.46,
          width: cell.width, height: cell.height * 0.38
        ),
        fontSize: minSide * 0.04,
        weight: .bold,
        color: textColor.withAlphaComponent(opacity),
        alignment: .center
      )
    }
  }

  private func drawStatsGrid(
    context: CGContext, rect: CGRect, minSide: CGFloat, opacity: CGFloat,
    stats: [(String, String)], large: Bool
  ) {
    if opacity <= 0 { return }
    let labels = [stats[0], stats[1], ("Kecepatan rata-rata", stats[2].1), ("Kecepatan tertinggi", stats[3].1)]
    let gap = rect.width * 0.03
    let cellWidth = (rect.width - gap) / 2
    let cellHeight = (rect.height - gap) / 2
    for (index, stat) in labels.enumerated() {
      let col = index % 2
      let row = index / 2
      let cell = CGRect(
        x: rect.minX + CGFloat(col) * (cellWidth + gap),
        y: rect.minY + CGFloat(row) * (cellHeight + gap),
        width: cellWidth, height: cellHeight
      )
      surfaceAlt.withAlphaComponent(opacity).setFill()
      UIBezierPath(roundedRect: cell, cornerRadius: minSide * 0.035).fill()
      drawText(
        stat.0,
        in: CGRect(
          x: cell.minX + cell.width * 0.08,
          y: cell.minY + cell.height * 0.18,
          width: cell.width * 0.84, height: cell.height * 0.28
        ),
        fontSize: minSide * 0.028,
        weight: .medium,
        color: muted.withAlphaComponent(opacity)
      )
      drawText(
        stat.1,
        in: CGRect(
          x: cell.minX + cell.width * 0.08,
          y: cell.minY + cell.height * (large ? 0.42 : 0.46),
          width: cell.width * 0.84, height: cell.height * 0.34
        ),
        fontSize: minSide * (large ? 0.06 : 0.05),
        weight: .heavy,
        color: textColor.withAlphaComponent(opacity)
      )
    }
  }

  private func drawText(
    _ value: String,
    in rect: CGRect,
    fontSize: CGFloat,
    weight: UIFont.Weight,
    color: UIColor,
    alignment: NSTextAlignment = .left,
    maxLines: Int = 1
  ) {
    let paragraph = NSMutableParagraphStyle()
    paragraph.alignment = alignment
    paragraph.lineBreakMode = maxLines > 1 ? .byTruncatingTail : .byTruncatingTail
    let attributes: [NSAttributedString.Key: Any] = [
      .font: UIFont.systemFont(ofSize: fontSize, weight: weight),
      .foregroundColor: color,
      .paragraphStyle: paragraph,
    ]
    (value as NSString).draw(
      with: rect,
      options: [.usesLineFragmentOrigin, .truncatesLastVisibleLine],
      attributes: attributes,
      context: nil
    )
  }
}

extension UIColor {
  convenience init(hex: UInt32) {
    self.init(
      red: CGFloat((hex >> 16) & 0xFF) / 255.0,
      green: CGFloat((hex >> 8) & 0xFF) / 255.0,
      blue: CGFloat(hex & 0xFF) / 255.0,
      alpha: 1.0
    )
  }
}
