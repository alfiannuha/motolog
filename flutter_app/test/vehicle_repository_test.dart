import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:motolog/api.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/core/sync/sync_queue_service.dart';
import 'package:motolog/features/garage/data/vehicle_repository.dart';
import 'package:motolog/models.dart';

Api _offlineApi() => Api(
  client: MockClient((_) async => throw Exception('offline')),
  readToken: () async => null,
);

Api _onlineApi(List<String> calls, List<Map<String, dynamic>> payloads) => Api(
  client: MockClient((request) async {
    final body = jsonDecode(request.body) as Map<String, dynamic>;
    final method = body['method'] as String;
    final params = (body['params'] as Map?)?.cast<String, dynamic>() ?? {};
    calls.add(method);
    payloads.add({'method': method, ...params});
    final dynamic data = switch (method) {
      'vehicles.create' => {
        'id': 'server-v',
        'name': params['name'],
        'license_plate': params['license_plate'],
        'vehicle_type': params['vehicle_type'],
        'transmission_type': params['transmission_type'],
        'manufacture_year': int.tryParse('${params['manufacture_year'] ?? ''}'),
        'current_odometer':
            int.tryParse('${params['current_odometer'] ?? ''}') ?? 0,
        'created_at': '2026-12-28T00:00:00Z',
        'updated_at': '2026-12-28T00:00:00Z',
      },
      'vehicles.updateOdometer' => {
        'id': params['vehicleId'],
        'name': 'Vario',
        'license_plate': 'B 1',
        'vehicle_type': 'motorcycle',
        'transmission_type': 'matic',
        'current_odometer': params['odometer'],
        'estimated_odometer': null,
      },
      'vehicles.correctOdometer' => {
        'id': params['vehicleId'],
        'name': 'Vario',
        'license_plate': 'B 1',
        'vehicle_type': 'motorcycle',
        'transmission_type': 'matic',
        'current_odometer': params['correctedOdometer'],
        'estimated_odometer': null,
      },
      'vehicles.delete' => null,
      'vehicles.list' => [
        {
          'id': 'server-v',
          'name': 'Vario',
          'license_plate': 'B 1',
          'vehicle_type': 'motorcycle',
          'transmission_type': 'matic',
          'manufacture_year': 2023,
          'current_odometer': 1500,
          'estimated_odometer': null,
          'tax_due_date': null,
          'plate_due_date': null,
          'last_service_date': null,
          'last_total_cost': 0,
          'log_count': 0,
          'created_at': '2026-12-28T00:00:00Z',
          'updated_at': '2026-12-28T00:00:00Z',
        },
      ],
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

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test(
    'vehicle create validates input, seeds standard rules and syncs offline',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftVehicleRepository(db, _offlineApi(), offlineSync);

      await expectLater(
        offline.create(
          name: '',
          licensePlate: 'B 1',
          vehicleType: 'motorcycle',
          transmissionType: 'matic',
          manufactureYear: '2023',
          currentOdometer: '0',
        ),
        throwsA(isA<ApiException>()),
      );
      await expectLater(
        offline.create(
          name: 'Vario',
          licensePlate: 'B 1',
          vehicleType: 'motorcycle',
          transmissionType: 'matic',
          manufactureYear: '1800',
          currentOdometer: '0',
        ),
        throwsA(isA<ApiException>()),
      );
      await expectLater(
        offline.create(
          name: 'Vario',
          licensePlate: 'B 1',
          vehicleType: 'motorcycle',
          transmissionType: 'matic',
          manufactureYear: '2023',
          currentOdometer: '-5',
        ),
        throwsA(isA<ApiException>()),
      );

      final created = await offline.create(
        name: 'Vario',
        licensePlate: 'B 1',
        vehicleType: 'motorcycle',
        transmissionType: 'matic',
        manufactureYear: '2023',
        currentOdometer: '1.000',
      );
      expect(created.name, 'Vario');
      expect(created.currentOdometer, 1000);
      expect((await offline.cached()).single.id, created.id);
      expect((await offline.cached()).single.syncStatus, 'pending');
      final rules = await db.select(db.maintenanceRules).get();
      expect(rules, hasLength(7));
      expect(rules.every((r) => r.lastServiceOdometer == 1000), isTrue);
      expect(
        (await db.select(db.syncQueue).get()).single.operation,
        'vehicles.create',
      );

      final updated = await offline.updateOdometer(
        vehicleId: created.id,
        odometer: '1500',
      );
      expect(updated.currentOdometer, 1500);
      expect(await db.select(db.syncQueue).get(), hasLength(2));

      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final onlineSync = SyncQueueService(db, _onlineApi(calls, payloads));
      expect(await onlineSync.process(), isTrue);
      expect(calls, ['vehicles.create', 'vehicles.updateOdometer']);
      expect(payloads[1]['vehicleId'], 'server-v');
      final vehicle = await db.select(db.vehicles).getSingle();
      expect(vehicle.id, 'server-v');
      expect(vehicle.currentOdometer, 1500);
      expect(vehicle.syncStatus, 'synced');
      final movedRules = await db.select(db.maintenanceRules).get();
      expect(movedRules.every((r) => r.vehicleId == 'server-v'), isTrue);
      expect(await db.select(db.syncQueue).get(), isEmpty);

      final online = DriftVehicleRepository(
        db,
        _onlineApi(calls, payloads),
        SyncQueueService(db, _onlineApi(calls, payloads)),
      );
      final refreshed = await online.refresh();
      expect(refreshed.single.id, 'server-v');
    },
  );

  test(
    'updateOdometer rejects lower value and requires spike confirmation',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
              currentOdometer: const Value(1000),
              updatedAt: Value(DateTime.now()),
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final repo = DriftVehicleRepository(db, _offlineApi(), offlineSync);

      await expectLater(
        repo.updateOdometer(vehicleId: 'v1', odometer: '900'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.message,
            'message',
            contains('tidak boleh lebih kecil'),
          ),
        ),
      );
      await expectLater(
        repo.updateOdometer(vehicleId: 'v1', odometer: '5000'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.requiresConfirmation,
            'requiresConfirmation',
            isTrue,
          ),
        ),
      );
      expect(await db.select(db.syncQueue).get(), isEmpty);

      final saved = await repo.updateOdometer(
        vehicleId: 'v1',
        odometer: '5000',
        confirmSpike: true,
      );
      expect(saved.currentOdometer, 5000);
      expect(saved.estimatedOdometer, isNull);
      final queued = await db.select(db.syncQueue).getSingle();
      expect(queued.operation, 'vehicles.updateOdometer');
      expect(jsonDecode(queued.payload!)['confirmSpike'], isTrue);
    },
  );

  test(
    'vehicle delete offline hides it, queues tombstone and syncs delete',
    () async {
      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final online = DriftVehicleRepository(
        db,
        _onlineApi(calls, payloads),
        SyncQueueService(db, _onlineApi(calls, payloads)),
      );
      await online.refresh();
      expect((await online.cached()).single.id, 'server-v');

      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftVehicleRepository(db, _offlineApi(), offlineSync);
      await offline.delete('server-v');
      expect(await offline.cached(), isEmpty);
      expect(
        await db.select(db.vehicles).getSingle().then((v) => v.deletedAt),
        isNotNull,
      );
      expect(
        (await db.select(db.syncQueue).get()).single.operation,
        'vehicles.delete',
      );

      final syncCalls = <String>[];
      final syncPayloads = <Map<String, dynamic>>[];
      final sync = SyncQueueService(db, _onlineApi(syncCalls, syncPayloads));
      expect(await sync.process(), isTrue);
      expect(syncCalls, ['vehicles.delete']);
      expect(await db.select(db.vehicles).get(), isEmpty);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'refresh keeps pending local vehicle instead of overwriting it',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftVehicleRepository(db, _offlineApi(), offlineSync);
      await offline.create(
        name: 'Local',
        licensePlate: 'B 9',
        vehicleType: 'car',
        transmissionType: 'matic',
        manufactureYear: '',
        currentOdometer: '0',
      );
      // Still offline refresh must not drop the pending row.
      await expectLater(offline.refresh(), throwsA(isA<ApiException>()));
      final local = await offline.cached();
      expect(local.single.name, 'Local');

      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final online = DriftVehicleRepository(
        db,
        _onlineApi(calls, payloads),
        SyncQueueService(db, _onlineApi(calls, payloads)),
      );
      final refreshed = await online.refresh();
      expect(calls.first, 'vehicles.create');
      expect(refreshed.single.id, 'server-v');
      expect(refreshed.single.name, 'Vario');
    },
  );

  test(
    'documents update saves locally, queues and syncs offline-first',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftVehicleRepository(db, _offlineApi(), offlineSync);

      await expectLater(
        offline.updateDocuments(
          vehicleId: 'v1',
          documents: const VehicleDocuments(taxDueDate: '2027-1-1'),
        ),
        throwsA(isA<ApiException>()),
      );

      final saved = await offline.updateDocuments(
        vehicleId: 'v1',
        documents: const VehicleDocuments(
          taxDueDate: '2027-01-01',
          plateDueDate: '',
          insuranceDueDate: '2027-02-02',
          simDueDate: '2028-03-03',
        ),
      );
      expect(saved.plateDueDate, isNull);
      final cached = await offline.cachedDocuments('v1');
      expect(cached.taxDueDate, '2027-01-01');
      expect(cached.insuranceDueDate, '2027-02-02');
      expect(cached.emissionDueDate, isNull);
      expect(cached.simDueDate, '2028-03-03');
      final pending = await db.select(db.vehicles).getSingle();
      expect(pending.syncStatus, 'pending');
      final queued = await db.select(db.syncQueue).getSingle();
      expect(queued.operation, 'vehicles.updateDocuments');

      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final api = Api(
        client: MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final method = body['method'] as String;
          final params =
              (body['params'] as Map?)?.cast<String, dynamic>() ?? {};
          calls.add(method);
          payloads.add({'method': method, ...params});
          return http.Response(
            jsonEncode({'ok': true, 'data': null}),
            200,
            headers: {'content-type': 'application/json'},
          );
        }),
        readToken: () async => null,
      );
      final sync = SyncQueueService(db, api);
      expect(await sync.process(), isTrue);
      expect(calls, ['vehicles.updateDocuments']);
      expect(payloads.single['vehicleId'], 'v1');
      expect(payloads.single['taxDueDate'], '2027-01-01');
      expect(payloads.single['plateDueDate'], isNull);
      expect(await db.select(db.syncQueue).get(), isEmpty);
      final synced = await (db.select(
        db.vehicles,
      )..where((t) => t.id.equals('v1'))).getSingle();
      expect(synced.syncStatus, 'synced');
    },
  );

  test(
    'discarding a rejected documents update restores previous values',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
              taxDueDate: const Value('2026-12-31'),
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftVehicleRepository(db, _offlineApi(), offlineSync);
      await offline.updateDocuments(
        vehicleId: 'v1',
        documents: const VehicleDocuments(taxDueDate: '2027-01-01'),
      );

      final api = Api(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({'ok': false, 'error': 'Dokumen ditolak'}),
            400,
            headers: {'content-type': 'application/json'},
          ),
        ),
        readToken: () async => null,
      );
      final sync = SyncQueueService(db, api);
      expect(await sync.process(), isFalse);
      final conflict = await db.select(db.syncQueue).getSingle();
      expect(conflict.status, 'conflict');

      await sync.discard(conflict);
      expect(await db.select(db.syncQueue).get(), isEmpty);
      final restored = await db.select(db.vehicles).getSingle();
      expect(restored.taxDueDate, '2026-12-31');
      expect(restored.syncStatus, 'synced');
    },
  );

  test('refresh caches vehicle documents for reminders', () async {
    final api = Api(
      client: MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final method = body['method'] as String;
        final dynamic data = switch (method) {
          'vehicles.list' => [
            {
              'id': 'v1',
              'name': 'Vario',
              'license_plate': 'B 1',
              'vehicle_type': 'motorcycle',
              'transmission_type': 'matic',
              'manufacture_year': 2023,
              'current_odometer': 1500,
              'created_at': '2026-01-01T00:00:00Z',
              'updated_at': '2026-12-01T00:00:00Z',
            },
          ],
          'vehicles.documents' => {
            'taxDueDate': '2027-01-01',
            'plateDueDate': '2030-01-01',
            'insuranceDueDate': '2027-02-02',
            'emissionDueDate': '2027-03-03',
            'simDueDate': '2027-04-04',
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
    final repo = DriftVehicleRepository(db, api, SyncQueueService(db, api));
    final vehicles = await repo.refresh();
    expect(vehicles.single.id, 'v1');
    final docs = await repo.cachedDocuments('v1');
    expect(docs.taxDueDate, '2027-01-01');
    expect(docs.insuranceDueDate, '2027-02-02');
    expect(docs.emissionDueDate, '2027-03-03');
    expect(docs.simDueDate, '2027-04-04');
  });

  test(
    'correctOdometer validates, saves locally and syncs offline-first',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
              currentOdometer: const Value(1500),
              estimatedOdometer: const Value(1600),
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftVehicleRepository(db, _offlineApi(), offlineSync);

      await expectLater(
        offline.correctOdometer(
          vehicleId: 'v1',
          correctedOdometer: '900',
          reason: '   ',
        ),
        throwsA(isA<ApiException>()),
      );
      await expectLater(
        offline.correctOdometer(
          vehicleId: 'v1',
          correctedOdometer: '-5',
          reason: 'Salah',
        ),
        throwsA(isA<ApiException>()),
      );
      await expectLater(
        offline.correctOdometer(
          vehicleId: 'v1',
          correctedOdometer: 'abc',
          reason: 'Salah',
        ),
        throwsA(isA<ApiException>()),
      );

      final corrected = await offline.correctOdometer(
        vehicleId: 'v1',
        correctedOdometer: '900',
        reason: '  Salah ketik  ',
      );
      expect(corrected.currentOdometer, 900);
      expect(corrected.estimatedOdometer, isNull);
      expect(corrected.syncStatus, 'pending');
      final queued = await db.select(db.syncQueue).getSingle();
      expect(queued.operation, 'vehicles.correctOdometer');
      final payload = jsonDecode(queued.payload!) as Map<String, dynamic>;
      expect(payload['correctedOdometer'], 900);
      expect(payload['reason'], 'Salah ketik');

      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final online = DriftVehicleRepository(
        db,
        _onlineApi(calls, payloads),
        SyncQueueService(db, _onlineApi(calls, payloads)),
      );
      expect(await online.refresh(), isNotEmpty);
      expect(calls, contains('vehicles.correctOdometer'));
      final sent = payloads.firstWhere(
        (p) => p['method'] == 'vehicles.correctOdometer',
      );
      expect(sent['correctedOdometer'], 900);
      expect(sent['reason'], 'Salah ketik');
      expect(await db.select(db.syncQueue).get(), isEmpty);
      final synced = await (db.select(
        db.vehicles,
      )..where((t) => t.id.equals('v1'))).getSingle();
      expect(synced.syncStatus, 'synced');
    },
  );

  test('spec upsert saves locally, validates limits and syncs', () async {
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v1',
            name: 'Vario',
            licensePlate: 'B 1',
          ),
        );
    final offline = DriftVehicleRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );

    expect(await offline.cachedSpec('v1'), isNull);
    await expectLater(
      offline.updateSpec(
        vehicleId: 'v1',
        spec: VehicleSpec(engineOilSpec: 'x' * 101),
      ),
      throwsA(isA<ApiException>()),
    );

    final saved = await offline.updateSpec(
      vehicleId: 'v1',
      spec: const VehicleSpec(
        engineOilSpec: '  10W-30  ',
        sparkPlugCode: 'NGK',
        batteryType: '',
      ),
    );
    expect(saved.engineOilSpec, '10W-30');
    expect(saved.batteryType, isNull);
    final cached = await offline.cachedSpec('v1');
    expect(cached!.engineOilSpec, '10W-30');
    expect(cached.sparkPlugCode, 'NGK');
    final row = await db.select(db.vehicleSpecs).getSingle();
    expect(row.syncStatus, 'pending');
    final queued = await db.select(db.syncQueue).getSingle();
    expect(queued.operation, 'specs.upsert');

    final calls = <String>[];
    final payloads = <Map<String, dynamic>>[];
    final api = Api(
      client: MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final method = body['method'] as String;
        final params = (body['params'] as Map?)?.cast<String, dynamic>() ?? {};
        calls.add(method);
        payloads.add({'method': method, ...params});
        final dynamic data = method == 'specs.upsert'
            ? {'id': 'spec-1', 'vehicle_id': 'v1'}
            : null;
        return http.Response(
          jsonEncode({'ok': true, 'data': data}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
      readToken: () async => null,
    );
    final sync = SyncQueueService(db, api);
    expect(await sync.process(), isTrue);
    expect(calls, ['specs.upsert']);
    expect(payloads.single['vehicleId'], 'v1');
    expect(payloads.single['engineOilSpec'], '10W-30');
    expect(payloads.single['sparkPlugCode'], 'NGK');
    expect(payloads.single['batteryType'], isNull);
    expect(await db.select(db.syncQueue).get(), isEmpty);
    expect((await db.select(db.vehicleSpecs).getSingle()).syncStatus, 'synced');
  });

  test(
    'discarding rejected spec restores previous values or deletes',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
            ),
          );
      final offline = DriftVehicleRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final rejectingApi = Api(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({'ok': false, 'error': 'Spesifikasi ditolak'}),
            400,
            headers: {'content-type': 'application/json'},
          ),
        ),
        readToken: () async => null,
      );
      final sync = SyncQueueService(db, rejectingApi);

      await offline.updateSpec(
        vehicleId: 'v1',
        spec: const VehicleSpec(batteryType: 'GTZ6V'),
      );
      expect(await sync.process(), isFalse);
      final firstConflict = await db.select(db.syncQueue).getSingle();
      expect(firstConflict.status, 'conflict');
      await sync.discard(firstConflict);
      expect(await db.select(db.vehicleSpecs).get(), isEmpty);

      await offline.updateSpec(
        vehicleId: 'v1',
        spec: const VehicleSpec(batteryType: 'GTZ6V'),
      );
      final okSync = SyncQueueService(
        db,
        Api(
          client: MockClient(
            (_) async => http.Response(
              jsonEncode({
                'ok': true,
                'data': {'id': 's'},
              }),
              200,
              headers: {'content-type': 'application/json'},
            ),
          ),
          readToken: () async => null,
        ),
      );
      expect(await okSync.process(), isTrue);

      await offline.updateSpec(
        vehicleId: 'v1',
        spec: const VehicleSpec(batteryType: 'YTZ6V'),
      );
      expect(await sync.process(), isFalse);
      final secondConflict = await db.select(db.syncQueue).getSingle();
      await sync.discard(secondConflict);
      final restored = await db.select(db.vehicleSpecs).getSingle();
      expect(restored.batteryType, 'GTZ6V');
      expect(restored.syncStatus, 'synced');
    },
  );

  test('refreshSpec caches server data and clears missing specs', () async {
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v1',
            name: 'Vario',
            licensePlate: 'B 1',
          ),
        );
    var serverSpec = <String, dynamic>{
      'engine_oil_spec': '10W-30',
      'spark_plug_code': 'NGK',
      'notes': 'Torque 12 Nm',
    };
    final api = Api(
      client: MockClient((_) async {
        return http.Response(
          jsonEncode({'ok': true, 'data': serverSpec}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
      readToken: () async => null,
    );
    final repo = DriftVehicleRepository(db, api, SyncQueueService(db, api));
    final spec = await repo.refreshSpec('v1');
    expect(spec!.engineOilSpec, '10W-30');
    expect(spec.sparkPlugCode, 'NGK');
    expect((await repo.cachedSpec('v1'))!.notes, 'Torque 12 Nm');

    serverSpec = <String, dynamic>{};
    final apiEmpty = Api(
      client: MockClient(
        (_) async => http.Response(
          jsonEncode({'ok': true, 'data': null}),
          200,
          headers: {'content-type': 'application/json'},
        ),
      ),
      readToken: () async => null,
    );
    final repo2 = DriftVehicleRepository(
      db,
      apiEmpty,
      SyncQueueService(db, apiEmpty),
    );
    expect(await repo2.refreshSpec('v1'), isNull);
    expect(await repo2.cachedSpec('v1'), isNull);
  });

  test('workshop create validates and syncs with server id adoption', () async {
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v1',
            name: 'Vario',
            licensePlate: 'B 1',
          ),
        );
    final offline = DriftVehicleRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );

    await expectLater(
      offline.createWorkshop(vehicleId: 'v1', name: '   '),
      throwsA(isA<ApiException>()),
    );
    await expectLater(
      offline.createWorkshop(vehicleId: 'v1', name: 'AHASS', rating: 6),
      throwsA(isA<ApiException>()),
    );

    final created = await offline.createWorkshop(
      vehicleId: 'v1',
      name: '  AHASS  ',
      specialty: 'Resmi',
      phoneNumber: '',
      rating: 4,
    );
    expect(created.name, 'AHASS');
    expect(created.phoneNumber, isNull);
    expect(created.syncStatus, 'pending');
    expect((await offline.cachedWorkshops('v1')).single.id, created.id);

    await offline.updateWorkshop(
      workshopId: created.id,
      vehicleId: 'v1',
      name: 'AHASS Baru',
      rating: 5,
    );

    final calls = <String>[];
    final payloads = <Map<String, dynamic>>[];
    final api = Api(
      client: MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final method = body['method'] as String;
        final params = (body['params'] as Map?)?.cast<String, dynamic>() ?? {};
        calls.add(method);
        payloads.add({'method': method, ...params});
        final dynamic data = switch (method) {
          'workshops.create' => {'id': 'w-server', 'name': params['name']},
          'workshops.list' => [
            {
              'id': 'w-server',
              'vehicle_id': 'v1',
              'name': 'AHASS Baru',
              'rating': 5,
            },
          ],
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
    final online = DriftVehicleRepository(db, api, SyncQueueService(db, api));
    expect(await online.refreshWorkshops('v1'), hasLength(1));
    expect(calls, containsAll(['workshops.create', 'workshops.update']));
    final update = payloads.firstWhere(
      (p) => p['method'] == 'workshops.update',
    );
    expect(update['workshopId'], 'w-server');
    expect(update['name'], 'AHASS Baru');
    expect(update['rating'], 5);
    expect(await db.select(db.syncQueue).get(), isEmpty);
    final saved = await online.cachedWorkshops('v1');
    expect(saved.single.id, 'w-server');
    expect(saved.single.name, 'AHASS Baru');
    expect(saved.single.syncStatus, 'synced');
  });

  test(
    'workshop update/delete rollback on discard and never-synced delete',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
            ),
          );
      final offline = DriftVehicleRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final created = await offline.createWorkshop(
        vehicleId: 'v1',
        name: 'Bengkel Lama',
        rating: 3,
      );
      await offline.deleteWorkshop(workshopId: created.id, vehicleId: 'v1');
      expect(await db.select(db.syncQueue).get(), isEmpty);
      expect(await offline.cachedWorkshops('v1'), isEmpty);

      await db
          .into(db.trustedWorkshops)
          .insert(
            TrustedWorkshopsCompanion.insert(
              id: 'w1',
              vehicleId: 'v1',
              name: 'Bengkel Server',
              rating: const Value(4),
            ),
          );
      await offline.updateWorkshop(
        workshopId: 'w1',
        vehicleId: 'v1',
        name: 'Bengkel Diubah',
        rating: 2,
      );
      final rejectingApi = Api(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({'ok': false, 'error': 'Ditolak'}),
            400,
            headers: {'content-type': 'application/json'},
          ),
        ),
        readToken: () async => null,
      );
      final rejectSync = SyncQueueService(db, rejectingApi);
      expect(await rejectSync.process(), isFalse);
      final conflict = await db.select(db.syncQueue).getSingle();
      expect(conflict.status, 'conflict');
      await rejectSync.discard(conflict);
      final restored = await db.select(db.trustedWorkshops).getSingle();
      expect(restored.name, 'Bengkel Server');
      expect(restored.rating, 4);
      expect(restored.syncStatus, 'synced');

      final offline2 = DriftVehicleRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      await offline2.deleteWorkshop(workshopId: 'w1', vehicleId: 'v1');
      expect(await offline2.cachedWorkshops('v1'), isEmpty);
      final conflictDelete = await db.select(db.syncQueue).getSingle();
      await rejectSync.discard(conflictDelete);
      expect((await offline2.cachedWorkshops('v1')).single.id, 'w1');
    },
  );

  test(
    'refreshWorkshops keeps pending local rows and hides missing server rows',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
            ),
          );
      final offline = DriftVehicleRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final pending = await offline.createWorkshop(
        vehicleId: 'v1',
        name: 'Lokal Pending',
      );
      await db
          .into(db.trustedWorkshops)
          .insert(
            TrustedWorkshopsCompanion.insert(
              id: 'gone',
              vehicleId: 'v1',
              name: 'Akan Hilang',
            ),
          );
      final api = Api(
        client: MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final method = body['method'] as String;
          final dynamic data = switch (method) {
            'workshops.list' => [
              {
                'id': 'w-server',
                'vehicle_id': 'v1',
                'name': 'Dari Server',
                'rating': 5,
                'created_at': '2026-12-28T00:00:00Z',
              },
            ],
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
      // Uses a fresh sync queue so the pending create is not pushed first.
      final sync = SyncQueueService(db, _offlineApi());
      final repo = DriftVehicleRepository(db, api, sync);
      final workshops = await repo.refreshWorkshops('v1');
      expect(
        workshops.map((w) => w.name),
        containsAll(['Lokal Pending', 'Dari Server']),
      );
      expect(workshops.any((w) => w.id == 'gone'), isFalse);
      final pendingRow = await (db.select(
        db.trustedWorkshops,
      )..where((t) => t.id.equals(pending.id))).getSingle();
      expect(pendingRow.syncStatus, 'pending');
    },
  );

  test(
    'complaint create validates and syncs with adoption and resolve',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
            ),
          );
      final offline = DriftVehicleRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );

      await expectLater(
        offline.createComplaint(vehicleId: 'v1', title: '  '),
        throwsA(isA<ApiException>()),
      );
      await expectLater(
        offline.createComplaint(
          vehicleId: 'v1',
          title: 'Getar',
          symptomCategory: 'unknown',
        ),
        throwsA(isA<ApiException>()),
      );
      await expectLater(
        offline.createComplaint(vehicleId: 'v1', title: 'Getar', severity: 'x'),
        throwsA(isA<ApiException>()),
      );

      final created = await offline.createComplaint(
        vehicleId: 'v1',
        title: '  CVT getar  ',
        symptomCategory: 'cvt_transmission',
        severity: 'high',
      );
      expect(created.title, 'CVT getar');
      expect(created.isResolved, isFalse);
      expect(created.syncStatus, 'pending');
      expect((await offline.cachedComplaints('v1')).single.id, created.id);

      await offline.resolveComplaint(
        complaintId: created.id,
        vehicleId: 'v1',
        resolved: true,
      );

      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final api = Api(
        client: MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final method = body['method'] as String;
          final params =
              (body['params'] as Map?)?.cast<String, dynamic>() ?? {};
          calls.add(method);
          payloads.add({'method': method, ...params});
          final dynamic data = switch (method) {
            'complaints.create' => {'id': 'c-server', 'title': params['title']},
            'complaints.list' => [
              {
                'id': 'c-server',
                'vehicle_id': 'v1',
                'title': 'CVT getar',
                'symptom_category': 'cvt_transmission',
                'severity': 'high',
                'is_resolved': true,
                'resolved_at': '2026-12-28T00:00:00Z',
              },
            ],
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
      final online = DriftVehicleRepository(db, api, SyncQueueService(db, api));
      final all = await online.refreshComplaints('v1', includeResolved: true);
      expect(calls, containsAll(['complaints.create', 'complaints.resolve']));
      final resolve = payloads.firstWhere(
        (p) => p['method'] == 'complaints.resolve',
      );
      expect(resolve['complaintId'], 'c-server');
      expect(resolve['resolved'], isTrue);
      expect(await db.select(db.syncQueue).get(), isEmpty);
      expect(all.single.id, 'c-server');
      expect(all.single.isResolved, isTrue);
      expect(await online.cachedComplaints('v1'), isEmpty);
    },
  );

  test('complaint resolve rollback and delete offline behaviour', () async {
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v1',
            name: 'Vario',
            licensePlate: 'B 1',
          ),
        );
    final offline = DriftVehicleRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );
    final created = await offline.createComplaint(
      vehicleId: 'v1',
      title: 'Rem bunyi',
    );
    await offline.deleteComplaint(complaintId: created.id, vehicleId: 'v1');
    expect(await db.select(db.syncQueue).get(), isEmpty);
    expect(
      await offline.cachedComplaints('v1', includeResolved: true),
      isEmpty,
    );

    await db
        .into(db.vehicleComplaints)
        .insert(
          VehicleComplaintsCompanion.insert(
            id: 'c1',
            vehicleId: 'v1',
            title: 'Server',
          ),
        );
    await offline.resolveComplaint(
      complaintId: 'c1',
      vehicleId: 'v1',
      resolved: true,
      resolvedLogId: 'log-1',
    );
    final rejectingApi = Api(
      client: MockClient(
        (_) async => http.Response(
          jsonEncode({'ok': false, 'error': 'Ditolak'}),
          400,
          headers: {'content-type': 'application/json'},
        ),
      ),
      readToken: () async => null,
    );
    final sync = SyncQueueService(db, rejectingApi);
    expect(await sync.process(), isFalse);
    final conflict = await db.select(db.syncQueue).getSingle();
    await sync.discard(conflict);
    final restored = await db.select(db.vehicleComplaints).getSingle();
    expect(restored.isResolved, isFalse);
    expect(restored.resolvedLogId, isNull);
    expect(restored.syncStatus, 'synced');

    final offline2 = DriftVehicleRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );
    await offline2.deleteComplaint(complaintId: 'c1', vehicleId: 'v1');
    expect(await offline2.cachedComplaints('v1'), isEmpty);
    final queued = await db.select(db.syncQueue).getSingle();
    expect(queued.operation, 'complaints.delete');
    await sync.discard(queued);
    expect((await offline2.cachedComplaints('v1')).single.id, 'c1');
  });

  test(
    'refreshComplaints keeps pending local rows and tombstones missing',
    () async {
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
            ),
          );
      final offline = DriftVehicleRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final pending = await offline.createComplaint(
        vehicleId: 'v1',
        title: 'Lokal pending',
      );
      await db
          .into(db.vehicleComplaints)
          .insert(
            VehicleComplaintsCompanion.insert(
              id: 'gone',
              vehicleId: 'v1',
              title: 'Akan hilang',
            ),
          );
      final api = Api(
        client: MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final method = body['method'] as String;
          final dynamic data = method == 'complaints.list'
              ? [
                  {
                    'id': 'c-server',
                    'vehicle_id': 'v1',
                    'title': 'Dari server',
                    'is_resolved': false,
                  },
                ]
              : null;
          return http.Response(
            jsonEncode({'ok': true, 'data': data}),
            200,
            headers: {'content-type': 'application/json'},
          );
        }),
        readToken: () async => null,
      );
      final repo = DriftVehicleRepository(
        db,
        api,
        SyncQueueService(db, _offlineApi()),
      );
      final open = await repo.refreshComplaints('v1');
      expect(
        open.map((c) => c.title),
        containsAll(['Lokal pending', 'Dari server']),
      );
      expect(open.any((c) => c.id == 'gone'), isFalse);
      final row = await (db.select(
        db.vehicleComplaints,
      )..where((t) => t.id.equals(pending.id))).getSingle();
      expect(row.syncStatus, 'pending');
    },
  );
}
