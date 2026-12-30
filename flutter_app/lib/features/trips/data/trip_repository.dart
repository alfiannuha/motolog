import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../api.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_queue_service.dart';
import '../../../logic/trip.dart';
import '../../../models.dart';
import '../domain/trip_repository.dart';

DateTime _utcFromMs(int ms) =>
    DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);

class DriftTripRepository implements TripRepository {
  DriftTripRepository(this._db, this._api, this._sync);

  final AppDatabase _db;
  final Api _api;
  final SyncQueueService _sync;
  bool _serverReady = true;

  @override
  Future<String> startRecording({
    required String vehicleId,
    required int startedAtMs,
  }) async {
    final id = const Uuid().v4();
    final started = _utcFromMs(startedAtMs);
    await _db
        .into(_db.rideSessions)
        .insert(
          RideSessionsCompanion.insert(
            id: id,
            vehicleId: vehicleId,
            startedAt: started,
            endedAt: started,
            createdAt: Value(DateTime.now()),
            syncStatus: const Value('recording'),
          ),
        );
    return id;
  }

  @override
  Future<void> addPoint(String sessionId, int sequence, GpsPoint point) {
    return _db
        .into(_db.ridePoints)
        .insert(
          RidePointsCompanion.insert(
            sessionId: sessionId,
            sequence: sequence,
            lat: point.lat,
            lng: point.lng,
            accuracy: Value(point.accuracy),
            speed: Value(point.speed),
            timestampMs: point.timestampMs,
          ),
        );
  }

  @override
  Future<void> discardRecording(String sessionId) async {
    await (_db.delete(
      _db.rideSessions,
    )..where((row) => row.id.equals(sessionId))).go();
  }

