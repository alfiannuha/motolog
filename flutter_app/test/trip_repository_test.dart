import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:motolog/api.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/core/sync/sync_queue_service.dart';
import 'package:motolog/features/trips/data/trip_repository.dart';
import 'package:motolog/logic/trip.dart';

Api _offlineApi() => Api(
  client: MockClient((_) async => throw Exception('offline')),
  readToken: () async => null,
);

Api _onlineApi(List<String> calls) {
  final serverTrip = {
    'id': 'server-trip',
    'vehicle_id': 'v1',
    'started_at': '2026-12-01T01:00:00.000Z',
    'ended_at': '2026-12-01T01:00:05.000Z',
    'distance_m': 55,
    'duration_s': 5,
    'avg_speed_kmh': 40.0,
    'max_speed_kmh': 45.0,
    'route_points': [
      {
        'lat': -6.2,
        'lng': 106.8,
        'accuracy': 5.0,
        'speed': 10.0,
        'timestamp': 1000,
      },
      {
        'lat': -6.2005,
        'lng': 106.8,
        'accuracy': 5.0,
        'speed': 10.0,
        'timestamp': 6000,
      },
    ],
  };
  return Api(
    client: MockClient((request) async {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      final method = body['method'] as String;
      calls.add(method);
      final dynamic data = switch (method) {
        'trips.save' => {'id': 'server-trip'},
        'trips.list' => {
          'trips': [serverTrip],
          'ready': true,
        },
        _ => null,
      };
      return http.Response(
        jsonEncode({'ok': true, 'data': data}),
        200,
        headers: {'content-type': 'application/json'},
      );
    }),
    readToken: () async => null,
  );
}

List<GpsPoint> _track() => [
  GpsPoint(lat: -6.2, lng: 106.8, accuracy: 5, speed: 10, timestampMs: 1000),
  GpsPoint(lat: -6.2005, lng: 106.8, accuracy: 5, speed: 10, timestampMs: 6000),
];

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v1',
            name: 'Vario',
            licensePlate: 'B 1',
            currentOdometer: const Value(1000),
          ),
        );
  });
  tearDown(() => db.close());

  test(
    'recording persists points incrementally and can be recovered',
    () async {
      final repo = DriftTripRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final started = DateTime.utc(2026, 12, 1, 1).millisecondsSinceEpoch;
      final id = await repo.startRecording(
        vehicleId: 'v1',
        startedAtMs: started,
      );
      final points = _track();
      for (var i = 0; i < points.length; i++) {
        await repo.addPoint(id, i, points[i]);
      }
      final unfinished = await repo.unfinishedRecording();
      expect(unfinished, isNotNull);
      expect(unfinished!.id, id);
      expect(unfinished.points, hasLength(2));
      expect((await repo.cached()).trips, isEmpty);

      await repo.discardRecording(id);
      expect(await repo.unfinishedRecording(), isNull);
      expect(await db.select(db.ridePoints).get(), isEmpty);
    },
  );

  test(
    'finish saves offline, bumps estimated odo, queues and syncs trip',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftTripRepository(db, _offlineApi(), offlineSync);
      final started = DateTime.utc(2026, 12, 1, 1).millisecondsSinceEpoch;
      final ended = started + 5000;
      final id = await offline.startRecording(
        vehicleId: 'v1',
        startedAtMs: started,
      );
      final points = _track();
      for (var i = 0; i < points.length; i++) {
        await offline.addPoint(id, i, points[i]);
      }

      final saved = await offline.finishRecording(
        sessionId: id,
        vehicleId: 'v1',
        startedAtMs: started,
        endedAtMs: ended,
        points: points,
      );
      expect(saved.distanceM, greaterThan(0));
      final localTrip = (await offline.cached()).trips.single;
      expect(localTrip.id, id);
      expect(localTrip.vehicleName, 'Vario');
      expect(localTrip.syncStatus, 'pending');
      expect(saved.syncStatus, 'pending');
      final vehicle = await db.select(db.vehicles).getSingle();
      expect(vehicle.estimatedOdometer, greaterThan(1000));
      expect(
        (await db.select(db.syncQueue).get()).single.operation,
        'trips.save',
      );

      final calls = <String>[];
      final onlineSync = SyncQueueService(db, _onlineApi(calls));
      expect(await onlineSync.process(), isTrue);
      expect(calls, ['trips.save']);
      final session = await db.select(db.rideSessions).getSingle();
      expect(session.id, 'server-trip');
      expect(session.syncStatus, 'synced');
      final pointRows = await db.select(db.ridePoints).get();
      expect(pointRows, hasLength(2));
      expect(pointRows.every((p) => p.sessionId == 'server-trip'), isTrue);
      expect(await db.select(db.syncQueue).get(), isEmpty);

      final online = DriftTripRepository(
        db,
        _onlineApi(calls),
        SyncQueueService(db, _onlineApi(calls)),
      );
      final result = await online.refresh();
      expect(result.ready, isTrue);
      expect(result.trips.single.id, 'server-trip');
      expect(result.trips.single.routePoints, hasLength(2));
    },
  );

  test(
    'finish with no usable GPS points rejects and cleans up session',
    () async {
      final repo = DriftTripRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final started = DateTime.utc(2026, 12, 1, 1).millisecondsSinceEpoch;
      final id = await repo.startRecording(
        vehicleId: 'v1',
        startedAtMs: started,
      );
      await expectLater(
        repo.finishRecording(
          sessionId: id,
          vehicleId: 'v1',
          startedAtMs: started,
          endedAtMs: started + 1000,
          points: const [],
        ),
        throwsA(isA<ApiException>()),
      );
      expect(await db.select(db.rideSessions).get(), isEmpty);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );
}
