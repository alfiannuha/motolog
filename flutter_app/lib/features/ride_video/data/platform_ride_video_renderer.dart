import 'package:flutter/services.dart';

import '../domain/video_renderer.dart';

class PlatformRideVideoRenderer implements RideVideoRenderer {
  PlatformRideVideoRenderer({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('app.motolog/ride_video') {
    _channel.setMethodCallHandler(_handleCall);
  }

  final MethodChannel _channel;
  final Map<String, void Function(double)> _progress = {};

  Future<dynamic> _handleCall(MethodCall call) async {
    if (call.method != 'progress') return null;
    final args = (call.arguments as Map?)?.cast<String, dynamic>() ?? const {};
    final taskId = args['taskId'] as String?;
    final value = args['progress'];
    if (taskId == null || value is! num) return null;
    _progress[taskId]?.call(value.toDouble().clamp(0.0, 1.0));
    return null;
  }

  @override
  Future<int> maxResolutionHeight() async {
    try {
      final result = await _channel.invokeMethod<Map>('capabilities');
      final value = (result?['maxHeight'] as num?)?.toInt() ?? 720;
      return value >= 1080 ? 1080 : 720;
    } on MissingPluginException {
      return 720;
    } on PlatformException {
      return 720;
    }
  }

  @override
  Future<RideVideoResult> render(
    RideVideoRequest request, {
    required void Function(double progress) onProgress,
  }) async {
    _progress[request.taskId] = onProgress;
    try {
      final result = await _channel.invokeMethod<Map>(
        'render',
        request.toMap(),
      );
      final path = result?['path'] as String?;
      if (path == null || path.isEmpty) {
        throw RideVideoException('Render video tidak menghasilkan file.');
      }
      return RideVideoResult.completed(path);
    } on MissingPluginException {
      throw RideVideoException('Render video belum didukung di perangkat ini.');
    } on PlatformException catch (error) {
      switch (error.code) {
        case 'cancelled':
          return const RideVideoResult.cancelled();
        case 'low_memory':
          throw RideVideoException(
            'Perangkat kekurangan memori. Tutup aplikasi lain lalu coba lagi.',
            lowMemory: true,
          );
        default:
          throw RideVideoException(
            error.message?.isNotEmpty == true
                ? error.message!
                : 'Render video gagal. Coba lagi.',
          );
      }
    } finally {
      _progress.remove(request.taskId);
    }
  }

  @override
  Future<void> cancel(String taskId) async {
    try {
      await _channel.invokeMethod<void>('cancel', {'taskId': taskId});
    } on MissingPluginException {
      // Nothing to cancel when native rendering is unavailable.
    } on PlatformException {
      // Task may already have finished.
    }
  }
}