  @override
  Future<RecordingSession?> unfinishedRecording() async {
    final row =
        await (_db.select(_db.rideSessions)
              ..where(
                (row) =>
                    row.syncStatus.equals('recording') & row.deletedAt.isNull(),
              )
              ..orderBy([(row) => OrderingTerm.desc(row.startedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;
    final points = await _pointsFor(row.id);
    return RecordingSession(
      id: row.id,
      vehicleId: row.vehicleId,
      startedAtMs: row.startedAt.millisecondsSinceEpoch,
      points: points,
    );
  }

  @override
  Future<TripRecord> finishRecording({
    required String sessionId,
    required String vehicleId,
    required int startedAtMs,
    required int endedAtMs,
    required List<GpsPoint> points,
  }) async {
    final track = filterGpsTrack(points);
    final stats = calculateTripStats(track, startedAtMs, endedAtMs);
    if (track.points.length < 2 || stats.distanceM <= 0) {
      await discardRecording(sessionId);
      throw ApiException(
        'Belum ada titik GPS yang valid. Pastikan izin lokasi aktif dan sinyal GPS baik.',
      );
    }
    final started = _utcFromMs(startedAtMs);
    final ended = _utcFromMs(endedAtMs);
    final pointJson = points.map((point) => point.toJson()).toList();
    await _db.transaction(() async {
      await (_db.update(
        _db.rideSessions,
      )..where((row) => row.id.equals(sessionId))).write(
        RideSessionsCompanion(
          endedAt: Value(ended),
          distanceM: Value(stats.distanceM.toDouble()),
          durationS: Value(stats.durationS),
          avgSpeedKmh: Value(stats.avgSpeedKmh),
          maxSpeedKmh: Value(stats.maxSpeedKmh),
          syncStatus: const Value('pending'),
        ),
      );
      final vehicle = await (_db.select(
        _db.vehicles,
      )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
      if (vehicle != null) {
        final base = vehicle.estimatedOdometer ?? vehicle.currentOdometer;
        final estimated = ((base + stats.distanceM / 1000) * 10).round() / 10;
        await (_db.update(_db.vehicles)
              ..where((row) => row.id.equals(vehicleId)))
            .write(VehiclesCompanion(estimatedOdometer: Value(estimated)));
      }
      await _sync.enqueue(
        entityType: 'trip',
        entityId: sessionId,
        operation: 'trips.save',
        payload: {
          'vehicleId': vehicleId,
          'startedAt': started.toIso8601String(),
          'endedAt': ended.toIso8601String(),
          'points': pointJson,
        },
      );
    });
    var syncStatus = 'pending';
    try {
      if (await _sync.process()) syncStatus = 'synced';
    } catch (_) {
      // Saved locally; stays in queue for retry.
    }
    return TripRecord(
      id: sessionId,
      vehicleId: vehicleId,
      startedAt: started.toIso8601String(),
      endedAt: ended.toIso8601String(),
      distanceM: stats.distanceM,
      durationS: stats.durationS,
      avgSpeedKmh: stats.avgSpeedKmh,
      maxSpeedKmh: stats.maxSpeedKmh,
      routePoints: track.points,
      vehicleName: null,
      vehiclePlate: null,
      syncStatus: syncStatus,
    );
  }

  @override
  Future<TripsResult> cached() async {
    final rows =
        await (_db.select(_db.rideSessions)
              ..where(
                (row) =>
                    row.deletedAt.isNull() &
                    row.syncStatus.equals('recording').not(),
              )
              ..orderBy([(row) => OrderingTerm.desc(row.startedAt)]))
            .get();
    final vehicles = await _db.select(_db.vehicles).get();
    final names = {for (final v in vehicles) v.id: v};
    final trips = <TripRecord>[];
    for (final row in rows) {
      final vehicle = names[row.vehicleId];
      final points = await _pointsFor(row.id);
      trips.add(
        TripRecord(
          id: row.id,
          vehicleId: row.vehicleId,
          startedAt: row.startedAt.toIso8601String(),
          endedAt: row.endedAt.toIso8601String(),
          distanceM: row.distanceM.round(),
          durationS: row.durationS,
          avgSpeedKmh: row.avgSpeedKmh,
          maxSpeedKmh: row.maxSpeedKmh,
          routePoints: points,
          vehicleName: vehicle?.name,
          vehiclePlate: vehicle?.licensePlate,
          syncStatus: row.syncStatus,
        ),
      );
    }
    return TripsResult(trips, ready: _serverReady);
  }

  @override
  Future<TripsResult> refresh() async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached data; queue retries on the next refresh.
    }
    final state = await _api.call('trips.list');
    final map = state as Map<String, dynamic>?;
    final rawTrips = ((map?['trips'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    _serverReady = map?['ready'] != false;
    if (!_serverReady) return cached();
    final pendingIds = await _pendingSaveIds();
    await _db.transaction(() async {
      final seen = <String>{};
      for (final json in rawTrips) {
        final trip = TripRecord.fromJson(json);
        if (trip.id.isEmpty || pendingIds.contains(trip.id)) continue;
        seen.add(trip.id);
        final started =
            DateTime.tryParse(trip.startedAt) ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final ended = DateTime.tryParse(trip.endedAt) ?? started;
        await _db
            .into(_db.rideSessions)
            .insertOnConflictUpdate(
              RideSessionsCompanion(
                id: Value(trip.id),
                vehicleId: Value(trip.vehicleId),
                startedAt: Value(started),
                endedAt: Value(ended),
                distanceM: Value(trip.distanceM.toDouble()),
                durationS: Value(trip.durationS),
                avgSpeedKmh: Value(trip.avgSpeedKmh),
                maxSpeedKmh: Value(trip.maxSpeedKmh),
                syncStatus: const Value('synced'),
                deletedAt: const Value(null),
              ),
            );
        await (_db.delete(
          _db.ridePoints,
        )..where((row) => row.sessionId.equals(trip.id))).go();
        for (var i = 0; i < trip.routePoints.length; i++) {
          final point = trip.routePoints[i];
          await _db
              .into(_db.ridePoints)
              .insert(
                RidePointsCompanion.insert(
                  sessionId: trip.id,
                  sequence: i,
                  lat: point.lat,
                  lng: point.lng,
                  accuracy: Value(point.accuracy),
                  speed: Value(point.speed),
                  timestampMs: point.timestampMs,
                ),
              );
        }
      }
      await (_db.update(_db.rideSessions)..where(
            (row) =>
                row.syncStatus.equals('synced') &
                row.deletedAt.isNull() &
                row.id.isNotIn(seen),
          ))
          .write(RideSessionsCompanion(deletedAt: Value(DateTime.now())));
    });
    return cached();
  }

  Future<Set<String>> _pendingSaveIds() async {
    final rows = await (_db.select(
      _db.syncQueue,
    )..where((row) => row.operation.equals('trips.save'))).get();
    return rows.map((row) => row.entityId).toSet();
  }

  Future<List<GpsPoint>> _pointsFor(String sessionId) async {
    final rows =
        await (_db.select(_db.ridePoints)
              ..where((row) => row.sessionId.equals(sessionId))
              ..orderBy([(row) => OrderingTerm.asc(row.sequence)]))
            .get();
    return rows
        .map(
          (row) => GpsPoint(
            lat: row.lat,
            lng: row.lng,
            accuracy: row.accuracy,
            speed: row.speed,
            timestampMs: row.timestampMs,
          ),
        )
        .toList();
  }
}
