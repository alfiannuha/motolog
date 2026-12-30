import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:motolog/api.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/core/sync/sync_queue_service.dart';
import 'package:motolog/features/service/data/fuel_repository.dart';
import 'package:motolog/features/garage/data/vehicle_repository.dart';
import 'package:motolog/features/service/data/maintenance_repository.dart';

Map<String, dynamic> _fuelJson(String id) => {
  'id': id,
  'vehicle_id': 'v1',
  'log_date': '2026-12-01',
  'odometer': 12000,
  'liters': 2.0,
  'price_per_liter': 10000,
  'total_cost': 20000,
  'is_full_tank': true,
  'fuel_type': 'Pertalite',
  'notes': null,
  'created_at': '2026-12-01T00:00:00Z',
};

Map<String, dynamic> _logJson(String id) => {
  'id': id,
  'vehicle_id': 'v1',
  'service_date': '2026-12-01',
  'odometer': 12000,
  'workshop_name': 'Bengkel',
  'total_cost': 50000,
  'notes': null,
  'receipt_image_url': null,
  'created_at': '2026-12-01T00:00:00Z',
  'maintenance_log_items': [
    {
      'id': 'item-1',
      'rule_id': null,
      'item_name': 'Oli',
      'item_type': 'part',
      'cost': 50000,
    },
  ],
};

Api _offlineApi() => Api(
  client: MockClient((_) async => throw Exception('offline')),
  readToken: () async => null,
);

