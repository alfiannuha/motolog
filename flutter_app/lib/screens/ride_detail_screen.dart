import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../features/ride_sharing/domain/gpx.dart';
import '../features/ride_sharing/presentation/ride_exports.dart';
import '../features/ride_sharing/presentation/ride_sharing_widgets.dart';
import '../features/trips/domain/trip_media.dart';
import '../logic/format.dart';
import '../models.dart';
import '../ui.dart';

class RideDetailScreen extends ConsumerStatefulWidget {
  const RideDetailScreen({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<RideDetailScreen> createState() => _RideDetailScreenState();
}

class _RideDetailScreenState extends ConsumerState<RideDetailScreen> {
  TripRecord? _trip;
  bool _loading = true;
  String? _error;
  bool _exporting = false;
  bool _mediaBusy = false;
  List<TripMedia> _media = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final repo = ref.read(tripRepositoryProvider);
      var trips = (await repo.cached()).trips;
      var trip = trips.where((item) => item.id == widget.tripId).firstOrNull;
      if (trip == null) {
        trips = (await repo.refresh()).trips;
        trip = trips.where((item) => item.id == widget.tripId).firstOrNull;
      }
      final media = trip == null
          ? const <TripMedia>[]
          : await ref.read(tripMediaRepositoryProvider).list(trip.id);
      if (!mounted) return;
      setState(() {
        _trip = trip;
        _media = media;
        _loading = false;
        _error = trip == null ? 'Perjalanan tidak ditemukan.' : null;
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = error.message;
      });
    }
  }

  Future<void> _exportGpx() async {
    final trip = _trip;
    if (trip == null) return;
    setState(() => _exporting = true);
    try {
      await shareRideGpx(
        title: trip.vehicleName ?? 'Perjalanan MotoLog',
        points: sharedRoutePoints(trip.routePoints, hideEndpoints: false),
        startedAtMs: DateTime.tryParse(trip.startedAt)?.millisecondsSinceEpoch,
      );
    } catch (_) {
      if (mounted) showSnack(context, 'Gagal mengekspor GPX.');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _showAddMediaSheet() async {
    final choice = await showModalBottomSheet<(TripMediaType, ImageSource)>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Foto dari Galeri'),
              onTap: () => Navigator.of(
                context,
              ).pop((TripMediaType.image, ImageSource.gallery)),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Ambil Foto'),
              onTap: () => Navigator.of(
                context,
              ).pop((TripMediaType.image, ImageSource.camera)),
            ),
            ListTile(
              leading: const Icon(Icons.video_library_outlined),
              title: const Text('Video dari Galeri'),
              onTap: () => Navigator.of(
                context,
              ).pop((TripMediaType.video, ImageSource.gallery)),
            ),
            ListTile(
              leading: const Icon(Icons.videocam_outlined),
              title: const Text('Rekam Video'),
              onTap: () => Navigator.of(
                context,
              ).pop((TripMediaType.video, ImageSource.camera)),
            ),
          ],
        ),
      ),
    );
    if (choice == null || !mounted) return;
    await _addMedia(choice.$1, choice.$2);
  }

  Future<void> _addMedia(TripMediaType type, ImageSource source) async {
    final trip = _trip;
    if (trip == null || _mediaBusy) return;
    setState(() => _mediaBusy = true);
    try {
      final picker = ImagePicker();
      final repo = ref.read(tripMediaRepositoryProvider);
      var added = 0;
      if (type == TripMediaType.image && source == ImageSource.gallery) {
        final files = await picker.pickMultiImage();
        for (final file in files) {
          await repo.addFile(
            tripId: trip.id,
            sourcePath: file.path,
            type: TripMediaType.image,
          );
          added += 1;
        }
      } else if (type == TripMediaType.image) {
        final file = await picker.pickImage(source: source);
        if (file != null) {
          await repo.addFile(
            tripId: trip.id,
            sourcePath: file.path,
            type: TripMediaType.image,
          );
          added += 1;
        }
      } else {
        final file = await picker.pickVideo(source: source);
        if (file != null) {
          await repo.addFile(
            tripId: trip.id,
            sourcePath: file.path,
            type: TripMediaType.video,
          );
          added += 1;
        }
      }
      if (added == 0) return;
      final media = await repo.list(trip.id);
      if (!mounted) return;
      setState(() => _media = media);
    } catch (_) {
      if (mounted) showSnack(context, 'Gagal menambahkan media perjalanan.');
    } finally {
      if (mounted) setState(() => _mediaBusy = false);
    }
  }

  Future<void> _deleteMedia(TripMedia media) async {
    try {
      await ref.read(tripMediaRepositoryProvider).delete(media);
      final list = await ref
          .read(tripMediaRepositoryProvider)
          .list(media.tripId);
      if (!mounted) return;
      setState(() => _media = list);
    } catch (_) {
      if (mounted) showSnack(context, 'Gagal menghapus media.');
    }
  }

  Future<void> _openMedia(TripMedia media) async {
    if (media.type == TripMediaType.video) {
      await showDialog<void>(
        context: context,
        builder: (_) => _TripVideoDialog(path: media.path),
      );
      return;
    }
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(MotoSpacing.md),
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            InteractiveViewer(
              child: Image.file(
                File(media.path),
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Padding(
                  padding: EdgeInsets.all(MotoSpacing.xl),
                  child: Icon(Icons.broken_image_outlined),
                ),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final trip = _trip;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Perjalanan')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : trip == null
          ? ListView(
              padding: const EdgeInsets.all(MotoSpacing.screen),
              children: [
                ErrorBox(message: _error ?? 'Perjalanan tidak ditemukan.'),
              ],
            )
          : ListView(
              padding: const EdgeInsets.all(MotoSpacing.screen),
              children: [
                Text(
                  trip.vehicleName ?? 'Perjalanan',
                  style: MotoType.pageTitle.copyWith(color: tokens.textPrimary),
                ),
                const SizedBox(height: MotoSpacing.xs),
                Text(
                  Format.dateTime(trip.startedAt),
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.lg),
                RideRouteMap(points: trip.routePoints),
                const SizedBox(height: MotoSpacing.lg),
                RideStatsGrid(
                  distanceM: trip.distanceM,
                  durationS: trip.durationS,
                  avgSpeedKmh: trip.avgSpeedKmh,
                  maxSpeedKmh: trip.maxSpeedKmh,
                ),
                const SizedBox(height: MotoSpacing.md),
                Text(
                  'Jumlah berhenti dan kenaikan elevasi belum tersedia.',
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.xl),
                Text(
                  'Foto & Video Perjalanan',
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.sm),
                if (_media.isEmpty)
                  Text(
                    'Belum ada foto atau video. Tambahkan agar bisa tampil di video perjalanan.',
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textSecondary,
                    ),
                  )
                else
                  SizedBox(
                    height: 112,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _media.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: MotoSpacing.sm),
                      itemBuilder: (context, index) => _MediaTile(
                        media: _media[index],
                        onTap: () => _openMedia(_media[index]),
                        onDelete: () => _deleteMedia(_media[index]),
                      ),
                    ),
                  ),
                const SizedBox(height: MotoSpacing.sm),
                PillButton(
                  label: 'Tambah Media',
                  icon: Icons.add_photo_alternate_outlined,
                  outlined: true,
                  loading: _mediaBusy,
                  onPressed: _mediaBusy ? null : _showAddMediaSheet,
                ),
                const SizedBox(height: MotoSpacing.xl),
                PillButton(
                  label: 'Bagikan Rute',
                  icon: Icons.ios_share_rounded,
                  onPressed: () => context.push('/rides/trip/${trip.id}/share'),
                ),
                const SizedBox(height: MotoSpacing.sm),
                PillButton(
                  label: 'Buat Video',
                  icon: Icons.movie_creation_outlined,
                  outlined: true,
                  onPressed: () => context.push('/rides/trip/${trip.id}/video'),
                ),
                const SizedBox(height: MotoSpacing.sm),
                PillButton(
                  label: 'Ekspor GPX',
                  icon: Icons.download_rounded,
                  outlined: true,
                  loading: _exporting,
                  onPressed: _exporting ? null : _exportGpx,
                ),
              ],
            ),
    );
  }
}

