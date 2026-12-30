import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

import '../app/app_providers.dart';
import '../components.dart';
import '../features/ride_video/data/ride_video_service.dart';
import '../features/ride_video/domain/video_renderer.dart';
import '../features/ride_video/domain/video_template.dart';
import '../features/trips/domain/trip_media.dart';
import '../models.dart';
import '../ui.dart';

enum _ExportPhase { loading, rendering, completed, cancelled, failed }

class RideVideoExportScreen extends ConsumerStatefulWidget {
  const RideVideoExportScreen({
    super.key,
    required this.tripId,
    required this.template,
    required this.format,
    this.music = RideVideoMusic.none,
  });

  final String tripId;
  final RideVideoTemplate template;
  final RideVideoFormat format;
  final RideVideoMusic music;

  @override
  ConsumerState<RideVideoExportScreen> createState() =>
      _RideVideoExportScreenState();
}

class _RideVideoExportScreenState extends ConsumerState<RideVideoExportScreen> {
  _ExportPhase _phase = _ExportPhase.loading;
  TripRecord? _trip;
  String? _taskId;
  double _progress = 0;
  String? _error;
  RideVideoExport? _export;
  List<TripMedia> _media = const [];
  bool _cancelling = false;

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  @override
  void dispose() {
    final taskId = _taskId;
    if (taskId != null &&
        (_phase == _ExportPhase.rendering || _phase == _ExportPhase.loading)) {
      unawaited(ref.read(rideVideoServiceProvider).cancel(taskId));
    }
    super.dispose();
  }

