import '../../../logic/trip.dart';

String _xmlEscape(String value) => value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&apos;');

/// Builds a GPX 1.1 track document split into segments on GPS gaps.
String buildRideGpx({
  required String title,
  required List<GpsPoint> points,
  int? startedAtMs,
}) {
  final valid = points
      .where(
        (point) =>
            point.lat.isFinite &&
            point.lng.isFinite &&
            point.lat.abs() <= 90 &&
            point.lng.abs() <= 180,
      )
      .toList();
  final segments = splitRouteSegments(valid);
  final buffer = StringBuffer()
    ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
    ..writeln(
      '<gpx version="1.1" creator="MotoLog" '
      'xmlns="http://www.topografix.com/GPX/1/1">',
    )
    ..writeln('  <metadata>')
    ..writeln('    <name>${_xmlEscape(title)}</name>')
    ..writeln(
      '    <time>${DateTime.fromMillisecondsSinceEpoch(startedAtMs ?? (valid.isEmpty ? 0 : valid.first.timestampMs), isUtc: true).toIso8601String()}</time>',
    )
    ..writeln('  </metadata>')
    ..writeln('  <trk>')
    ..writeln('    <name>${_xmlEscape(title)}</name>');
  for (final segment in segments) {
    buffer.writeln('    <trkseg>');
    for (final point in segment) {
      final time = DateTime.fromMillisecondsSinceEpoch(
        point.timestampMs,
        isUtc: true,
      ).toIso8601String();
      buffer
        ..writeln(
          '      <trkpt lat="${point.lat.toStringAsFixed(6)}" '
          'lon="${point.lng.toStringAsFixed(6)}">',
        )
        ..writeln('        <time>$time</time>')
        ..writeln('      </trkpt>');
    }
    buffer.writeln('    </trkseg>');
  }
  buffer
    ..writeln('  </trk>')
    ..writeln('</gpx>');
  return buffer.toString();
}

/// Applies the same endpoint hiding as the server: saved trips are already
/// trimmed once, hiding endpoints trims one more 200 m layer.
List<GpsPoint> sharedRoutePoints(
  List<GpsPoint> points, {
  required bool hideEndpoints,
}) {
  final saved = privacyTrimRoute(points);
  return hideEndpoints ? privacyTrimRoute(saved) : saved;
}
