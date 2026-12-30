import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../features/ride_sharing/domain/gpx.dart';
import '../features/ride_sharing/domain/ride_sharing_repository.dart';
import '../features/ride_sharing/presentation/ride_exports.dart';
import '../features/ride_sharing/presentation/ride_sharing_widgets.dart';
import '../logic/format.dart';
import '../logic/trip.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';

const _expiryOptions = <String, String>{
  'never': 'Tanpa batas',
  '24h': '24 jam',
  '7d': '7 hari',
  '30d': '30 hari',
};

DateTime? _expiryFor(String option) {
  final now = DateTime.now();
  return switch (option) {
    '24h' => now.add(const Duration(hours: 24)),
    '7d' => now.add(const Duration(days: 7)),
    '30d' => now.add(const Duration(days: 30)),
    _ => null,
  };
}

String _evidenceForExpiry(DateTime? expiresAt) {
  if (expiresAt == null) return 'never';
  final remaining = expiresAt.difference(DateTime.now());
  if (remaining.inHours <= 25) return '24h';
  if (remaining.inDays <= 8) return '7d';
  return '30d';
}

Color _statusColor(BuildContext context, String status) {
  final tokens = context.tokens;
  return switch (status) {
    'public' => tokens.statusHealthy,
    'private' => tokens.textSecondary,
    'expired' => tokens.statusWarning,
    _ => tokens.statusOverdue,
  };
}

String _statusLabel(String status) => switch (status) {
  'public' => 'Aktif publik',
  'private' => 'Privat',
  'expired' => 'Kedaluwarsa',
  _ => 'Dicabut',
};

