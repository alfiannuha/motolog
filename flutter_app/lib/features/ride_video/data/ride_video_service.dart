import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import '../../../models.dart';
import '../domain/ride_video_project.dart';
import '../domain/video_renderer.dart';
import '../domain/video_template.dart';

class RideVideoExport {
  const RideVideoExport.completed({required this.path, required this.sizeBytes})
    : cancelled = false;
  const RideVideoExport.cancelled()
    : cancelled = true,
      path = null,
      sizeBytes = 0;

  final bool cancelled;
  final String? path;
  final int sizeBytes;
}

class RideVideoService {
  RideVideoService(
    this._renderer, {
    Future<Directory> Function()? tempDirProvider,
    Future<Directory> Function()? outputDirProvider,
  }) : _tempDirProvider =
           tempDirProvider ??
           (() async =>
               Directory('${(await getTemporaryDirectory()).path}/ride_video')),
       _outputDirProvider =
           outputDirProvider ??
           (() async => Directory(
             '${(await getApplicationDocumentsDirectory()).path}/motolog-exports',
           ));

  final RideVideoRenderer _renderer;
  final Future<Directory> Function() _tempDirProvider;
  final Future<Directory> Function() _outputDirProvider;

  Future<int> maxResolutionHeight() => _renderer.maxResolutionHeight();

  Future<void> cancel(String taskId) => _renderer.cancel(taskId);

  Future<RideVideoExport> export({
    required String taskId,
    required TripRecord trip,
    required RideVideoTemplate template,
    required RideVideoFormat format,
    required void Function(double progress) onProgress,
    RideVideoMusic music = RideVideoMusic.none,
    List<RideVideoAttachment> media = const [],
  }) async {
    final tempDir = await _tempDirProvider();
    if (!await tempDir.exists()) await tempDir.create(recursive: true);
    final outputDir = await _outputDirProvider();
    if (!await outputDir.exists()) await outputDir.create(recursive: true);
    final maxHeight = await _renderer.maxResolutionHeight();
    final tempPath = '${tempDir.path}/ride_$taskId.mp4';
    final audioAsset = music.asset;
    String? audioPath;
    if (audioAsset != null) {
      final audioFile = File('${tempDir.path}/music_${music.id}.m4a');
      if (!await audioFile.exists()) {
        final data = await rootBundle.load(audioAsset);
        await audioFile.writeAsBytes(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          flush: true,
        );
      }
      audioPath = audioFile.path;
    }
    final existingMedia = [
      for (final item in media)
        if (File(item.path).existsSync()) item,
    ];
    final request = buildRideVideoRequest(
      taskId: taskId,
      outputPath: tempPath,
      trip: trip,
      template: template,
      format: format,
      maxHeight: maxHeight,
      audioPath: audioPath,
      media: existingMedia,
    );
    RideVideoResult result;
    try {
      result = await _renderer.render(request, onProgress: onProgress);
    } on RideVideoException {
      await _cleanup(tempPath);
      rethrow;
    } catch (_) {
      await _cleanup(tempPath);
      throw RideVideoException('Render video gagal. Coba lagi.');
    }
    if (result.status == RideVideoResultStatus.cancelled) {
      await _cleanup(tempPath);
      return const RideVideoExport.cancelled();
    }
    final renderedPath = result.path ?? tempPath;
    final rendered = File(renderedPath);
    if (!await rendered.exists() || await rendered.length() == 0) {
      await _cleanup(tempPath);
      throw RideVideoException('Render video tidak menghasilkan file.');
    }
    final name = _safeName(trip.vehicleName ?? 'Perjalanan MotoLog');
    final stamp = taskId.replaceAll('-', '').substring(0, 8);
    final outputFile = File('${outputDir.path}/motolog-$name-$stamp.mp4');
    try {
      await rendered.rename(outputFile.path);
    } on FileSystemException {
      await outputFile.writeAsBytes(await rendered.readAsBytes(), flush: true);
      await _cleanup(rendered.path);
    }
    return RideVideoExport.completed(
      path: outputFile.path,
      sizeBytes: await outputFile.length(),
    );
  }

  String _safeName(String value) {
    final cleaned = value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    if (cleaned.isEmpty) return 'ride';
    return cleaned.substring(0, cleaned.length.clamp(0, 40));
  }

  Future<void> _cleanup(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (_) {
      // Temp cleanup is best effort.
    }
  }
}
