import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/app_providers.dart';
import '../components.dart';
import '../features/ride_video/domain/ride_video_project.dart';
import '../features/ride_video/domain/video_template.dart';
import '../features/ride_video/presentation/ride_video_preview.dart';
import '../features/trips/domain/trip_media.dart';
import '../logic/format.dart';
import '../logic/trip.dart';
import '../models.dart';
import '../ui.dart';

class RideVideoScreen extends ConsumerStatefulWidget {
  const RideVideoScreen({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<RideVideoScreen> createState() => _RideVideoScreenState();
}

class _RideVideoScreenState extends ConsumerState<RideVideoScreen> {
  TripRecord? _trip;
  bool _loading = true;
  String? _error;
  RideVideoTemplate _template = RideVideoTemplate.cinematic;
  RideVideoFormat _format = RideVideoFormat.portrait;
  RideVideoMusic _music = RideVideoMusic.loFi;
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
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Perjalanan tidak ditemukan.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final trip = _trip;
    return Scaffold(
      appBar: AppBar(title: const Text('Video Perjalanan')),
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
                  'Pratinjau',
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.md),
                Center(
                  child: SizedBox(
                    height: 340,
                    child: RideVideoPreview(
                      data: RideVideoPreviewData(
                        title: (trip.vehicleName ?? '').trim().isEmpty
                            ? 'Perjalanan MotoLog'
                            : trip.vehicleName!.trim(),
                        dateText: Format.date(trip.startedAt),
                        distanceText: formatTripDistance(trip.distanceM),
                        durationText: formatTripDuration(trip.durationS),
                        avgSpeedText: formatTripSpeed(trip.avgSpeedKmh),
                        maxSpeedText: formatTripSpeed(trip.maxSpeedKmh),
                        routePoints: normalizeRoutePoints(trip.routePoints),
                        mediaImagePaths: [
                          for (final item in _media)
                            if (item.type == TripMediaType.image) item.path,
                        ],
                      ),
                      template: _template,
                      format: _format,
                    ),
                  ),
                ),
                const SizedBox(height: MotoSpacing.xl),
                Text(
                  'Template',
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.md),
                for (final template in RideVideoTemplate.values) ...[
                  _TemplateTile(
                    template: template,
                    selected: template == _template,
                    onTap: () => setState(() => _template = template),
                  ),
                  const SizedBox(height: MotoSpacing.sm),
                ],
                const SizedBox(height: MotoSpacing.md),
                Text(
                  'Format',
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Wrap(
                  spacing: MotoSpacing.sm,
                  runSpacing: MotoSpacing.sm,
                  children: [
                    for (final format in RideVideoFormat.values)
                      ChoiceChip(
                        label: Text(format.label),
                        selected: format == _format,
                        onSelected: (_) => setState(() => _format = format),
                      ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.md),
                Text(
                  'Musik',
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Wrap(
                  spacing: MotoSpacing.sm,
                  runSpacing: MotoSpacing.sm,
                  children: [
                    for (final music in RideVideoMusic.values)
                      ChoiceChip(
                        label: Text(music.label),
                        selected: music == _music,
                        onSelected: (_) => setState(() => _music = music),
                      ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.lg),
                Text(
                  _media.isEmpty
                      ? 'Belum ada foto/video perjalanan. Tambahkan dari Detail Perjalanan agar ikut tampil di video.'
                      : '${_media.length} foto/video perjalanan akan ditampilkan sebagai latar video.',
                  style: MotoType.bodyStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Text(
                  'Video dirender di perangkat tanpa mengunggah data GPS. '
                  'Render tetap berjalan saat aplikasi di latar belakang.',
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.lg),
                PillButton(
                  label: 'Ekspor Video',
                  icon: Icons.movie_creation_outlined,
                  onPressed: () => context.push(
                    '/rides/trip/${trip.id}/video/export'
                    '?template=${_template.id}&format=${_format.id}'
                    '&music=${_music.id}',
                  ),
                ),
              ],
            ),
    );
  }
}

class _TemplateTile extends StatelessWidget {
  const _TemplateTile({
    required this.template,
    required this.selected,
    required this.onTap,
  });

  final RideVideoTemplate template;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return MotoCard(
      onTap: onTap,
      padding: const EdgeInsets.all(MotoSpacing.md),
      child: AnimatedContainer(
        duration: context.motionDuration(const Duration(milliseconds: 160)),
        padding: const EdgeInsets.all(MotoSpacing.sm),
        decoration: BoxDecoration(
          color: selected
              ? tokens.accent.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(MotoDims.controlRadius),
          border: Border.all(color: selected ? tokens.accent : tokens.outline),
        ),
        child: Row(
          children: [
            Icon(
              selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: selected ? tokens.accent : tokens.textMuted,
              size: MotoDims.iconRegular,
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template.label,
                    style: MotoType.cardTitle.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    template.description,
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