class ShareRouteScreen extends ConsumerStatefulWidget {
  const ShareRouteScreen({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<ShareRouteScreen> createState() => _ShareRouteScreenState();
}

class _ShareRouteScreenState extends ConsumerState<ShareRouteScreen> {
  final _titleController = TextEditingController();
  final _previewKey = GlobalKey();
  TripRecord? _trip;
  List<RideShare> _shares = const [];
  bool _loading = true;
  bool _creating = false;
  bool _exporting = false;
  String? _error;
  String? _sharesError;
  bool _isPublic = false;
  bool _hideEndpoints = true;
  String _expiry = 'never';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    await _loadTrip();
    await _loadShares();
  }

  Future<void> _loadTrip() async {
    try {
      final repo = ref.read(tripRepositoryProvider);
      var trips = (await repo.cached()).trips;
      var trip = trips.where((item) => item.id == widget.tripId).firstOrNull;
      if (trip == null) {
        trips = (await repo.refresh()).trips;
        trip = trips.where((item) => item.id == widget.tripId).firstOrNull;
      }
      if (!mounted) return;
      setState(() {
        _trip = trip;
        _loading = false;
        _error = trip == null ? 'Perjalanan tidak ditemukan.' : null;
      });
      if (trip != null && _titleController.text.trim().isEmpty) {
        final vehicle = trip.vehicleName ?? 'Perjalanan';
        _titleController.text = '$vehicle · ${Format.date(trip.startedAt)}';
      }
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      setState(() {
        _loading = false;
        _error = error.message;
      });
    }
  }

  Future<void> _loadShares() async {
    final repo = ref.read(rideSharingRepositoryProvider);
    try {
      final cached = await repo.cached(widget.tripId);
      if (mounted && cached.isNotEmpty) {
        setState(() {
          _shares = cached;
          _sharesError = null;
        });
      }
      final fresh = await repo.list(widget.tripId);
      if (!mounted) return;
      setState(() {
        _shares = fresh;
        _sharesError = null;
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      if (_shares.isEmpty) {
        setState(() => _sharesError = error.message);
      }
    }
  }

  List<GpsPoint> get _previewPoints {
    final trip = _trip;
    if (trip == null) return const [];
    return sharedRoutePoints(trip.routePoints, hideEndpoints: _hideEndpoints);
  }

  Future<void> _create() async {
    final trip = _trip;
    if (trip == null) return;
    final title = _titleController.text.trim();
    if (title.length > 150) {
      showSnack(context, 'Judul maksimal 150 karakter.');
      return;
    }
    if (_previewPoints.length < 2) {
      showSnack(
        context,
        'Rute terlalu pendek untuk dibagikan dengan pengaturan privasi ini.',
      );
      return;
    }
    setState(() => _creating = true);
    try {
      final share = await ref
          .read(rideSharingRepositoryProvider)
          .create(
            tripId: trip.id,
            title: title.isEmpty ? 'Perjalanan MotoLog' : title,
            isPublic: _isPublic,
            hideEndpoints: _hideEndpoints,
            expiresAt: _expiryFor(_expiry),
          );
      if (!mounted) return;
      setState(() {
        _shares = [share, ..._shares];
        _creating = false;
      });
      showSnack(
        context,
        share.isPublic
            ? 'Tautan rute dibuat.'
            : 'Tautan disimpan sebagai privat.',
      );
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      setState(() => _creating = false);
      showSnack(context, error.message);
    }
  }

  Future<void> _editShare(RideShare share) async {
    final titleController = TextEditingController(text: share.title);
    var isPublic = share.isPublic;
    var hideEndpoints = share.hideEndpoints;
    var expiry = share.expiresAt == null
        ? 'never'
        : _evidenceForExpiry(share.expiresAt);
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Ubah Tautan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleController,
                  maxLength: 150,
                  decoration: const InputDecoration(labelText: 'Judul rute'),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Tautan publik'),
                  subtitle: const Text('Siapa pun dengan tautan bisa melihat'),
                  value: isPublic,
                  onChanged: (value) => setDialogState(() => isPublic = value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Sembunyikan titik awal & akhir'),
                  value: hideEndpoints,
                  onChanged: (value) =>
                      setDialogState(() => hideEndpoints = value),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Wrap(
                  spacing: MotoSpacing.sm,
                  runSpacing: MotoSpacing.sm,
                  children: [
                    for (final entry in _expiryOptions.entries)
                      ChoiceChip(
                        label: Text(entry.value),
                        selected: expiry == entry.key,
                        onSelected: (_) =>
                            setDialogState(() => expiry = entry.key),
                      ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: busy ? null : () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: busy
                  ? null
                  : () async {
                      setDialogState(() => busy = true);
                      try {
                        final updated = await ref
                            .read(rideSharingRepositoryProvider)
                            .update(
                              shareId: share.id,
                              title: titleController.text.trim().isEmpty
                                  ? 'Perjalanan MotoLog'
                                  : titleController.text.trim(),
                              isPublic: isPublic,
                              hideEndpoints: hideEndpoints,
                              expiresAt: _expiryFor(expiry),
                            );
                        if (!mounted) return;
                        setState(() {
                          _shares = [
                            for (final item in _shares)
                              item.id == updated.id ? updated : item,
                          ];
                        });
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                      } on ApiException catch (error) {
                        if (!dialogContext.mounted) return;
                        setDialogState(() => busy = false);
                        if (error.unauthorized) {
                          Navigator.pop(dialogContext);
                          pushLocked(dialogContext);
                          return;
                        }
                        showSnack(dialogContext, error.message);
                      }
                    },
              child: busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    titleController.dispose();
  }

  Future<void> _revoke(RideShare share) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cabut tautan?'),
        content: const Text(
          'Tautan yang dicabut tidak bisa dibuka lagi oleh siapa pun.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Cabut'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      final revoked = await ref
          .read(rideSharingRepositoryProvider)
          .revoke(share.id);
      if (!mounted) return;
      setState(() {
        _shares = [
          for (final item in _shares) item.id == revoked.id ? revoked : item,
        ];
      });
      showSnack(context, 'Tautan dicabut.');
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      showSnack(context, error.message);
    }
  }

  Future<void> _shareLink(RideShare share) async {
    final url = rideShareUrl(share.token);
    await SharePlus.instance.share(ShareParams(text: '${share.title}\n$url'));
  }

  Future<void> _copyLink(RideShare share) async {
    await Clipboard.setData(ClipboardData(text: rideShareUrl(share.token)));
    if (mounted) showSnack(context, 'Tautan disalin.');
  }

  Future<void> _exportGpx() async {
    final trip = _trip;
    if (trip == null) return;
    if (_previewPoints.length < 2) {
      showSnack(context, 'Rute tidak tersedia untuk diekspor.');
      return;
    }
    setState(() => _exporting = true);
    try {
      await shareRideGpx(
        title: _titleController.text.trim().isEmpty
            ? 'Perjalanan MotoLog'
            : _titleController.text.trim(),
        points: _previewPoints,
        startedAtMs: DateTime.tryParse(trip.startedAt)?.millisecondsSinceEpoch,
      );
    } catch (_) {
      if (mounted) showSnack(context, 'Gagal mengekspor GPX.');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _exportImage() async {
    setState(() => _exporting = true);
    try {
      await shareSummaryImage(
        boundaryKey: _previewKey,
        title: _titleController.text.trim().isEmpty
            ? 'Perjalanan MotoLog'
            : _titleController.text.trim(),
      );
    } catch (_) {
      if (mounted) showSnack(context, 'Gagal mengekspor gambar.');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final trip = _trip;
    return Scaffold(
      appBar: AppBar(title: const Text('Bagikan Rute')),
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
                RepaintBoundary(
                  key: _previewKey,
                  child: RideSummaryCard(
                    title: _titleController.text.trim().isEmpty
                        ? 'Perjalanan MotoLog'
                        : _titleController.text.trim(),
                    startedAt: trip.startedAt,
                    points: _previewPoints,
                    distanceM: trip.distanceM,
                    durationS: trip.durationS,
                    avgSpeedKmh: trip.avgSpeedKmh,
                    maxSpeedKmh: trip.maxSpeedKmh,
                  ),
                ),
                const SizedBox(height: MotoSpacing.lg),
                MotoCard(
                  padding: const EdgeInsets.all(MotoSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pengaturan berbagi',
                        style: MotoType.sectionHeading.copyWith(
                          color: tokens.textPrimary,
                        ),
                      ),
                      const SizedBox(height: MotoSpacing.md),
                      TextField(
                        controller: _titleController,
                        maxLength: 150,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'Judul rute',
                        ),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Tautan publik'),
                        subtitle: const Text(
                          'Nonaktif berarti hanya Anda yang bisa melihat',
                        ),
                        value: _isPublic,
                        onChanged: (value) => setState(() => _isPublic = value),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Sembunyikan titik awal & akhir'),
                        subtitle: const Text(
                          'Titik awal dan akhir dipangkas agar lokasi pribadi aman',
                        ),
                        value: _hideEndpoints,
                        onChanged: (value) =>
                            setState(() => _hideEndpoints = value),
                      ),
                      const SizedBox(height: MotoSpacing.sm),
                      Text(
                        'Masa berlaku tautan',
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                      const SizedBox(height: MotoSpacing.sm),
                      Wrap(
                        spacing: MotoSpacing.sm,
                        runSpacing: MotoSpacing.sm,
                        children: [
                          for (final entry in _expiryOptions.entries)
                            ChoiceChip(
                              label: Text(entry.value),
                              selected: _expiry == entry.key,
                              onSelected: (_) =>
                                  setState(() => _expiry = entry.key),
                            ),
                        ],
                      ),
                      if (_previewPoints.length < 2) ...[
                        const SizedBox(height: MotoSpacing.md),
                        Text(
                          'Rute terlalu pendek untuk pengaturan ini. Matikan penyembunyian titik atau pilih perjalanan lain.',
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.statusWarning,
                          ),
                        ),
                      ],
                      const SizedBox(height: MotoSpacing.lg),
                      PillButton(
                        label: 'Buat Tautan',
                        icon: Icons.link_rounded,
                        loading: _creating,
                        onPressed: _creating ? null : _create,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: MotoSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: PillButton(
                        label: 'Gambar',
                        icon: Icons.image_outlined,
                        outlined: true,
                        loading: _exporting,
                        onPressed: _exporting ? null : _exportImage,
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.sm),
                    Expanded(
                      child: PillButton(
                        label: 'GPX',
                        icon: Icons.download_rounded,
                        outlined: true,
                        loading: _exporting,
                        onPressed: _exporting ? null : _exportGpx,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.xl),
                Text(
                  'Tautan tersimpan',
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.md),
                if (_sharesError != null)
                  ErrorBox(
                    message: _sharesError!,
                    onRetry: () => _loadShares(),
                  ),
                if (_shares.isEmpty && _sharesError == null)
                  Text(
                    'Belum ada tautan untuk perjalanan ini.',
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textSecondary,
                    ),
                  ),
                for (final share in _shares) ...[
                  _ShareCard(
                    share: share,
                    onCopy: () => _copyLink(share),
                    onShare: () => _shareLink(share),
                    onEdit: () => _editShare(share),
                    onRevoke: share.revokedAt == null
                        ? () => _revoke(share)
                        : null,
                  ),
                  const SizedBox(height: MotoSpacing.md),
                ],
              ],
            ),
    );
  }
}

class _ShareCard extends StatelessWidget {
  const _ShareCard({
    required this.share,
    required this.onCopy,
    required this.onShare,
    required this.onEdit,
    required this.onRevoke,
  });

  final RideShare share;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onEdit;
  final VoidCallback? onRevoke;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final status = share.statusAt(DateTime.now());
    final color = _statusColor(context, status);
    final url = rideShareUrl(share.token);
    return MotoCard(
      padding: const EdgeInsets.all(MotoSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  share.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: MotoSpacing.sm,
                  vertical: MotoSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(MotoDims.pillRadius),
                ),
                child: Text(
                  _statusLabel(status),
                  style: TextStyle(
                    color: color,
                    fontSize: MotoType.caption,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: MotoSpacing.sm),
          SelectableText(
            url,
            style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          ),
          const SizedBox(height: MotoSpacing.xs),
          Text(
            share.expiresAt == null
                ? 'Tanpa kedaluwarsa'
                : 'Kedaluwarsa ${Format.dateTime(share.expiresAt!.toIso8601String())}',
            style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
          ),
          const SizedBox(height: MotoSpacing.md),
          Wrap(
            spacing: MotoSpacing.sm,
            runSpacing: MotoSpacing.sm,
            children: [
              OutlinedButton.icon(
                onPressed: onCopy,
                icon: const Icon(Icons.copy_rounded, size: 18),
                label: const Text('Salin'),
              ),
              OutlinedButton.icon(
                onPressed: onShare,
                icon: const Icon(Icons.ios_share_rounded, size: 18),
                label: const Text('Bagikan'),
              ),
              if (onRevoke != null) ...[
                OutlinedButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.tune_rounded, size: 18),
                  label: const Text('Ubah'),
                ),
                OutlinedButton.icon(
                  onPressed: onRevoke,
                  icon: const Icon(Icons.link_off_rounded, size: 18),
                  label: const Text('Cabut'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
