import 'dart:math' as math;

import '../../../logic/format.dart';
import '../../../logic/trip.dart';
import '../../../models.dart';
import 'video_renderer.dart';
import 'video_template.dart';

List<NormalizedRoutePoint> normalizeRoutePoints(List<GpsPoint> points) {
  final valid = points
      .where(
        (point) =>
            point.lat.isFinite &&
            point.lng.isFinite &&
            point.lat.abs() <= 90 &&
            point.lng.abs() <= 180,
      )
      .toList();
  if (valid.isEmpty) return const [];
  if (valid.length == 1) {
    return const [NormalizedRoutePoint(0.5, 0.5)];
  }
  final minLat = valid.map((p) => p.lat).reduce(math.min);
  final maxLat = valid.map((p) => p.lat).reduce(math.max);
  final minLng = valid.map((p) => p.lng).reduce(math.min);
  final maxLng = valid.map((p) => p.lng).reduce(math.max);
  final midLat = (minLat + maxLat) / 2;
  final lngScale = math.cos(midLat * math.pi / 180).abs().clamp(0.1, 1.0);
  final xSpan = math.max((maxLng - minLng) * lngScale, 1e-6);
  final ySpan = math.max(maxLat - minLat, 1e-6);
  final span = math.max(xSpan, ySpan);
  final offsetX = (span - xSpan) / 2;
  final offsetY = (span - ySpan) / 2;
  return [
    for (final point in valid)
      NormalizedRoutePoint(
        ((point.lng - minLng) * lngScale + offsetX) / span,
        ((maxLat - point.lat) + offsetY) / span,
      ),
  ];
}

RideVideoRequest buildRideVideoRequest({
  required String taskId,
  required String outputPath,
  required TripRecord trip,
  required RideVideoTemplate template,
  required RideVideoFormat format,
  required int maxHeight,
  int fps = 30,
  String? audioPath,
  List<RideVideoAttachment> media = const [],
}) {
  final title = (trip.vehicleName ?? '').trim().isEmpty
      ? 'Perjalanan MotoLog'
      : trip.vehicleName!.trim();
  return RideVideoRequest(
    taskId: taskId,
    outputPath: outputPath,
    width: format.scaledWidth(maxHeight),
    height: format.scaledHeight(maxHeight),
    fps: fps,
    durationSeconds: template.durationSeconds.toDouble(),
    templateId: template.id,
    title: title,
    dateText: Format.date(trip.startedAt),
    distanceText: formatTripDistance(trip.distanceM),
    durationText: formatTripDuration(trip.durationS),
    avgSpeedText: formatTripSpeed(trip.avgSpeedKmh),
    maxSpeedText: formatTripSpeed(trip.maxSpeedKmh),
    routePoints: normalizeRoutePoints(trip.routePoints),
    audioPath: audioPath,
    media: media,
  );
}
