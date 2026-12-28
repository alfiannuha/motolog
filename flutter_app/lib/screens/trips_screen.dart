import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../api.dart';
import '../components.dart';
import '../logic/format.dart';
import '../logic/trip.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  List<Vehicle>? _vehicles;
  List<TripRecord>? _trips;
  bool _ready = true;
  String? _error;
  String? _vehicleId;

  StreamSubscription<Position>? _positionSub;
  Timer? _ticker;
  final _points = <GpsPoint>[];
  int? _startedAtMs;
  bool _recording = false;
  bool _saving = false;
  double? _lastAccuracy;
  String? _geoError;
  String? _saveError;
  TripStats _stats = TripStats(
    distanceM: 0,
    durationS: 0,
    avgSpeedKmh: 0,
    maxSpeedKmh: 0,
  );
  int _gaps = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _positionSub?.cancel();
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final results = await Future.wait([
        api.call('vehicles.list'),
        api.call('trips.list'),
      ]);
      if (!mounted) return;
      final vehicles = ((results[0] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(Vehicle.fromJson)
          .toList();
      final state = results[1] as Map<String, dynamic>;
      final trips = ((state['trips'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(TripRecord.fromJson)
          .toList();
      setState(() {
        _vehicles = vehicles;
        _trips = trips;
        _ready = state['ready'] != false;
        _vehicleId ??= vehicles.isEmpty ? null : vehicles.first.id;
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      setState(() => _error = error.message);
    }
  }

  Vehicle? get _selectedVehicle {
    final vehicles = _vehicles;
    if (vehicles == null || vehicles.isEmpty) return null;
    return vehicles.firstWhere(
      (vehicle) => vehicle.id == _vehicleId,
      orElse: () => vehicles.first,
    );
  }

  void _updateLive() {
    final started = _startedAtMs;
    if (started == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    final track = filterGpsTrack(_points);
    final stats = calculateTripStats(track, started, now);
    if (!mounted) return;
    setState(() {
      _stats = stats;
      _gaps = track.gaps.length;
    });
  }

  void _onPosition(Position position) {
    final accuracy = position.accuracy.isFinite ? position.accuracy : null;
    if (!mounted) return;
    setState(() {
      _lastAccuracy = accuracy;
      _geoError = null;
    });
    final fix = GpsPoint(
      lat: position.latitude,
      lng: position.longitude,
      accuracy: accuracy,
      speed: position.speed.isFinite && position.speed >= 0
          ? position.speed
          : null,
      timestampMs: position.timestamp.millisecondsSinceEpoch,
    );
    final next = shouldKeepFix(_points.isEmpty ? null : _points.last, fix);
    if (next == null) return;
    _points.add(next);
  }

  LocationSettings _locationSettings() {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
        intervalDuration: const Duration(seconds: 5),
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationTitle: 'MotoLog merekam perjalanan',
          notificationText: 'GPS aktif selama perjalanan direkam',
          enableWakeLock: true,
          setOngoing: true,
        ),
      );
    }
    return AppleSettings(
      accuracy: LocationAccuracy.best,
      distanceFilter: 5,
      activityType: ActivityType.other,
      pauseLocationUpdatesAutomatically: false,
      showBackgroundLocationIndicator: true,
      allowBackgroundLocationUpdates: true,
    );
  }

  Future<void> _start() async {
    if (_vehicleId == null || _recording) return;
    setState(() {
      _geoError = null;
      _saveError = null;
    });
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        setState(
          () => _geoError = 'Aktifkan layanan lokasi untuk merekam perjalanan.',
        );
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(
          () => _geoError =
              'Izin lokasi ditolak. Aktifkan izin lokasi untuk merekam perjalanan.',
        );
        return;
      }
      _points.clear();
      _startedAtMs = DateTime.now().millisecondsSinceEpoch;
      _lastAccuracy = null;
      _gaps = 0;
      _stats = TripStats(
        distanceM: 0,
        durationS: 0,
        avgSpeedKmh: 0,
        maxSpeedKmh: 0,
      );
      setState(() => _recording = true);
      _positionSub?.cancel();
      _positionSub =
          Geolocator.getPositionStream(
            locationSettings: _locationSettings(),
          ).listen(
            _onPosition,
            onError: (_) {
              if (mounted) {
                setState(
                  () => _geoError =
                      'GPS belum menangkap lokasi. Coba di area terbuka.',
                );
              }
            },
          );
      _ticker?.cancel();
      _ticker = Timer.periodic(
        const Duration(seconds: 1),
        (_) => _updateLive(),
      );
    } catch (_) {
      if (mounted) {
        setState(() => _geoError = 'Gagal memulai GPS. Coba mulai ulang.');
      }
    }
  }

  Future<void> _finish() async {
    if (!_recording || _saving) return;
    final started = _startedAtMs;
    final vehicleId = _vehicleId;
    if (started == null || vehicleId == null) return;
    _positionSub?.cancel();
    _positionSub = null;
    _ticker?.cancel();
    _ticker = null;
    final ended = DateTime.now().millisecondsSinceEpoch;
    setState(() {
      _saving = true;
      _recording = false;
      _saveError = null;
    });
    _updateLive();
    try {
      final result = await api.call('trips.save', {
        'vehicleId': vehicleId,
        'startedAt': DateTime.fromMillisecondsSinceEpoch(
          started,
          isUtc: true,
        ).toIso8601String(),
        'endedAt': DateTime.fromMillisecondsSinceEpoch(
          ended,
          isUtc: true,
        ).toIso8601String(),
        'points': _points.map((point) => point.toJson()).toList(),
      });
      if (!mounted) return;
      final map = result as Map<String, dynamic>?;
      if (map != null && map['ok'] == false) {
        setState(() {
          _saving = false;
          _saveError = map['error'] as String? ?? 'Gagal menyimpan perjalanan.';
        });
        return;
      }
      _resetRecorder();
      showSnack(context, 'Perjalanan tersimpan');
      await _load();
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _saveError = error.message;
      });
    }
  }

  Future<void> _discard() async {
    final ok = await confirmAction(
      context,
      title: 'Buang rekaman',
      message: 'Buang rekaman perjalanan ini?',
      confirmLabel: 'Buang',
    );
    if (!ok || !mounted) return;
    _positionSub?.cancel();
    _positionSub = null;
    _ticker?.cancel();
    _ticker = null;
    _resetRecorder();
    showSnack(context, 'Rekaman dibuang');
  }

  void _resetRecorder() {
    _points.clear();
    _startedAtMs = null;
    if (!mounted) return;
    setState(() {
      _recording = false;
      _saving = false;
      _lastAccuracy = null;
      _geoError = null;
      _saveError = null;
      _gaps = 0;
      _stats = TripStats(
        distanceM: 0,
        durationS: 0,
        avgSpeedKmh: 0,
        maxSpeedKmh: 0,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Perjalanan',
          style: MotoType.sectionHeading.copyWith(
            color: tokens.textPrimary,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: _error != null
          ? ListView(
              padding: const EdgeInsets.all(MotoSpacing.screen),
              children: [ErrorBox(message: _error!, onRetry: _load)],
            )
          : _vehicles == null || _trips == null
          ? const ListSkeleton(count: 3)
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  MotoSpacing.screen,
                  MotoSpacing.md,
                  MotoSpacing.screen,
                  MotoSpacing.xxxl,
                ),
                children: [
                  _buildRecorder(tokens),
                  const SizedBox(height: MotoSpacing.xxl),
                  const SectionHeader(title: 'Riwayat perjalanan'),
                  const SizedBox(height: MotoSpacing.sm),
                  if (!_ready)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: MotoSpacing.md,
                      ),
                      child: Text(
                        'Fitur perjalanan belum siap. Jalankan migrasi database add_trips.sql di Supabase.',
                        style: MotoType.bodyStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    )
                  else if (_trips!.isEmpty)
                    EmptyState(
                      icon: Icons.navigation_rounded,
                      title: 'Belum ada perjalanan',
                      message:
                          'Tekan Mulai untuk merekam rute perjalanan dan memperbarui perkiraan odometer.',
                    )
                  else
                    for (final trip in _trips!) ...[
                      _TripCard(trip: trip),
                      const SizedBox(height: MotoSpacing.md),
                    ],
                ],
              ),
            ),
    );
  }

  Widget _buildRecorder(MotoLogTokens tokens) {
    final vehicles = _vehicles ?? const <Vehicle>[];
    final selected = _selectedVehicle;
    final accuracyLabel = _lastAccuracy == null
        ? 'Mencari sinyal GPS…'
        : _lastAccuracy! > gpsMaxAccuracyM
        ? 'Sinyal lemah (±${_lastAccuracy!.round()} m) — titik dibuang'
        : 'GPS aktif (±${_lastAccuracy!.round()} m)';
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (_recording)
                  PulseRing(
                    color: tokens.statusOverdue,
                    child: Semantics(
                      label: 'Sedang merekam',
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: tokens.statusOverdue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  )
                else
                  Icon(
                    Icons.navigation_rounded,
                    size: 20,
                    color: tokens.accent,
                  ),
                const SizedBox(width: MotoSpacing.sm),
                Expanded(
                  child: Text(
                    'Rekam perjalanan',
                    style: MotoType.cardTitle.copyWith(
                      color: tokens.textPrimary,
                      fontSize: MotoType.title,
                    ),
                  ),
                ),
                if (_recording)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: MotoSpacing.sm,
                      vertical: MotoSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: tokens.statusOverdue.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(MotoDims.pillRadius),
                    ),
                    child: Text(
                      'Merekam',
                      style: MotoType.captionStyle.copyWith(
                        color: tokens.statusOverdue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                else if (_saving)
                  Text(
                    'Menyimpan…',
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textSecondary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: MotoSpacing.md),
            AnimatedSwitcher(
              duration: context.motionStandard,
              switchInCurve: MotoMotion.standardCurve,
              switchOutCurve: Curves.easeInCubic,
              child: (!_recording && !_saving)
                  ? KeyedSubtree(
                      key: const ValueKey('idle'),
                      child: _buildIdleRecorder(tokens, vehicles, selected),
                    )
                  : KeyedSubtree(
                      key: const ValueKey('active'),
                      child: _buildActiveRecorder(
                        tokens,
                        selected,
                        accuracyLabel,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIdleRecorder(
    MotoLogTokens tokens,
    List<Vehicle> vehicles,
    Vehicle? selected,
  ) {
    return Column(
      key: const ValueKey('idle-body'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (vehicles.isEmpty)
          Text(
            'Tambahkan kendaraan terlebih dahulu di tab Garasi.',
            style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
          )
        else ...[
          DropdownButtonFormField<String>(
            initialValue: _vehicleId,
            decoration: const InputDecoration(labelText: 'Kendaraan'),
            items: [
              for (final vehicle in vehicles)
                DropdownMenuItem(value: vehicle.id, child: Text(vehicle.name)),
            ],
            onChanged: (value) => setState(() => _vehicleId = value),
          ),
          if (selected != null) ...[
            const SizedBox(height: MotoSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Perkiraan odometer',
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(width: MotoSpacing.sm),
                Flexible(
                  child: Text(
                    Format.km(selected.displayOdometer),
                    textAlign: TextAlign.right,
                    style: MotoType.cardTitle.copyWith(
                      color: tokens.textPrimary,
                      fontSize: MotoType.body,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: MotoSpacing.lg),
          PillButton(
            label: 'Mulai',
            icon: Icons.play_arrow_rounded,
            onPressed: _start,
          ),
        ],
        if (_geoError != null) ...[
          const SizedBox(height: MotoSpacing.md),
          ErrorBox(message: _geoError!),
        ],
        if (_saveError != null) ...[
          const SizedBox(height: MotoSpacing.md),
          ErrorBox(message: _saveError!),
        ],
      ],
    );
  }

  Widget _buildActiveRecorder(
    MotoLogTokens tokens,
    Vehicle? selected,
    String accuracyLabel,
  ) {
    return Column(
      key: const ValueKey('active-body'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (selected != null)
          Text(
            selected.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          ),
        const SizedBox(height: MotoSpacing.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              flex: 3,
              child: StatTile(
                label: 'Jarak',
                value: formatTripDistance(_stats.distanceM),
                emphasized: true,
              ),
            ),
            Expanded(
              flex: 2,
              child: StatTile(
                label: 'Durasi',
                value: formatTripDuration(_stats.durationS),
              ),
            ),
          ],
        ),
        const SizedBox(height: MotoSpacing.md),
        Wrap(
          spacing: MotoSpacing.xl,
          runSpacing: MotoSpacing.sm,
          children: [
            _MiniStat(
              label: 'Rata-rata',
              value: formatTripSpeed(_stats.avgSpeedKmh),
            ),
            _MiniStat(
              label: 'Tertinggi',
              value: formatTripSpeed(_stats.maxSpeedKmh),
            ),
            _MiniStat(label: 'Titik GPS', value: '${_points.length}'),
          ],
        ),
        const SizedBox(height: MotoSpacing.md),
        Text(
          accuracyLabel,
          style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
        ),
        if (_gaps > 0)
          Text(
            '$_gaps celah sinyal ditandai',
            style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
          ),
        if (_geoError != null) ...[
          const SizedBox(height: MotoSpacing.sm),
          ErrorBox(message: _geoError!),
        ],
        if (_saveError != null) ...[
          const SizedBox(height: MotoSpacing.sm),
          ErrorBox(message: _saveError!),
        ],
        const SizedBox(height: MotoSpacing.md),
        Text(
          'Rekaman tetap berjalan di latar belakang lewat aplikasi MotoLog. Saat disimpan, 200 m awal dan akhir rute disembunyikan.',
          style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
        ),
        const SizedBox(height: MotoSpacing.lg),
        PillButton(
          label: 'Selesai',
          icon: Icons.stop_rounded,
          loading: _saving,
          onPressed: _finish,
        ),
        const SizedBox(height: MotoSpacing.sm),
        OutlinedButton(
          onPressed: _saving ? null : _discard,
          child: const Text('Buang'),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: MotoType.captionStyle.copyWith(
            fontSize: 12,
            color: tokens.textSecondary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: MotoType.cardTitle.copyWith(
            color: tokens.textPrimary,
            fontSize: MotoType.body,
          ),
        ),
      ],
    );
  }
}

class _TripCard extends StatelessWidget {
  const _TripCard({required this.trip});
  final TripRecord trip;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    trip.vehicleName ?? 'Perjalanan',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: MotoType.cardTitle.copyWith(
                      color: tokens.textPrimary,
                      fontSize: MotoType.title,
                    ),
                  ),
                ),
                const SizedBox(width: MotoSpacing.sm),
                Text(
                  Format.dateTime(trip.startedAt),
                  style: MotoType.captionStyle.copyWith(
                    fontSize: 12,
                    color: tokens.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: MotoSpacing.md),
            Wrap(
              spacing: MotoSpacing.xl,
              runSpacing: MotoSpacing.sm,
              children: [
                _MiniStat(
                  label: 'Jarak',
                  value: formatTripDistance(trip.distanceM),
                ),
                _MiniStat(
                  label: 'Durasi',
                  value: formatTripDuration(trip.durationS),
                ),
                _MiniStat(
                  label: 'Rata-rata',
                  value: formatTripSpeed(trip.avgSpeedKmh),
                ),
                _MiniStat(
                  label: 'Tertinggi',
                  value: formatTripSpeed(trip.maxSpeedKmh),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