Api _onlineApi(
  List<String> calls, {
  List<Map<String, dynamic>>? fuelList,
  List<Map<String, dynamic>>? logList,
  List<Map<String, dynamic>>? payloads,
}) => Api(
  client: MockClient((request) async {
    final body = jsonDecode(request.body) as Map<String, dynamic>;
    final method = body['method'] as String;
    final params = (body['params'] as Map?)?.cast<String, dynamic>() ?? {};
    calls.add(method);
    payloads?.add({'method': method, ...params});
    final dynamic data = switch (method) {
      'fuel.list' => fuelList ?? [_fuelJson('server-1')],
      'fuel.create' => _fuelJson('server-1'),
      'fuel.update' => _fuelJson(params['logId'] as String? ?? 'server-1'),
      'fuel.delete' => null,
      'maintenance.history' => logList ?? [_logJson('log-1')],
      'maintenance.create' => {'id': 'server-log'},
      'maintenance.update' => {'id': params['logId']},
      'maintenance.delete' => null,
      'rules.create' => {
        'id': 'server-rule',
        'vehicle_id': params['vehicleId'],
        'part_name': params['partName'],
        'interval_km': int.tryParse('${params['intervalKm'] ?? ''}'),
        'interval_months': int.tryParse('${params['intervalMonths'] ?? ''}'),
      },
      'rules.update' => {
        'id': params['ruleId'],
        'vehicle_id': params['vehicleId'],
        'part_name': params['partName'],
      },
      'rules.delete' => null,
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

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v1',
            name: 'Vario',
            licensePlate: 'B 1',
          ),
        );
  });
  tearDown(() => db.close());

  test(
    'fuel create saves offline, queues it, then syncs and adopts server id',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final repo = DriftFuelRepository(db, _offlineApi(), offlineSync);

      final created = await repo.create(
        vehicleId: 'v1',
        logDate: '2026-12-01',
        odometer: '12000',
        pricePerLiter: '10000',
        totalCost: '20000',
        isFullTank: true,
        fuelType: 'Pertalite',
      );
      final cached = await repo.cached('v1');
      expect(cached.single.id, created.id);
      expect(cached.single.syncStatus, 'pending');
      expect(await db.select(db.syncQueue).get(), hasLength(1));

      final calls = <String>[];
      final online = DriftFuelRepository(
        db,
        _onlineApi(calls),
        SyncQueueService(db, _onlineApi(calls)),
      );
      final synced = await online.refresh('v1');
      expect(calls, containsAll(['fuel.create', 'fuel.list']));
      expect(synced, hasLength(1));
      expect(synced.single.id, 'server-1');
      expect(synced.single.syncStatus, 'synced');
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'fuel delete offline is hidden immediately and removed after sync',
    () async {
      final winner = DriftFuelRepository(
        db,
        _onlineApi([], fuelList: [_fuelJson('server-1')]),
        SyncQueueService(db, _onlineApi([], fuelList: [_fuelJson('server-1')])),
      );
      final log = (await winner.refresh('v1')).single;

      final offlineSync = SyncQueueService(db, _offlineApi());
      final repo = DriftFuelRepository(db, _offlineApi(), offlineSync);
      await repo.delete(log);
      expect(await repo.cached('v1'), isEmpty);
      expect(await db.select(db.syncQueue).get(), hasLength(1));
      final row = await db.select(db.fuelLogs).getSingle();
      expect(row.deletedAt, isNotNull);

      final calls = <String>[];
      final online = DriftFuelRepository(
        db,
        _onlineApi(calls, fuelList: []),
        SyncQueueService(db, _onlineApi(calls, fuelList: [])),
      );
      await online.refresh('v1');
      expect(calls, contains('fuel.delete'));
      expect(await db.select(db.fuelLogs).get(), isEmpty);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'maintenance create validates odometer, saves offline and syncs',
    () async {
      await db
          .into(db.maintenanceRules)
          .insert(
            MaintenanceRulesCompanion.insert(
              id: 'rule-1',
              vehicleId: 'v1',
              partName: 'Oli',
              lastServiceOdometer: const Value(1000),
              lastServiceDate: const Value('2026-11-01'),
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final first = await offline.create(
        vehicleId: 'v1',
        serviceDate: '2026-12-01',
        odometer: '15000',
        workshopName: 'Bengkel A',
        notes: 'Servis rutin',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '50000',
            'ruleId': 'rule-1',
          },
          {
            'itemName': 'Jasa',
            'itemType': 'service_fee',
            'cost': '20000',
            'ruleId': '',
          },
        ],
      );
      expect(first.odometer, 15000);
      expect(first.syncStatus, 'pending');
      expect((await offline.cached('v1')).single.items, hasLength(2));
      final vehicle = await db.select(db.vehicles).getSingle();
      expect(vehicle.currentOdometer, 15000);
      expect(vehicle.estimatedOdometer, isNull);
      final queued = await db.select(db.syncQueue).get();
      expect(queued.single.operation, 'maintenance.create');

      await expectLater(
        offline.create(
          vehicleId: 'v1',
          serviceDate: '2026-12-05',
          odometer: '14000',
          workshopName: '',
          notes: '',
          items: [
            {'itemName': 'Oli', 'itemType': 'part', 'cost': '1', 'ruleId': ''},
          ],
        ),
        throwsA(
          isA<ApiException>().having(
            (e) => e.requiresConfirmation,
            'requiresConfirmation',
            false,
          ),
        ),
      );

      await expectLater(
        offline.create(
          vehicleId: 'v1',
          serviceDate: '2026-12-02',
          odometer: '30000',
          workshopName: '',
          notes: '',
          items: [
            {'itemName': 'Oli', 'itemType': 'part', 'cost': '1', 'ruleId': ''},
          ],
        ),
        throwsA(
          isA<ApiException>().having(
            (e) => e.requiresConfirmation,
            'requiresConfirmation',
            true,
          ),
        ),
      );
      expect(await offline.cached('v1'), hasLength(1));

      final calls = <String>[];
      final sync = SyncQueueService(db, _onlineApi(calls));
      expect(await sync.process(), isTrue);
      expect(calls, ['maintenance.create']);
      final syncedRow = await db.select(db.maintenanceLogs).getSingle();
      expect(syncedRow.id, 'server-log');
      expect(syncedRow.syncStatus, 'synced');
      final syncedItems = await db.select(db.maintenanceLogItems).get();
      expect(syncedItems, hasLength(2));
      expect(syncedItems.every((item) => item.logId == 'server-log'), isTrue);
      expect(await db.select(db.syncQueue).get(), isEmpty);
      final rule = await db.select(db.maintenanceRules).getSingle();
      expect(rule.lastServiceOdometer, 15000);
      expect(rule.lastServiceDate, '2026-12-01');
    },
  );

  test(
    'maintenance history is cached offline and delete queues a tombstone',
    () async {
      final calls = <String>[];
      final online = DriftMaintenanceRepository(
        db,
        _onlineApi(calls),
        SyncQueueService(db, _onlineApi(calls)),
      );
      final logs = await online.refresh('v1');
      expect(logs.single.items.single.itemName, 'Oli');

      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      expect((await offline.cached('v1')).single.id, 'log-1');
      await expectLater(offline.refresh('v1'), throwsA(isA<ApiException>()));

      await offline.delete(logs.single);
      expect(await offline.cached('v1'), isEmpty);
      expect(await db.select(db.syncQueue).get(), hasLength(1));

      final syncCalls = <String>[];
      await DriftMaintenanceRepository(
        db,
        _onlineApi(syncCalls, fuelList: [], logList: []),
        SyncQueueService(db, _onlineApi(syncCalls)),
      ).refresh('v1');
      expect(syncCalls, contains('maintenance.delete'));
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );
  test(
    'rules create/update/delete work offline and adopt server ids on sync',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );

      final created = await offline.createRule(
        vehicleId: 'v1',
        partName: ' Oli ',
        intervalKm: '10.000',
        intervalMonths: '',
      );
      expect(created.partName, 'Oli');
      expect(created.rule.intervalKm, 10000);
      expect(created.rule.intervalMonths, isNull);
      expect(created.rule.lastServiceOdometer, 0);
      expect(created.rule.syncStatus, 'pending');
      expect(await db.select(db.syncQueue).get(), hasLength(1));

      final localId = created.rule.ruleId;
      final updated = await offline.updateRule(
        ruleId: localId,
        vehicleId: 'v1',
        partName: 'Oli Mesin',
        intervalKm: '8000',
        intervalMonths: '3',
      );
      expect(updated.partName, 'Oli Mesin');
      expect(updated.rule.intervalMonths, 3);
      expect(await db.select(db.syncQueue).get(), hasLength(2));

      await expectLater(
        offline.createRule(
          vehicleId: 'v1',
          partName: '',
          intervalKm: '',
          intervalMonths: '',
        ),
        throwsA(isA<ApiException>()),
      );
      await expectLater(
        offline.updateRule(
          ruleId: localId,
          vehicleId: 'v1',
          partName: 'Oli',
          intervalKm: '0',
          intervalMonths: '',
        ),
        throwsA(isA<ApiException>()),
      );

      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final onlineSync = SyncQueueService(
        db,
        _onlineApi(calls, payloads: payloads),
      );
      expect(await onlineSync.process(), isTrue);
      expect(calls, ['rules.create', 'rules.update']);
      expect(payloads[1]['ruleId'], 'server-rule');
      final row = await db.select(db.maintenanceRules).getSingle();
      expect(row.id, 'server-rule');
      expect(row.partName, 'Oli Mesin');
      expect(row.syncStatus, 'synced');

      final deleteSyncCalls = <String>[];
      final online = DriftMaintenanceRepository(
        db,
        _onlineApi(deleteSyncCalls),
        SyncQueueService(db, _onlineApi(deleteSyncCalls)),
      );
      await online.deleteRule(ruleId: 'server-rule', vehicleId: 'v1');
      expect(deleteSyncCalls, ['rules.delete']);
      expect(await db.select(db.maintenanceRules).get(), isEmpty);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'rule created and deleted while offline never reaches the server',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final created = await offline.createRule(
        vehicleId: 'v1',
        partName: 'Ban',
        intervalKm: '',
        intervalMonths: '24',
      );
      await offline.deleteRule(ruleId: created.rule.ruleId, vehicleId: 'v1');
      expect(await db.select(db.maintenanceRules).get(), isEmpty);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'rejected mutation becomes conflict, later mutations still sync, retry and discard resolve it',
    () async {
      var rejectFuel = true;
      final calls = <String>[];
      final api = Api(
        client: MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final method = body['method'] as String;
          calls.add(method);
          if (method == 'fuel.create' && rejectFuel) {
            return http.Response(
              jsonEncode({'ok': false, 'error': 'Data BBM ditolak'}),
              400,
              headers: {'content-type': 'application/json'},
            );
          }
          final dynamic data = switch (method) {
            'fuel.create' => _fuelJson('server-fuel'),
            'maintenance.create' => {'id': 'server-log'},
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
      final offlineSync = SyncQueueService(db, _offlineApi());
      final fuel = DriftFuelRepository(db, _offlineApi(), offlineSync);
      final maintenance = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final createdFuel = await fuel.create(
        vehicleId: 'v1',
        logDate: '2026-12-01',
        odometer: '12000',
        pricePerLiter: '10000',
        totalCost: '20000',
        isFullTank: true,
        fuelType: 'Pertalite',
      );
      expect(createdFuel.syncStatus, 'pending');
      await maintenance.create(
        vehicleId: 'v1',
        serviceDate: '2026-12-01',
        odometer: '100',
        workshopName: '',
        notes: '',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '50000',
            'ruleId': '',
          },
        ],
      );

      final sync = SyncQueueService(db, api);
      expect(await sync.process(), isFalse);
      expect(calls, ['fuel.create', 'maintenance.create']);
      final queued = await db.select(db.syncQueue).get();
      final fuelQueue = queued.singleWhere((q) => q.operation == 'fuel.create');
      expect(fuelQueue.status, 'conflict');
      expect(fuelQueue.lastError, 'Data BBM ditolak');
      expect(queued.where((q) => q.operation == 'maintenance.create'), isEmpty);
      expect(
        (await db.select(db.maintenanceLogs).getSingle()).id,
        'server-log',
      );

      rejectFuel = false;
      await sync.retry(fuelQueue.id);
      expect(await db.select(db.syncQueue).get(), isEmpty);
      final syncedFuel = await db.select(db.fuelLogs).getSingle();
      expect(syncedFuel.id, 'server-fuel');
      expect(syncedFuel.syncStatus, 'synced');

      // Conflict discard rolls back the local row and clears the queue.
      final offlineSync2 = SyncQueueService(db, _offlineApi());
      final fuel2 = DriftFuelRepository(db, _offlineApi(), offlineSync2);
      await fuel2.create(
        vehicleId: 'v1',
        logDate: '2026-12-02',
        odometer: '12000',
        pricePerLiter: '10000',
        totalCost: '30000',
        isFullTank: true,
        fuelType: 'Pertalite',
      );
      rejectFuel = true;
      final sync2 = SyncQueueService(db, api);
      expect(await sync2.process(), isFalse);
      final conflict = (await db.select(db.syncQueue).get()).singleWhere(
        (q) => q.status == 'conflict',
      );
      await sync2.discard(conflict);
      expect(await db.select(db.syncQueue).get(), isEmpty);
      final remainingFuel = await db.select(db.fuelLogs).get();
      expect(remainingFuel.map((f) => f.id), ['server-fuel']);
    },
  );

  test(
    'transient network failure keeps mutation pending and retries on next process',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final fuel = DriftFuelRepository(db, _offlineApi(), offlineSync);
      await fuel.create(
        vehicleId: 'v1',
        logDate: '2026-12-01',
        odometer: '12000',
        pricePerLiter: '10000',
        totalCost: '20000',
        isFullTank: true,
        fuelType: 'Pertalite',
      );

      final sync = SyncQueueService(db, _offlineApi());
      expect(await sync.process(), isFalse);
      final pending = await db.select(db.syncQueue).getSingle();
      expect(pending.status, 'pending');
      expect(pending.attempts, 2);
      expect(pending.lastError, isNotNull);

      final calls = <String>[];
      final online = SyncQueueService(db, _onlineApi(calls));
      expect(await online.process(), isTrue);
      expect(calls, ['fuel.create']);
      expect(await db.select(db.syncQueue).get(), isEmpty);
      final synced = await db.select(db.fuelLogs).getSingle();
      expect(synced.id, 'server-1');
      expect(synced.syncStatus, 'synced');
    },
  );

  test('fuel update saves offline, syncs and recalculates liters', () async {
    final online = DriftFuelRepository(
      db,
      _onlineApi([], fuelList: [_fuelJson('server-1')]),
      SyncQueueService(db, _onlineApi([], fuelList: [_fuelJson('server-1')])),
    );
    final log = (await online.refresh('v1')).single;

    final offline = DriftFuelRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );
    await expectLater(
      offline.update(
        log: log,
        logDate: '2026-12-02',
        odometer: '12500',
        pricePerLiter: '0',
        totalCost: '30000',
        isFullTank: true,
      ),
      throwsA(isA<ApiException>()),
    );

    final updated = await offline.update(
      log: log,
      logDate: '2026-12-02',
      odometer: '12500',
      pricePerLiter: '12000',
      totalCost: '30000',
      isFullTank: false,
      fuelType: 'Shell',
      notes: '  ',
    );
    expect(updated.odometer, 12500);
    expect(updated.liters, 2.5);
    expect(updated.isFullTank, isFalse);
    expect(updated.fuelType, 'Shell');
    expect(updated.notes, isNull);
    expect(updated.syncStatus, 'pending');
    expect((await offline.cached('v1')).single.odometer, 12500);
    expect((await db.select(db.vehicles).getSingle()).currentOdometer, 12500);
    final queued = await db.select(db.syncQueue).getSingle();
    expect(queued.operation, 'fuel.update');
    final payload = jsonDecode(queued.payload!) as Map<String, dynamic>;
    expect(payload['logId'], 'server-1');
    expect(payload['totalCost'], '30000');
    expect(payload['isFullTank'], isFalse);

    final calls = <String>[];
    final payloads = <Map<String, dynamic>>[];
    final updatedJson = {
      ..._fuelJson('server-1'),
      'log_date': '2026-12-02',
      'odometer': 12500,
      'liters': 2.5,
      'price_per_liter': 12000,
      'total_cost': 30000,
      'is_full_tank': false,
      'fuel_type': 'Shell',
    };
    final api = _onlineApi(calls, fuelList: [updatedJson], payloads: payloads);
    final synced = await DriftFuelRepository(
      db,
      api,
      SyncQueueService(db, api),
    ).refresh('v1');
    expect(calls, containsAll(['fuel.update', 'fuel.list']));
    final sent = payloads.firstWhere((p) => p['method'] == 'fuel.update');
    expect(sent['logId'], 'server-1');
    expect(sent['odometer'], '12500');
    expect(sent['isFullTank'], isFalse);
    expect(synced.single.odometer, 12500);
    expect(synced.single.syncStatus, 'synced');
    expect(await db.select(db.syncQueue).get(), isEmpty);
  });

  test('discarding rejected fuel update restores previous values', () async {
    final online = DriftFuelRepository(
      db,
      _onlineApi([], fuelList: [_fuelJson('server-1')]),
      SyncQueueService(db, _onlineApi([], fuelList: [_fuelJson('server-1')])),
    );
    final log = (await online.refresh('v1')).single;
    final offline = DriftFuelRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );
    await offline.update(
      log: log,
      logDate: '2026-12-05',
      odometer: '15000',
      pricePerLiter: '15000',
      totalCost: '45000',
      isFullTank: false,
      fuelType: 'Pertamax',
      notes: 'ubah',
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
    expect(conflict.status, 'conflict');
    await sync.discard(conflict);
    final restored = await db.select(db.fuelLogs).getSingle();
    expect(restored.logDate, '2026-12-01');
    expect(restored.odometer, 12000);
    expect(restored.liters, 2.0);
    expect(restored.totalCost, 20000);
    expect(restored.isFullTank, isTrue);
    expect(restored.fuelType, 'Pertalite');
    expect(restored.syncStatus, 'synced');
    expect((await db.select(db.vehicles).getSingle()).currentOdometer, 0);
  });

  test('refresh keeps pending fuel update instead of overwriting it', () async {
    final online = DriftFuelRepository(
      db,
      _onlineApi([], fuelList: [_fuelJson('server-1')]),
      SyncQueueService(db, _onlineApi([], fuelList: [_fuelJson('server-1')])),
    );
    final log = (await online.refresh('v1')).single;
    final offline = DriftFuelRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );
    await offline.update(
      log: log,
      logDate: '2026-12-09',
      odometer: '13000',
      pricePerLiter: '10000',
      totalCost: '20000',
      isFullTank: true,
    );
    final api = Api(
      client: MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final method = body['method'] as String;
        if (method == 'fuel.update') {
          return http.Response(
            jsonEncode({'ok': false, 'error': 'Server sibuk'}),
            503,
            headers: {'content-type': 'application/json'},
          );
        }
        return http.Response(
          jsonEncode({
            'ok': true,
            'data': [_fuelJson('server-1')],
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
      readToken: () async => null,
    );
    final repo = DriftFuelRepository(db, api, SyncQueueService(db, api));
    final rows = await repo.refresh('v1');
    expect(rows.single.logDate, '2026-12-09');
    expect(rows.single.odometer, 13000);
    expect(rows.single.syncStatus, 'pending');
  });

  test(
    'maintenance update validates, saves offline and syncs after create adoption',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final created = await offline.create(
        vehicleId: 'v1',
        serviceDate: '2026-12-01',
        odometer: '15000',
        workshopName: 'Bengkel A',
        notes: 'Awal',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '50000',
            'ruleId': '',
          },
        ],
      );
      await expectLater(
        offline.update(
          log: created,
          serviceDate: '2026-12-02',
          odometer: '15000',
          workshopName: '',
          notes: '',
          items: const [],
        ),
        throwsA(isA<ApiException>()),
      );
      final updated = await offline.update(
        log: created,
        serviceDate: '2026-12-02',
        odometer: '15500',
        workshopName: '  Bengkel B  ',
        notes: '  Diperbarui  ',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '60000',
            'ruleId': '',
          },
          {
            'itemName': 'Jasa',
            'itemType': 'service_fee',
            'cost': '15000',
            'ruleId': '',
          },
        ],
      );
      expect(updated.serviceDate, '2026-12-02');
      expect(updated.odometer, 15500);
      expect(updated.workshopName, 'Bengkel B');
      expect(updated.notes, 'Diperbarui');
      expect(updated.totalCost, 75000);
      expect(updated.items, hasLength(2));
      expect(updated.syncStatus, 'pending');
      final vehicle = await db.select(db.vehicles).getSingle();
      expect(vehicle.currentOdometer, 15500);
      final queued = await db.select(db.syncQueue).get();
      expect(queued.map((q) => q.operation), [
        'maintenance.create',
        'maintenance.update',
      ]);

      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final sync = SyncQueueService(db, _onlineApi(calls, payloads: payloads));
      expect(await sync.process(), isTrue);
      expect(calls, ['maintenance.create', 'maintenance.update']);
      final sent = payloads.last;
      expect(sent['logId'], 'server-log');
      expect(sent['serviceDate'], '2026-12-02');
      expect(sent['odometer'], '15500');
      expect(sent['totalCost'], '75000');
      expect(sent['items'], isA<List>());
      final row = await db.select(db.maintenanceLogs).getSingle();
      expect(row.id, 'server-log');
      expect(row.syncStatus, 'synced');
      final items = await db.select(db.maintenanceLogItems).get();
      expect(items, hasLength(2));
      expect(items.every((item) => item.logId == 'server-log'), isTrue);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'discarding rejected maintenance update restores log, items and derived data',
    () async {
      await db
          .into(db.maintenanceRules)
          .insert(
            MaintenanceRulesCompanion.insert(
              id: 'rule-1',
              vehicleId: 'v1',
              partName: 'Oli',
              lastServiceOdometer: const Value(1000),
              lastServiceDate: const Value('2026-11-01'),
            ),
          );
      final online = DriftMaintenanceRepository(
        db,
        _onlineApi([]),
        SyncQueueService(db, _onlineApi([])),
      );
      final log = (await online.refresh('v1')).single;
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      await offline.update(
        log: log,
        serviceDate: '2026-12-09',
        odometer: '16000',
        workshopName: 'Bengkel Baru',
        notes: 'Ubah',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '90000',
            'ruleId': 'rule-1',
          },
        ],
      );
      final ruleAfterUpdate = await db.select(db.maintenanceRules).getSingle();
      expect(ruleAfterUpdate.lastServiceOdometer, 16000);
      expect(ruleAfterUpdate.lastServiceDate, '2026-12-09');
      expect((await db.select(db.vehicles).getSingle()).currentOdometer, 16000);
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
      expect(conflict.status, 'conflict');
      await sync.discard(conflict);
      final restored = await db.select(db.maintenanceLogs).getSingle();
      expect(restored.serviceDate, '2026-12-01');
      expect(restored.odometer, 12000);
      expect(restored.workshopName, 'Bengkel');
      expect(restored.totalCost, 50000);
      expect(restored.syncStatus, 'synced');
      final items = await db.select(db.maintenanceLogItems).get();
      expect(items.single.itemName, 'Oli');
      expect(items.single.cost, 50000);
      final rule = await db.select(db.maintenanceRules).getSingle();
      expect(rule.lastServiceOdometer, 1000);
      expect(rule.lastServiceDate, '2026-11-01');
      expect((await db.select(db.vehicles).getSingle()).currentOdometer, 0);
    },
  );

  test('discarding rejected rule update restores previous values', () async {
    await db
        .into(db.maintenanceRules)
        .insert(
          MaintenanceRulesCompanion.insert(
            id: 'r1',
            vehicleId: 'v1',
            partName: 'Oli',
            intervalKm: const Value(5000),
            intervalMonths: const Value(3),
          ),
        );
    final offline = DriftMaintenanceRepository(
      db,
      _offlineApi(),
      SyncQueueService(db, _offlineApi()),
    );
    await offline.updateRule(
      ruleId: 'r1',
      vehicleId: 'v1',
      partName: 'Oli Mesin',
      intervalKm: '8000',
      intervalMonths: '6',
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
    final restored = await db.select(db.maintenanceRules).getSingle();
    expect(restored.partName, 'Oli');
    expect(restored.intervalKm, 5000);
    expect(restored.intervalMonths, 3);
    expect(restored.syncStatus, 'synced');
  });

  test(
    'refresh keeps pending maintenance update instead of overwriting it',
    () async {
      final online = DriftMaintenanceRepository(
        db,
        _onlineApi([]),
        SyncQueueService(db, _onlineApi([])),
      );
      final log = (await online.refresh('v1')).single;
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      await offline.update(
        log: log,
        serviceDate: '2026-12-10',
        odometer: '17000',
        workshopName: 'Lokal',
        notes: 'Pending',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '65000',
            'ruleId': '',
          },
        ],
      );
      final api = Api(
        client: MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final method = body['method'] as String;
          if (method == 'maintenance.update') {
            return http.Response(
              jsonEncode({'ok': false, 'error': 'Server sibuk'}),
              503,
              headers: {'content-type': 'application/json'},
            );
          }
          return http.Response(
            jsonEncode({
              'ok': true,
              'data': [_logJson('log-1')],
            }),
            200,
            headers: {'content-type': 'application/json'},
          );
        }),
        readToken: () async => null,
      );
      final repo = DriftMaintenanceRepository(
        db,
        api,
        SyncQueueService(db, api),
      );
      final rows = await repo.refresh('v1');
      expect(rows.single.serviceDate, '2026-12-10');
      expect(rows.single.odometer, 17000);
      expect(rows.single.workshopName, 'Lokal');
      expect(rows.single.items.single.cost, 65000);
      expect(rows.single.syncStatus, 'pending');
    },
  );

  test(
    'adopting a server log id relinks resolved complaints and queued payloads',
    () async {
      await db
          .into(db.vehicleComplaints)
          .insert(
            VehicleComplaintsCompanion.insert(
              id: 'c1',
              vehicleId: 'v1',
              title: 'Getar',
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final maintenance = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final vehicles = DriftVehicleRepository(db, _offlineApi(), offlineSync);
      final log = await maintenance.create(
        vehicleId: 'v1',
        serviceDate: '2026-12-01',
        odometer: '15000',
        workshopName: 'Bengkel',
        notes: '',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '50000',
            'ruleId': '',
          },
        ],
      );
      await vehicles.resolveComplaint(
        complaintId: 'c1',
        vehicleId: 'v1',
        resolved: true,
        resolvedLogId: log.id,
      );
      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final sync = SyncQueueService(db, _onlineApi(calls, payloads: payloads));
      expect(await sync.process(), isTrue);
      expect(calls, ['maintenance.create', 'complaints.resolve']);
      final sent = payloads.firstWhere(
        (p) => p['method'] == 'complaints.resolve',
      );
      expect(sent['resolvedLogId'], 'server-log');
      final complaint = await db.select(db.vehicleComplaints).getSingle();
      expect(complaint.resolvedLogId, 'server-log');
      expect(complaint.syncStatus, 'synced');
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'maintenance delete recalculates rules offline and discard restores them',
    () async {
      await db
          .into(db.maintenanceRules)
          .insert(
            MaintenanceRulesCompanion.insert(
              id: 'rule-1',
              vehicleId: 'v1',
              partName: 'Oli',
              lastServiceOdometer: const Value(15000),
              lastServiceDate: const Value('2026-12-05'),
            ),
          );
      await db
          .into(db.maintenanceLogs)
          .insert(
            MaintenanceLogsCompanion.insert(
              id: 'old',
              vehicleId: 'v1',
              serviceDate: '2026-12-01',
              odometer: 12000,
              totalCost: const Value(50000),
            ),
          );
      await db
          .into(db.maintenanceLogs)
          .insert(
            MaintenanceLogsCompanion.insert(
              id: 'new',
              vehicleId: 'v1',
              serviceDate: '2026-12-05',
              odometer: 15000,
              totalCost: const Value(70000),
            ),
          );
      await db
          .into(db.maintenanceLogItems)
          .insert(
            MaintenanceLogItemsCompanion.insert(
              id: 'old-item',
              logId: 'old',
              ruleId: const Value('rule-1'),
              itemName: 'Oli',
              cost: const Value(50000),
            ),
          );
      await db
          .into(db.maintenanceLogItems)
          .insert(
            MaintenanceLogItemsCompanion.insert(
              id: 'new-item',
              logId: 'new',
              ruleId: const Value('rule-1'),
              itemName: 'Oli',
              cost: const Value(70000),
            ),
          );
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final log = (await offline.cached('v1')).firstWhere((l) => l.id == 'new');
      await offline.delete(log);
      var rule = await db.select(db.maintenanceRules).getSingle();
      expect(rule.lastServiceOdometer, 12000);
      expect(rule.lastServiceDate, '2026-12-01');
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
      rule = await db.select(db.maintenanceRules).getSingle();
      expect(rule.lastServiceOdometer, 15000);
      expect(rule.lastServiceDate, '2026-12-05');
      final restored = await (db.select(
        db.maintenanceLogs,
      )..where((t) => t.id.equals('new'))).getSingle();
      expect(restored.deletedAt, isNull);
      expect(restored.syncStatus, 'synced');
    },
  );

  test(
    'discarding rejected maintenance create restores rules and vehicle odometer',
    () async {
      await db
          .into(db.maintenanceRules)
          .insert(
            MaintenanceRulesCompanion.insert(
              id: 'rule-1',
              vehicleId: 'v1',
              partName: 'Oli',
              lastServiceOdometer: const Value(1000),
              lastServiceDate: const Value('2026-11-01'),
            ),
          );
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final created = await offline.create(
        vehicleId: 'v1',
        serviceDate: '2026-12-01',
        odometer: '15000',
        workshopName: 'Bengkel',
        notes: '',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '50000',
            'ruleId': 'rule-1',
          },
        ],
      );
      final ruleAfterCreate = await db.select(db.maintenanceRules).getSingle();
      expect(ruleAfterCreate.lastServiceOdometer, 15000);
      expect(ruleAfterCreate.lastServiceDate, '2026-12-01');
      expect(ruleAfterCreate.syncStatus, 'pending');
      expect((await db.select(db.vehicles).getSingle()).currentOdometer, 15000);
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
      expect(await db.select(db.maintenanceLogs).get(), isEmpty);
      expect(await db.select(db.maintenanceLogItems).get(), isEmpty);
      expect(await offline.cached('v1'), isEmpty);
      expect(created.id, isNotEmpty);
      final rule = await db.select(db.maintenanceRules).getSingle();
      expect(rule.lastServiceOdometer, 1000);
      expect(rule.lastServiceDate, '2026-11-01');
      expect(rule.syncStatus, 'synced');
      expect((await db.select(db.vehicles).getSingle()).currentOdometer, 0);
    },
  );

  test(
    'adopting a server rule id rewrites queued maintenance payloads',
    () async {
      final offlineSync = SyncQueueService(db, _offlineApi());
      final maintenance = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final rule = await maintenance.createRule(
        vehicleId: 'v1',
        partName: 'Oli',
        intervalKm: '10000',
        intervalMonths: '6',
      );
      final log = await maintenance.create(
        vehicleId: 'v1',
        serviceDate: '2026-12-01',
        odometer: '15000',
        workshopName: 'Bengkel',
        notes: '',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '50000',
            'ruleId': rule.ruleId,
          },
        ],
      );
      await maintenance.update(
        log: log,
        serviceDate: '2026-12-02',
        odometer: '15500',
        workshopName: 'Bengkel',
        notes: 'Diubah',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '60000',
            'ruleId': rule.ruleId,
          },
        ],
      );
      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final sync = SyncQueueService(db, _onlineApi(calls, payloads: payloads));
      expect(await sync.process(), isTrue);
      expect(calls, [
        'rules.create',
        'maintenance.create',
        'maintenance.update',
      ]);
      final createLog = payloads.firstWhere(
        (p) => p['method'] == 'maintenance.create',
      );
      expect(
        ((createLog['items'] as List).single as Map)['ruleId'],
        'server-rule',
      );
      final updateLog = payloads.firstWhere(
        (p) => p['method'] == 'maintenance.update',
      );
      expect(
        ((updateLog['items'] as List).single as Map)['ruleId'],
        'server-rule',
      );
      expect(updateLog['logId'], 'server-log');
      final previous = updateLog['_previous'] as Map;
      expect(
        ((previous['items'] as List).single as Map)['ruleId'],
        'server-rule',
      );
      final ruleRow = await db.select(db.maintenanceRules).getSingle();
      expect(ruleRow.id, 'server-rule');
      final items = await db.select(db.maintenanceLogItems).get();
      expect(items.every((item) => item.ruleId == 'server-rule'), isTrue);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'discarding a created log clears complaint links locally and in queue',
    () async {
      await db
          .into(db.vehicleComplaints)
          .insert(
            VehicleComplaintsCompanion.insert(
              id: 'c1',
              vehicleId: 'v1',
              title: 'Getar',
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final maintenance = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final vehicles = DriftVehicleRepository(db, _offlineApi(), offlineSync);
      final log = await maintenance.create(
        vehicleId: 'v1',
        serviceDate: '2026-12-01',
        odometer: '15000',
        workshopName: 'Bengkel',
        notes: '',
        items: [
          {
            'itemName': 'Oli',
            'itemType': 'part',
            'cost': '50000',
            'ruleId': '',
          },
        ],
      );
      await vehicles.resolveComplaint(
        complaintId: 'c1',
        vehicleId: 'v1',
        resolved: true,
        resolvedLogId: log.id,
      );
      final queued = await db.select(db.syncQueue).get();
      final createRow = queued.firstWhere(
        (q) => q.operation == 'maintenance.create',
      );
      await SyncQueueService(db, _offlineApi()).discard(createRow);
      final complaint = await db.select(db.vehicleComplaints).getSingle();
      expect(complaint.isResolved, isTrue);
      expect(complaint.resolvedLogId, isNull);
      final resolveRow = (await db.select(db.syncQueue).get()).single;
      expect(resolveRow.operation, 'complaints.resolve');
      final payload = jsonDecode(resolveRow.payload!) as Map<String, dynamic>;
      expect(payload['resolvedLogId'], isNull);
    },
  );

  test(
    'syncing a log delete clears complaint links to the deleted log',
    () async {
      await db
          .into(db.vehicleComplaints)
          .insert(
            VehicleComplaintsCompanion.insert(
              id: 'c1',
              vehicleId: 'v1',
              title: 'Getar',
              isResolved: const Value(true),
              resolvedLogId: const Value('log-1'),
            ),
          );
      final offline = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final online = DriftMaintenanceRepository(
        db,
        _onlineApi([]),
        SyncQueueService(db, _onlineApi([])),
      );
      final log = (await online.refresh('v1')).single;
      await offline.delete(log);
      final calls = <String>[];
      final sync = SyncQueueService(db, _onlineApi(calls));
      expect(await sync.process(), isTrue);
      expect(calls, ['maintenance.delete']);
      expect(await db.select(db.maintenanceLogs).get(), isEmpty);
      final complaint = await db.select(db.vehicleComplaints).getSingle();
      expect(complaint.isResolved, isTrue);
      expect(complaint.resolvedLogId, isNull);
    },
  );

  test(
    'syncing a log delete also clears queued complaint resolve links',
    () async {
      await db
          .into(db.vehicleComplaints)
          .insert(
            VehicleComplaintsCompanion.insert(
              id: 'c1',
              vehicleId: 'v1',
              title: 'Getar',
              isResolved: const Value(true),
              resolvedLogId: const Value('log-1'),
            ),
          );
      final offlineSync = SyncQueueService(db, _offlineApi());
      final maintenance = DriftMaintenanceRepository(
        db,
        _offlineApi(),
        offlineSync,
      );
      final online = DriftMaintenanceRepository(
        db,
        _onlineApi([]),
        SyncQueueService(db, _onlineApi([])),
      );
      final log = (await online.refresh('v1')).single;
      await maintenance.delete(log);
      final vehicles = DriftVehicleRepository(db, _offlineApi(), offlineSync);
      await vehicles.resolveComplaint(
        complaintId: 'c1',
        vehicleId: 'v1',
        resolved: true,
        resolvedLogId: 'log-1',
      );
      final calls = <String>[];
      final payloads = <Map<String, dynamic>>[];
      final sync = SyncQueueService(db, _onlineApi(calls, payloads: payloads));
      expect(await sync.process(), isTrue);
      expect(calls, ['maintenance.delete', 'complaints.resolve']);
      final resolve = payloads.firstWhere(
        (p) => p['method'] == 'complaints.resolve',
      );
      expect(resolve['resolvedLogId'], isNull);
      expect(await db.select(db.syncQueue).get(), isEmpty);
    },
  );

  test(
    'fuel create bumps vehicle odometer locally and discard restores it',
    () async {
      final offline = DriftFuelRepository(
        db,
        _offlineApi(),
        SyncQueueService(db, _offlineApi()),
      );
      final created = await offline.create(
        vehicleId: 'v1',
        logDate: '2026-12-01',
        odometer: '12000',
        pricePerLiter: '10000',
        totalCost: '20000',
        isFullTank: true,
      );
      expect(created.id, isNotEmpty);
      expect((await db.select(db.vehicles).getSingle()).currentOdometer, 12000);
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
      expect(await db.select(db.fuelLogs).get(), isEmpty);
      expect((await db.select(db.vehicles).getSingle()).currentOdometer, 0);
    },
  );
}
