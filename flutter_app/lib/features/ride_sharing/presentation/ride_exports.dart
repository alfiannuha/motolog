import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../logic/trip.dart';
import '../domain/gpx.dart';

String _safeName(String value) {
  final cleaned = value
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
  return cleaned.isEmpty
      ? 'ride'
      : cleaned.substring(0, cleaned.length.clamp(0, 40));
}

Future<Directory> _exportDir() async {
  final base = await getApplicationDocumentsDirectory();
  final dir = Directory('${base.path}/motolog-exports');
  if (!await dir.exists()) await dir.create(recursive: true);
  return dir;
}

Future<File> writeRideGpx({
  required String title,
  required List<GpsPoint> points,
  int? startedAtMs,
}) async {
  final dir = await _exportDir();
  final file = File('${dir.path}/motolog-${_safeName(title)}.gpx');
  await file.writeAsString(
    buildRideGpx(title: title, points: points, startedAtMs: startedAtMs),
  );
  return file;
}

Future<void> shareRideGpx({
  required String title,
  required List<GpsPoint> points,
  int? startedAtMs,
  String? text,
}) async {
  final file = await writeRideGpx(
    title: title,
    points: points,
    startedAtMs: startedAtMs,
  );
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: 'application/gpx+xml')],
      text: text ?? 'Rute MotoLog: $title',
    ),
  );
}

Future<void> shareSummaryImage({
  required GlobalKey boundaryKey,
  required String title,
}) async {
  final boundary =
      boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
  if (boundary == null) throw StateError('Pratinjau belum siap');
  final image = await boundary.toImage(pixelRatio: 2.5);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  if (bytes == null) throw StateError('Gagal membuat gambar');
  final dir = await _exportDir();
  final file = File('${dir.path}/motolog-${_safeName(title)}.png');
  await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: 'image/png')],
      text: title,
    ),
  );
}
