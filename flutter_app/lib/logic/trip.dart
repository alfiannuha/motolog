import 'dart:math' as math;

const gpsMaxAccuracyM = 30.0;
const gpsMaxSpeedKmh = 250.0;
const gpsGapSeconds = 60.0;
const privacyHiddenMeters = 200.0;

class GpsPoint {
  GpsPoint({
    required this.lat,
    required this.lng,
    this.accuracy,
    this.speed,
    required this.timestampMs,
  });

  final double lat;
  final double lng;
  final double? accuracy;
  final double? speed;
  final int timestampMs;

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
        'accuracy': accuracy,
        'speed': speed,
        'timestamp': timestampMs,
      };

  factory GpsPoint.fromJson(Map<String, dynamic> json) => GpsPoint(
        lat: (json['lat'] as num).toDouble(),
        lng: (json['lng'] as num).toDouble(),
        accuracy: (json['accuracy'] as num?)?.toDouble(),
        speed: (json['speed'] as num?)?.toDouble(),
        timestampMs: (json['timestamp'] as num).toInt(),
      );
}

class GpsGap {
  GpsGap(this.afterIndex, this.seconds);
  final int afterIndex;
  final double seconds;
}

class FilteredTrack {
  FilteredTrack(this.points, this.gaps);
  final List<GpsPoint> points;
  final List<GpsGap> gaps;
}

class TripStats {
  TripStats({
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
  });

  final int distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
}

const _earthRadiusM = 6371008.8;

double _toRadians(double degrees) => degrees * math.pi / 180;
double _round1(double value) => (value * 10).round() / 10;

double haversineMeters(
  double lat1,
  double lng1,
  double lat2,
  double lng2,
) {
  final dLat = _toRadians(lat2 - lat1);
  final dLng = _toRadians(lng2 - lng1);
  final rLat1 = _toRadians(lat1);
  final rLat2 = _toRadians(lat2);
  final h = math.pow(math.sin(dLat / 2), 2) +
      math.cos(rLat1) *
          math.cos(rLat2) *
          math.pow(math.sin(dLng / 2), 2);
  return 2 * _earthRadiusM * math.asin(math.min(1, math.sqrt(h)));
}

GpsPoint? _normalizeFix(GpsPoint fix) {
  if (!fix.lat.isFinite || !fix.lng.isFinite) return null;
  if (fix.lat.abs() > 90 || fix.lng.abs() > 180) return null;
  if (fix.accuracy != null && fix.accuracy! > gpsMaxAccuracyM) return null;
  final speed = fix.speed != null && fix.speed!.isFinite && fix.speed! >= 0
      ? fix.speed
      : null;
  return GpsPoint(
    lat: fix.lat,
    lng: fix.lng,
    accuracy: fix.accuracy,
    speed: speed,
    timestampMs: fix.timestampMs,
  );
}

GpsPoint? shouldKeepFix(GpsPoint? last, GpsPoint fix) {
  final point = _normalizeFix(fix);
  if (point == null) return null;
  if (last == null) return point;
  final seconds = (point.timestampMs - last.timestampMs) / 1000;
  if (seconds <= 0) return null;
  final distance = haversineMeters(last.lat, last.lng, point.lat, point.lng);
  final impliedSpeedKmh = distance / seconds * 3.6;
  if (impliedSpeedKmh > gpsMaxSpeedKmh) return null;
  return point;
}

FilteredTrack filterGpsTrack(List<GpsPoint> raw) {
  final points = <GpsPoint>[];
  final gaps = <GpsGap>[];
  for (final fix in raw) {
    final last = points.isEmpty ? null : points.last;
    final next = shouldKeepFix(last, fix);
    if (next == null) continue;
    if (last != null) {
      final seconds = (next.timestampMs - last.timestampMs) / 1000;
      if (seconds > gpsGapSeconds) {
        gaps.add(GpsGap(points.length - 1, seconds));
      }
    }
    points.add(next);
  }
  return FilteredTrack(points, gaps);
}

TripStats calculateTripStats(
  FilteredTrack track,
  int startedAtMs,
  int endedAtMs,
) {
  final gapAfter = track.gaps.map((gap) => gap.afterIndex).toSet();
  var distanceM = 0.0;
  var maxSpeedKmh = 0.0;
  for (var i = 1; i < track.points.length; i++) {
    if (gapAfter.contains(i - 1)) continue;
    final previous = track.points[i - 1];
    final point = track.points[i];
    final distance =
        haversineMeters(previous.lat, previous.lng, point.lat, point.lng);
    final seconds = (point.timestampMs - previous.timestampMs) / 1000;
    distanceM += distance;
    if (seconds > 0) {
      maxSpeedKmh = math.max(maxSpeedKmh, distance / seconds * 3.6);
    }
  }
  final durationS = math.max(0, ((endedAtMs - startedAtMs) / 1000).round());
  final avgSpeedKmh =
      durationS > 0 ? (distanceM / 1000) / (durationS / 3600) : 0.0;
  return TripStats(
    distanceM: distanceM.round(),
    durationS: durationS,
    avgSpeedKmh: _round1(avgSpeedKmh),
    maxSpeedKmh: _round1(maxSpeedKmh),
  );
}

List<List<GpsPoint>> splitRouteSegments(List<GpsPoint> points) {
  final segments = <List<GpsPoint>>[];
  var current = <GpsPoint>[];
  for (var i = 0; i < points.length; i++) {
    if (i > 0 &&
        (points[i].timestampMs - points[i - 1].timestampMs) / 1000 >
            gpsGapSeconds) {
      if (current.isNotEmpty) segments.add(current);
      current = <GpsPoint>[];
    }
    current.add(points[i]);
  }
  if (current.isNotEmpty) segments.add(current);
  return segments;
}

List<GpsPoint> privacyTrimRoute(List<GpsPoint> points,
    [double hiddenMeters = privacyHiddenMeters]) {
  if (points.length < 2) return [];
  final cumulative = <double>[0];
  for (var i = 1; i < points.length; i++) {
    cumulative.add(cumulative[i - 1] +
        haversineMeters(
            points[i - 1].lat, points[i - 1].lng, points[i].lat, points[i].lng));
  }
  final total = cumulative.last;
  if (total <= hiddenMeters * 2) return [];
  final kept = <GpsPoint>[];
  for (var i = 0; i < points.length; i++) {
    if (cumulative[i] >= hiddenMeters &&
        total - cumulative[i] >= hiddenMeters) {
      kept.add(points[i]);
    }
  }
  return kept;
}

String formatTripDuration(num seconds) {
  final total = math.max(0, seconds.round());
  final hours = total ~/ 3600;
  final minutes = (total % 3600) ~/ 60;
  final rest = total % 60;
  if (hours > 0) return '$hours j $minutes m';
  if (minutes > 0) return '$minutes m $rest d';
  return '$rest d';
}

String formatTripDistance(num meters) {
  final value = math.max(0, meters).toDouble();
  if (value < 1000) return '${value.round()} m';
  final km = value / 1000;
  final text = km >= 100
      ? km.toStringAsFixed(0)
      : km.toStringAsFixed(1).replaceAll('.', ',');
  return '$text km';
}

String formatTripSpeed(num kmh) => '${kmh.round()} km/j';