class _MediaTile extends StatelessWidget {
  const _MediaTile({
    required this.media,
    required this.onTap,
    required this.onDelete,
  });

  final TripMedia media;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return SizedBox(
      width: 112,
      height: 112,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(MotoDims.controlRadius),
            child: Material(
              color: tokens.surfaceAlt,
              child: InkWell(
                onTap: onTap,
                child: media.type == TripMediaType.video
                    ? Center(
                        child: Icon(
                          Icons.play_circle_fill_rounded,
                          size: 40,
                          color: tokens.accent,
                        ),
                      )
                    : Image.file(
                        File(media.path),
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Icon(
                          Icons.broken_image_outlined,
                          color: tokens.textMuted,
                        ),
                      ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Semantics(
              button: true,
              label: 'Hapus media',
              child: InkWell(
                onTap: onDelete,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(MotoDims.controlRadius),
                    ),
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripVideoDialog extends StatefulWidget {
  const _TripVideoDialog({required this.path});

  final String path;

  @override
  State<_TripVideoDialog> createState() => _TripVideoDialogState();
}

class _TripVideoDialogState extends State<_TripVideoDialog> {
  late final VideoPlayerController _controller = VideoPlayerController.file(
    File(widget.path),
  );
  bool _ready = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      await _controller.initialize();
      await _controller.setLooping(true);
      await _controller.play();
      if (mounted) setState(() => _ready = true);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(MotoSpacing.md),
      backgroundColor: Colors.black,
      child: AspectRatio(
        aspectRatio: _ready ? _controller.value.aspectRatio : 16 / 9,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (_ready)
              VideoPlayer(_controller)
            else if (_failed)
              const Padding(
                padding: EdgeInsets.all(MotoSpacing.lg),
                child: Text('Video tidak bisa diputar.'),
              )
            else
              const CircularProgressIndicator(),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            if (_ready)
              IconButton(
                iconSize: 48,
                icon: Icon(
                  _controller.value.isPlaying
                      ? Icons.pause_circle_filled_rounded
                      : Icons.play_circle_fill_rounded,
                ),
                onPressed: () {
                  setState(() {
                    if (_controller.value.isPlaying) {
                      _controller.pause();
                    } else {
                      _controller.play();
                    }
                  });
                },
              ),
          ],
        ),
      ),
    );
  }
}
