import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../api.dart';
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
        setState(() => _geoError = 'Aktifkan layanan lokasi untuk merekam perjalanan.');
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() => _geoError =
            'Izin lokasi ditolak. Aktifkan izin lokasi untuk merekam perjalanan.');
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
      _positionSub = Geolocator.getPositionStream(
        locationSettings: _locationSettings(),
      ).listen(
        _onPosition,
        onError: (_) {
          if (mounted) {
            setState(() => _geoError =
                'GPS belum menangkap lokasi. Coba di area terbuka.');
          }
        },
      );
      _ticker?.cancel();
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _updateLive());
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
        'startedAt':
            DateTime.fromMillisecondsSinceEpoch(started, isUtc: true).toIso8601String(),
        'endedAt':
            DateTime.fromMillisecondsSinceEpoch(ended, isUtc: true).toIso8601String(),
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
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perjalanan', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: _error != null
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [ErrorBox(message: _error!, onRetry: _load)],
            )
          : _vehicles == null || _trips == null
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                    children: [
                      _buildRecorder(scheme),
                      const SizedBox(height: 20),
                      Text(
                        'Riwayat perjalanan',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      if (!_ready)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'Fitur perjalanan belum siap. Jalankan migrasi database add_trips.sql di Supabase.',
                            style: TextStyle(color: scheme.onSurfaceVariant),
                          ),
                        )
                      else if (_trips!.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'Belum ada perjalanan tercatat.',
                            style: TextStyle(color: scheme.onSurfaceVariant),
                          ),
                        )
                      else
                        for (final trip in _trips!) ...[
                          _TripCard(trip: trip),
                          const SizedBox(height: 10),
                        ],
                    ],
                  ),
                ),
    );
  }

  Widget _buildRecorder(ColorScheme scheme) {
    final vehicles = _vehicles ?? const <Vehicle>[];
    final selected = _selectedVehicle;
    final accuracyLabel = _lastAccuracy == null
        ? 'Mencari sinyal GPS…'
        : _lastAccuracy! > gpsMaxAccuracyM
            ? 'Sinyal lemah (±${_lastAccuracy!.round()} m) — titik dibuang'
            : 'GPS aktif (±${_lastAccuracy!.round()} m)';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(Icons.navigation_outlined, size: 20),
                SizedBox(width: 8),
                Text(
                  'Rekam perjalanan',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (!_recording && !_saving) ...[
              if (vehicles.isEmpty)
                Text(
                  'Tambahkan kendaraan terlebih dahulu.',
                  style: TextStyle(color: scheme.onSurfaceVariant),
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
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Perkiraan odometer',
                        style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
                      ),
                      Text(
                        Format.km(selected.displayOdometer),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _start,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Mulai'),
                ),
              ],
              if (_geoError != null) ...[
                const SizedBox(height: 10),
                ErrorBox(message: _geoError!),
              ],
              if (_saveError != null) ...[
                const SizedBox(height: 10),
                ErrorBox(message: _saveError!),
              ],
            ] else ...[
              if (selected != null)
                Text(
                  selected.name,
                  style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
                ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jarak',
                        style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
                      ),
                      Text(
                        formatTripDistance(_stats.distanceM),
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Durasi',
                        style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
                      ),
                      Text(
                        formatTripDuration(_stats.durationS),
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _MiniStat(label: 'Rata-rata', value: formatTripSpeed(_stats.avgSpeedKmh)),
                  _MiniStat(label: 'Tertinggi', value: formatTripSpeed(_stats.maxSpeedKmh)),
                  _MiniStat(label: 'Titik GPS', value: '${_points.length}'),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                accuracyLabel,
                style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
              ),
              if (_gaps > 0)
                Text(
                  '$_gaps celah sinyal ditandai',
                  style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                ),
              if (_geoError != null) ...[
                const SizedBox(height: 8),
                ErrorBox(message: _geoError!),
              ],
              if (_saveError != null) ...[
                const SizedBox(height: 8),
                ErrorBox(message: _saveError!),
              ],
              const SizedBox(height: 10),
              Text(
                'Rekaman tetap berjalan di latar belakang lewat aplikasi MotoLog. Saat disimpan, 200 m awal dan akhir rute disembunyikan.',
                style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              if (_saving)
                const FilledButton(
                  onPressed: null,
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else ...[
                FilledButton.icon(
                  onPressed: _finish,
                  icon: const Icon(Icons.stop),
                  label: const Text('Selesai'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: _discard,
                  child: const Text('Buang'),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _TripCard extends StatelessWidget {
  const _TripCard({required this.trip});
  final TripRecord trip;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    trip.vehicleName ?? 'Perjalanan',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  Format.dateTime(trip.startedAt),
                  style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _MiniStat(label: 'Jarak', value: formatTripDistance(trip.distanceM)),
                _MiniStat(label: 'Durasi', value: formatTripDuration(trip.durationS)),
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
