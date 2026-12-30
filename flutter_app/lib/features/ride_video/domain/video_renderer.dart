class RideVideoException implements Exception {
  RideVideoException(
    this.message, {
    this.cancelled = false,
    this.lowMemory = false,
  });

  final String message;
  final bool cancelled;
  final bool lowMemory;

  @override
  String toString() => message;
}

class NormalizedRoutePoint {
  const NormalizedRoutePoint(this.x, this.y);

  final double x;
  final double y;

  Map<String, dynamic> toJson() => {'x': x, 'y': y};
}

class RideVideoAttachment {
  const RideVideoAttachment({required this.kind, required this.path});

  /// `image` or `video`.
  final String kind;
  final String path;

  Map<String, dynamic> toJson() => {'kind': kind, 'path': path};
}

class RideVideoRequest {
  const RideVideoRequest({
    required this.taskId,
    required this.outputPath,
    required this.width,
    required this.height,
    required this.fps,
    required this.durationSeconds,
    required this.templateId,
    required this.title,
    required this.dateText,
    required this.distanceText,
    required this.durationText,
    required this.avgSpeedText,
    required this.maxSpeedText,
    required this.routePoints,
    this.audioPath,
    this.media = const [],
  });

  final String taskId;
  final String outputPath;
  final int width;
  final int height;
  final int fps;
  final double durationSeconds;
  final String templateId;
  final String title;
  final String dateText;
  final String distanceText;
  final String durationText;
  final String avgSpeedText;
  final String maxSpeedText;
  final List<NormalizedRoutePoint> routePoints;
  final String? audioPath;
  final List<RideVideoAttachment> media;

  RideVideoRequest copyWith({String? outputPath}) => RideVideoRequest(
    taskId: taskId,
    outputPath: outputPath ?? this.outputPath,
    width: width,
    height: height,
    fps: fps,
    durationSeconds: durationSeconds,
    templateId: templateId,
    title: title,
    dateText: dateText,
    distanceText: distanceText,
    durationText: durationText,
    avgSpeedText: avgSpeedText,
    maxSpeedText: maxSpeedText,
    routePoints: routePoints,
    audioPath: audioPath,
    media: media,
  );

  Map<String, dynamic> toMap() => {
    'taskId': taskId,
    'outputPath': outputPath,
    'width': width,
    'height': height,
    'fps': fps,
    'durationSeconds': durationSeconds,
    'template': templateId,
    'title': title,
    'dateText': dateText,
    'distanceText': distanceText,
    'durationText': durationText,
    'avgSpeedText': avgSpeedText,
    'maxSpeedText': maxSpeedText,
    'routePoints': routePoints.map((point) => point.toJson()).toList(),
    'audioPath': audioPath ?? '',
    'media': media.map((item) => item.toJson()).toList(),
  };
}

enum RideVideoResultStatus { completed, cancelled }

class RideVideoResult {
  const RideVideoResult._(this.status, this.path);
  const RideVideoResult.completed(String path)
    : this._(RideVideoResultStatus.completed, path);
  const RideVideoResult.cancelled()
    : this._(RideVideoResultStatus.cancelled, null);

  final RideVideoResultStatus status;
  final String? path;
}

abstract class RideVideoRenderer {
  /// Highest supported output height (e.g. 1080 or 720).
  Future<int> maxResolutionHeight();

  Future<RideVideoResult> render(
    RideVideoRequest request, {
    required void Function(double progress) onProgress,
  });

  Future<void> cancel(String taskId);
}