  Future<void> _prepare() async {
    try {
      final repo = ref.read(tripRepositoryProvider);
      var trips = (await repo.cached()).trips;
      var trip = trips.where((item) => item.id == widget.tripId).firstOrNull;
      if (trip == null) {
        trips = (await repo.refresh()).trips;
        trip = trips.where((item) => item.id == widget.tripId).firstOrNull;
      }
      if (!mounted) return;
      if (trip == null) {
        setState(() {
          _phase = _ExportPhase.failed;
          _error = 'Perjalanan tidak ditemukan.';
        });
        return;
      }
      final media = await ref.read(tripMediaRepositoryProvider).list(trip.id);
      if (!mounted) return;
      setState(() {
        _trip = trip;
        _media = media;
      });
      await _start();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _phase = _ExportPhase.failed;
        _error = 'Perjalanan tidak bisa dimuat.';
      });
    }
  }

  Future<void> _start() async {
    final trip = _trip;
    if (trip == null) return;
    final taskId = const Uuid().v4();
    setState(() {
      _phase = _ExportPhase.rendering;
      _taskId = taskId;
      _progress = 0;
      _error = null;
      _export = null;
      _cancelling = false;
    });
    try {
      final result = await ref
          .read(rideVideoServiceProvider)
          .export(
            taskId: taskId,
            trip: trip,
            template: widget.template,
            format: widget.format,
            music: widget.music,
            media: [
              for (final item in _media)
                RideVideoAttachment(kind: item.type.name, path: item.path),
            ],
            onProgress: (value) {
              if (!mounted || _taskId != taskId) return;
              if (_phase != _ExportPhase.rendering) return;
              setState(() => _progress = value);
            },
          );
      if (!mounted || _taskId != taskId) return;
      if (result.cancelled) {
        setState(() {
          _phase = _ExportPhase.cancelled;
          _cancelling = false;
        });
      } else {
        setState(() {
          _phase = _ExportPhase.completed;
          _export = result;
          _progress = 1;
        });
      }
    } on RideVideoException catch (error) {
      if (!mounted || _taskId != taskId) return;
      if (error.cancelled) {
        setState(() => _phase = _ExportPhase.cancelled);
      } else {
        setState(() {
          _phase = _ExportPhase.failed;
          _error = error.message;
        });
      }
    } catch (_) {
      if (!mounted || _taskId != taskId) return;
      setState(() {
        _phase = _ExportPhase.failed;
        _error = 'Render video gagal. Coba lagi.';
      });
    }
  }

  Future<void> _cancel() async {
    final taskId = _taskId;
    if (taskId == null || _cancelling) return;
    setState(() => _cancelling = true);
    await ref.read(rideVideoServiceProvider).cancel(taskId);
  }

  Future<void> _share() async {
    final export = _export;
    if (export?.path == null) return;
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(export!.path!, mimeType: 'video/mp4')],
        text: 'Video perjalanan MotoLog',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(title: const Text('Ekspor Video')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(MotoSpacing.screen),
          child: switch (_phase) {
            _ExportPhase.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            _ExportPhase.rendering => _buildRendering(tokens),
            _ExportPhase.completed => _buildCompleted(tokens),
            _ExportPhase.cancelled => _buildCancelled(tokens),
            _ExportPhase.failed => _buildFailed(tokens),
          },
        ),
      ),
    );
  }

  Widget _buildRendering(MotoLogTokens tokens) {
    final percent = (_progress * 100).clamp(0, 100).round();
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$percent%',
          style: MotoType.odometerStyle.copyWith(color: tokens.textPrimary),
        ),
        const SizedBox(height: MotoSpacing.md),
        LinearProgressIndicator(
          value: _progress <= 0 ? null : _progress,
          minHeight: 6,
        ),
        const SizedBox(height: MotoSpacing.lg),
        Text(
          'Merender video di perangkat…',
          style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: MotoSpacing.sm),
        Text(
          '${widget.template.label} · ${widget.format.label}'
          '${widget.music == RideVideoMusic.none ? '' : ' · ${widget.music.label}'}',
          style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
        ),
        const SizedBox(height: MotoSpacing.xl),
        PillButton(
          label: _cancelling ? 'Membatalkan…' : 'Batalkan',
          outlined: true,
          onPressed: _cancelling ? null : _cancel,
        ),
      ],
    );
  }

  Widget _buildCompleted(MotoLogTokens tokens) {
    final export = _export;
    final sizeMb = ((export?.sizeBytes ?? 0) / (1024 * 1024)).toStringAsFixed(
      2,
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.check_circle_rounded, size: 72, color: tokens.statusHealthy),
        const SizedBox(height: MotoSpacing.lg),
        Text(
          'Video siap',
          style: MotoType.pageTitle.copyWith(color: tokens.textPrimary),
        ),
        const SizedBox(height: MotoSpacing.sm),
        Text(
          'Tersimpan di folder MotoLog (${sizeMb.replaceAll('.', ',')} MB)',
          style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: MotoSpacing.sm),
        Text(
          export?.path ?? '',
          style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: MotoSpacing.xl),
        PillButton(
          label: 'Bagikan Video',
          icon: Icons.ios_share_rounded,
          onPressed: _share,
        ),
        const SizedBox(height: MotoSpacing.sm),
        PillButton(label: 'Ekspor Ulang', outlined: true, onPressed: _start),
        const SizedBox(height: MotoSpacing.sm),
        PillButton(
          label: 'Selesai',
          outlined: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  Widget _buildCancelled(MotoLogTokens tokens) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.cancel_outlined, size: 64, color: tokens.textSecondary),
        const SizedBox(height: MotoSpacing.lg),
        Text(
          'Render dibatalkan',
          style: MotoType.pageTitle.copyWith(color: tokens.textPrimary),
        ),
        const SizedBox(height: MotoSpacing.sm),
        Text(
          'File sementara sudah dihapus.',
          style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: MotoSpacing.xl),
        PillButton(label: 'Coba Lagi', onPressed: _start),
        const SizedBox(height: MotoSpacing.sm),
        PillButton(
          label: 'Kembali',
          outlined: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  Widget _buildFailed(MotoLogTokens tokens) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.error_outline_rounded,
          size: 64,
          color: tokens.statusOverdue,
        ),
        const SizedBox(height: MotoSpacing.lg),
        Text(
          'Render gagal',
          style: MotoType.pageTitle.copyWith(color: tokens.textPrimary),
        ),
        const SizedBox(height: MotoSpacing.sm),
        ErrorBox(message: _error ?? 'Render video gagal. Coba lagi.'),
        const SizedBox(height: MotoSpacing.xl),
        PillButton(label: 'Coba Lagi', onPressed: _start),
        const SizedBox(height: MotoSpacing.sm),
        PillButton(
          label: 'Kembali',
          outlined: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
