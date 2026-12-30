import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../api.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_queue_service.dart';
import '../../../logic/health.dart';
import '../../../logic/odometer.dart';
import '../../../models.dart';
import '../domain/maintenance_repository.dart';

final _datePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

num _parseCost(dynamic raw) {
  final text = '${raw ?? ''}'.trim().replaceAll('.', '').replaceAll(',', '.');
  final value = num.tryParse(text);
  if (value == null || value < 0) {
    throw ApiException('Biaya tidak boleh negatif');
  }
  return value;
}

int _parseOdometer(String raw) {
  final text = raw.trim();
  if (!RegExp(r'^\d+$').hasMatch(text)) {
    throw ApiException('Odometer harus bilangan bulat');
  }
  final value = int.parse(text);
  if (value < 0) throw ApiException('Odometer tidak boleh negatif');
  return value;
}

class DriftMaintenanceRepository implements MaintenanceRepository {
  DriftMaintenanceRepository(this._db, this._api, this._sync);

  final AppDatabase _db;
  final Api _api;
  final SyncQueueService _sync;

  @override
  Stream<List<MaintenanceLog>> watchForVehicle(String vehicleId) {
    return _db
        .customSelect(
          'SELECT * FROM maintenance_logs '
          'WHERE vehicle_id = ? AND deleted_at IS NULL '
          'ORDER BY service_date DESC, created_at DESC',
          variables: [Variable.withString(vehicleId)],
          readsFrom: {_db.maintenanceLogs, _db.maintenanceLogItems},
        )
        .watch()
        .asyncMap((_) => cached(vehicleId));
  }

  @override
  Future<List<MaintenanceLog>> cached(String vehicleId) async {
    final rows =
        await (_db.select(_db.maintenanceLogs)
              ..where(
                (row) =>
                    row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
              )
              ..orderBy([
                (row) => OrderingTerm.desc(row.serviceDate),
                (row) => OrderingTerm.desc(row.createdAt),
              ]))
            .get();
    final result = <MaintenanceLog>[];
    for (final row in rows) {
      final items = await (_db.select(
        _db.maintenanceLogItems,
      )..where((item) => item.logId.equals(row.id))).get();
      result.add(
        MaintenanceLog(
          id: row.id,
          vehicleId: row.vehicleId,
          serviceDate: row.serviceDate,
          odometer: row.odometer,
          workshopName: row.workshopName,
          totalCost: row.totalCost,
          notes: row.notes,
          receiptImageUrl: row.receiptImageUrl,
          items: items
              .map(
                (item) => MaintenanceItem(
                  id: item.id,
                  ruleId: item.ruleId,
                  itemName: item.itemName,
                  itemType: item.itemType,
                  cost: item.cost,
                ),
              )
              .toList(),
          syncStatus: row.syncStatus,
        ),
      );
    }
    return result;
  }

  @override
  Future<List<MaintenanceLog>> refresh(String vehicleId) async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached data; queue retries on the next refresh.
    }
    final data = await _api.call('maintenance.history', {
      'vehicleId': vehicleId,
    });
    final items = ((data as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    await _db.transaction(() async {
      final pendingIds = await _pendingIds();
      final seen = <String>{};
      for (final json in items) {
        final log = MaintenanceLog.fromJson(json);
        seen.add(log.id);
        if (pendingIds.contains(log.id)) continue;
        await _db
            .into(_db.maintenanceLogs)
            .insertOnConflictUpdate(
              MaintenanceLogsCompanion(
                id: Value(log.id),
                vehicleId: Value(log.vehicleId),
                serviceDate: Value(log.serviceDate),
                odometer: Value(log.odometer),
                workshopName: Value(log.workshopName),
                totalCost: Value(log.totalCost.toDouble()),
                receiptImageUrl: Value(log.receiptImageUrl),
                notes: Value(log.notes),
                createdAt: Value(
                  DateTime.tryParse('${json['created_at'] ?? ''}'),
                ),
                syncStatus: const Value('synced'),
                deletedAt: const Value(null),
              ),
            );
        await (_db.delete(
          _db.maintenanceLogItems,
        )..where((item) => item.logId.equals(log.id))).go();
        for (var i = 0; i < log.items.length; i++) {
          final item = log.items[i];
          await _db
              .into(_db.maintenanceLogItems)
              .insert(
                MaintenanceLogItemsCompanion.insert(
                  id: item.id ?? '${log.id}-$i',
                  logId: log.id,
                  ruleId: Value(item.ruleId),
                  itemName: item.itemName,
                  itemType: Value(item.itemType),
                  cost: Value(item.cost.toDouble()),
                ),
              );
        }
      }
      await (_db.update(_db.maintenanceLogs)..where(
            (row) =>
                row.vehicleId.equals(vehicleId) &
                row.syncStatus.equals('synced') &
                row.deletedAt.isNull() &
                row.id.isNotIn(seen),
          ))
          .write(MaintenanceLogsCompanion(deletedAt: Value(DateTime.now())));
    });
    return cached(vehicleId);
  }

  @override
  Future<MaintenanceLog> create({
    required String vehicleId,
    required String serviceDate,
    required String odometer,
    required String workshopName,
    required String notes,
    required List<Map<String, dynamic>> items,
    bool confirmSpike = false,
  }) async {
    if (!_datePattern.hasMatch(serviceDate)) {
      throw ApiException('Tanggal servis tidak valid');
    }
    final odo = _parseOdometer(odometer);
    final cleanWorkshop = workshopName.trim();
    if (cleanWorkshop.length > 150) {
      throw ApiException('Nama bengkel maksimal 150 karakter');
    }
    final cleanNotes = notes.trim();
    if (cleanNotes.length > 2000) {
      throw ApiException('Catatan maksimal 2000 karakter');
    }
    if (items.isEmpty) {
      throw ApiException('Tambahkan minimal satu item pekerjaan');
    }
    final parsedItems = <Map<String, dynamic>>[];
    for (final raw in items) {
      final name = '${raw['itemName'] ?? ''}'.trim();
      if (name.isEmpty) throw ApiException('Nama item wajib diisi');
      if (name.length > 100) {
        throw ApiException('Nama item maksimal 100 karakter');
      }
      final type = '${raw['itemType'] ?? 'part'}';
      if (type != 'part' && type != 'service_fee') {
        throw ApiException('Jenis item tidak valid');
      }
      final ruleRaw = '${raw['ruleId'] ?? ''}'.trim();
      parsedItems.add({
        'itemName': name,
        'itemType': type,
        'cost': _parseCost(raw['cost']).toString(),
        'ruleId': ruleRaw.isEmpty ? '' : ruleRaw,
      });
    }
    final total = parsedItems.fold<num>(
      0,
      (sum, item) => sum + num.parse(item['cost'] as String),
    );

    final readings = <OdometerRecord>[];
    for (final row
        in await (_db.select(_db.maintenanceLogs)..where(
              (row) => row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
            ))
            .get()) {
      readings.add(
        OdometerRecord(
          id: row.id,
          date: row.serviceDate,
          odometer: row.odometer,
        ),
      );
    }
    for (final row
        in await (_db.select(_db.fuelLogs)..where(
              (row) => row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
            ))
            .get()) {
      readings.add(OdometerRecord(date: row.logDate, odometer: row.odometer));
    }
    final check = validateOdometerReading(
      date: serviceDate,
      odometer: odo,
      existing: readings,
    );
    if (!check.ok) throw ApiException(check.error!);
    if (check.requiresConfirmation && !confirmSpike) {
      throw ApiException(check.message!, requiresConfirmation: true);
    }

    final id = const Uuid().v4();
    final now = DateTime.now();
    final ruleIdsBefore = parsedItems
        .map((item) => item['ruleId'] as String)
        .where((ruleId) => ruleId.isNotEmpty)
        .toSet();
    final rulesBefore = ruleIdsBefore.isEmpty
        ? const <MaintenanceRuleRow>[]
        : await (_db.select(
            _db.maintenanceRules,
          )..where((row) => row.id.isIn(ruleIdsBefore))).get();
    final vehicleBefore = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    final itemRows = <MaintenanceLogItemsCompanion>[];
    for (var i = 0; i < parsedItems.length; i++) {
      final item = parsedItems[i];
      final ruleId = item['ruleId'] as String;
      itemRows.add(
        MaintenanceLogItemsCompanion.insert(
          id: '$id-$i',
          logId: id,
          ruleId: Value(ruleId.isEmpty ? null : ruleId),
          itemName: item['itemName'] as String,
          itemType: Value(item['itemType'] as String),
          cost: Value(double.parse(item['cost'] as String)),
        ),
      );
    }
    await _db.transaction(() async {
      await _db
          .into(_db.maintenanceLogs)
          .insert(
            MaintenanceLogsCompanion.insert(
              id: id,
              vehicleId: vehicleId,
              serviceDate: serviceDate,
              odometer: odo,
              workshopName: Value(cleanWorkshop.isEmpty ? null : cleanWorkshop),
              totalCost: Value(total.toDouble()),
              notes: Value(cleanNotes.isEmpty ? null : cleanNotes),
              createdAt: Value(now),
              syncStatus: const Value('pending'),
            ),
          );
      for (final row in itemRows) {
        await _db.into(_db.maintenanceLogItems).insert(row);
      }
      final ruleIds = parsedItems
          .map((item) => item['ruleId'] as String)
          .where((ruleId) => ruleId.isNotEmpty)
          .toSet();
      for (final ruleId in ruleIds) {
        final rule = await (_db.select(
          _db.maintenanceRules,
        )..where((row) => row.id.equals(ruleId))).getSingleOrNull();
        if (rule == null) continue;
        final newer =
            rule.lastServiceDate == null ||
            serviceDate.compareTo(rule.lastServiceDate!) > 0 ||
            (serviceDate == rule.lastServiceDate &&
                odo > (rule.lastServiceOdometer ?? -1));
        if (!newer) continue;
        await (_db.update(
          _db.maintenanceRules,
        )..where((row) => row.id.equals(ruleId))).write(
          MaintenanceRulesCompanion(
            lastServiceOdometer: Value(odo),
            lastServiceDate: Value(serviceDate),
            syncStatus: const Value('pending'),
          ),
        );
      }
      final vehicle = await (_db.select(
        _db.vehicles,
      )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
      if (vehicle != null && odo > vehicle.currentOdometer) {
        await (_db.update(
          _db.vehicles,
        )..where((row) => row.id.equals(vehicleId))).write(
          VehiclesCompanion(
            currentOdometer: Value(odo),
            estimatedOdometer: const Value(null),
          ),
        );
      }
      await _sync.enqueue(
        entityType: 'maintenance',
        entityId: id,
        operation: 'maintenance.create',
        payload: {
          'vehicleId': vehicleId,
          'serviceDate': serviceDate,
          'odometer': odo.toString(),
          'workshopName': cleanWorkshop,
          'totalCost': total.toString(),
          'notes': cleanNotes,
          'items': parsedItems,
          'confirmSpike': true,
          '_previous': {
            'vehicleId': vehicleId,
            'rules': [
              for (final rule in rulesBefore)
                {
                  'id': rule.id,
                  'lastServiceOdometer': rule.lastServiceOdometer,
                  'lastServiceDate': rule.lastServiceDate,
                  'syncStatus': rule.syncStatus,
                },
            ],
            'vehicle': vehicleBefore == null
                ? null
                : {
                    'currentOdometer': vehicleBefore.currentOdometer,
                    'estimatedOdometer': vehicleBefore.estimatedOdometer,
                  },
          },
        },
      );
    });
    try {
      await _sync.process();
    } catch (_) {
      // Saved locally; stays in queue for retry.
    }
    final created = (await cached(
      vehicleId,
    )).where((log) => log.id == id).firstOrNull;
    return created ??
        MaintenanceLog(
          id: id,
          vehicleId: vehicleId,
          serviceDate: serviceDate,
          odometer: odo,
          workshopName: cleanWorkshop.isEmpty ? null : cleanWorkshop,
          totalCost: total,
          notes: cleanNotes.isEmpty ? null : cleanNotes,
          receiptImageUrl: null,
          items: const [],
          syncStatus: 'pending',
        );
  }

  @override
  Future<MaintenanceLog> update({
    required MaintenanceLog log,
    required String serviceDate,
    required String odometer,
    required String workshopName,
    required String notes,
    required List<Map<String, dynamic>> items,
    bool confirmSpike = false,
  }) async {
    if (!_datePattern.hasMatch(serviceDate)) {
      throw ApiException('Tanggal servis tidak valid');
    }
    final odo = _parseOdometer(odometer);
    final cleanWorkshop = workshopName.trim();
    if (cleanWorkshop.length > 150) {
      throw ApiException('Nama bengkel maksimal 150 karakter');
    }
    final cleanNotes = notes.trim();
    if (cleanNotes.length > 2000) {
      throw ApiException('Catatan maksimal 2000 karakter');
    }
    if (items.isEmpty) {
      throw ApiException('Tambahkan minimal satu item pekerjaan');
    }
    final parsedItems = <Map<String, dynamic>>[];
    for (final raw in items) {
      final name = '${raw['itemName'] ?? ''}'.trim();
      if (name.isEmpty) throw ApiException('Nama item wajib diisi');
      if (name.length > 100) {
        throw ApiException('Nama item maksimal 100 karakter');
      }
      final type = '${raw['itemType'] ?? 'part'}';
      if (type != 'part' && type != 'service_fee') {
        throw ApiException('Jenis item tidak valid');
      }
      final ruleRaw = '${raw['ruleId'] ?? ''}'.trim();
      parsedItems.add({
        'itemName': name,
        'itemType': type,
        'cost': _parseCost(raw['cost']).toString(),
        'ruleId': ruleRaw.isEmpty ? '' : ruleRaw,
      });
    }
    final total = parsedItems.fold<num>(
      0,
      (sum, item) => sum + num.parse(item['cost'] as String),
    );
    final row =
        await (_db.select(_db.maintenanceLogs)..where(
              (r) =>
                  r.id.equals(log.id) &
                  r.vehicleId.equals(log.vehicleId) &
                  r.deletedAt.isNull(),
            ))
            .getSingleOrNull();
    if (row == null) {
      throw ApiException('Catatan servis tidak ditemukan');
    }
    final readings = <OdometerRecord>[];
    for (final r
        in await (_db.select(_db.maintenanceLogs)..where(
              (r) => r.vehicleId.equals(log.vehicleId) & r.deletedAt.isNull(),
            ))
            .get()) {
      readings.add(
        OdometerRecord(id: r.id, date: r.serviceDate, odometer: r.odometer),
      );
    }
    for (final r
        in await (_db.select(_db.fuelLogs)..where(
              (r) => r.vehicleId.equals(log.vehicleId) & r.deletedAt.isNull(),
            ))
            .get()) {
      readings.add(OdometerRecord(date: r.logDate, odometer: r.odometer));
    }
    final check = validateOdometerReading(
      date: serviceDate,
      odometer: odo,
      existing: readings,
      excludeId: log.id,
    );
    if (!check.ok) throw ApiException(check.error!);
    if (check.requiresConfirmation && !confirmSpike) {
      throw ApiException(check.message!, requiresConfirmation: true);
    }

    final previousItems = await (_db.select(
      _db.maintenanceLogItems,
    )..where((item) => item.logId.equals(log.id))).get();
    final previous = <String, dynamic>{
      'vehicleId': row.vehicleId,
      'serviceDate': row.serviceDate,
      'odometer': row.odometer,
      'workshopName': row.workshopName,
      'totalCost': row.totalCost,
      'notes': row.notes,
      'items': [
        for (final item in previousItems)
          {
            'id': item.id,
            'ruleId': item.ruleId,
            'itemName': item.itemName,
            'itemType': item.itemType,
            'cost': item.cost,
          },
      ],
    };
    final affectedRules = <String>{
      for (final item in previousItems)
        if (item.ruleId != null) item.ruleId!,
      for (final item in parsedItems)
        if ((item['ruleId'] as String).isNotEmpty) item['ruleId'] as String,
    };
    final rulesBefore = affectedRules.isEmpty
        ? const <MaintenanceRuleRow>[]
        : await (_db.select(
            _db.maintenanceRules,
          )..where((r) => r.id.isIn(affectedRules))).get();
    final vehicleBefore = await (_db.select(
      _db.vehicles,
    )..where((r) => r.id.equals(log.vehicleId))).getSingleOrNull();
    previous['rules'] = [
      for (final rule in rulesBefore)
        {
          'id': rule.id,
          'lastServiceOdometer': rule.lastServiceOdometer,
          'lastServiceDate': rule.lastServiceDate,
        },
    ];
    previous['vehicle'] = vehicleBefore == null
        ? null
        : {
            'currentOdometer': vehicleBefore.currentOdometer,
            'estimatedOdometer': vehicleBefore.estimatedOdometer,
          };
    await _db.transaction(() async {
      await (_db.update(
        _db.maintenanceLogs,
      )..where((r) => r.id.equals(log.id))).write(
        MaintenanceLogsCompanion(
          serviceDate: Value(serviceDate),
          odometer: Value(odo),
          workshopName: Value(cleanWorkshop.isEmpty ? null : cleanWorkshop),
          totalCost: Value(total.toDouble()),
          notes: Value(cleanNotes.isEmpty ? null : cleanNotes),
          syncStatus: const Value('pending'),
        ),
      );
      await (_db.delete(
        _db.maintenanceLogItems,
      )..where((item) => item.logId.equals(log.id))).go();
      for (var i = 0; i < parsedItems.length; i++) {
        final item = parsedItems[i];
        final ruleId = item['ruleId'] as String;
        await _db
            .into(_db.maintenanceLogItems)
            .insert(
              MaintenanceLogItemsCompanion.insert(
                id: '${log.id}-$i',
                logId: log.id,
                ruleId: Value(ruleId.isEmpty ? null : ruleId),
                itemName: item['itemName'] as String,
                itemType: Value(item['itemType'] as String),
                cost: Value(double.parse(item['cost'] as String)),
              ),
            );
      }
      await _syncRulesLastService(log.vehicleId, affectedRules);
      final vehicle = await (_db.select(
        _db.vehicles,
      )..where((r) => r.id.equals(log.vehicleId))).getSingleOrNull();
      if (vehicle != null && odo > vehicle.currentOdometer) {
        await (_db.update(
          _db.vehicles,
        )..where((r) => r.id.equals(log.vehicleId))).write(
          VehiclesCompanion(
            currentOdometer: Value(odo),
            estimatedOdometer: const Value(null),
          ),
        );
      }
      await _sync.enqueue(
        entityType: 'maintenance',
        entityId: log.id,
        operation: 'maintenance.update',
        payload: {
          'logId': log.id,
          'vehicleId': log.vehicleId,
          'serviceDate': serviceDate,
          'odometer': odo.toString(),
          'workshopName': cleanWorkshop,
          'totalCost': total.toString(),
          'notes': cleanNotes,
          'items': parsedItems,
          'confirmSpike': true,
          '_previous': previous,
        },
      );
    });
    try {
      await _sync.process();
    } catch (_) {
      // Saved locally; stays in queue for retry.
    }
    final updated = (await cached(
      log.vehicleId,
    )).where((item) => item.id == log.id).firstOrNull;
    return updated ??
        MaintenanceLog(
          id: log.id,
          vehicleId: log.vehicleId,
          serviceDate: serviceDate,
          odometer: odo,
          workshopName: cleanWorkshop.isEmpty ? null : cleanWorkshop,
          totalCost: total,
          notes: cleanNotes.isEmpty ? null : cleanNotes,
          receiptImageUrl: row.receiptImageUrl,
          items: const [],
          syncStatus: 'pending',
        );
  }

  Future<void> _syncRulesLastService(
    String vehicleId,
    Set<String> ruleIds,
  ) async {
    if (ruleIds.isEmpty) return;
    final logs =
        await (_db.select(_db.maintenanceLogs)..where(
              (r) => r.vehicleId.equals(vehicleId) & r.deletedAt.isNull(),
            ))
            .get();
    final logById = {for (final row in logs) row.id: row};
    final allItems = await _db.select(_db.maintenanceLogItems).get();
    for (final ruleId in ruleIds) {
      MaintenanceLogRow? latestLog;
      for (final item in allItems) {
        if (item.ruleId != ruleId) continue;
        final candidate = logById[item.logId];
        if (candidate == null) continue;
        if (latestLog == null ||
            candidate.serviceDate.compareTo(latestLog.serviceDate) > 0 ||
            (candidate.serviceDate == latestLog.serviceDate &&
                candidate.odometer > latestLog.odometer)) {
          latestLog = candidate;
        }
      }
      if (latestLog == null) continue;
      await (_db.update(_db.maintenanceRules)
            ..where((r) => r.id.equals(ruleId) & r.vehicleId.equals(vehicleId)))
          .write(
            MaintenanceRulesCompanion(
              lastServiceOdometer: Value(latestLog.odometer),
              lastServiceDate: Value(latestLog.serviceDate),
            ),
          );
    }
  }

  @override
  Future<void> delete(MaintenanceLog log) async {
    final items = await (_db.select(
      _db.maintenanceLogItems,
    )..where((item) => item.logId.equals(log.id))).get();
    final affectedRules = <String>{
      for (final item in items)
        if (item.ruleId != null) item.ruleId!,
    };
    final rulesBefore = affectedRules.isEmpty
        ? const <MaintenanceRuleRow>[]
        : await (_db.select(
            _db.maintenanceRules,
          )..where((r) => r.id.isIn(affectedRules))).get();
    await _db.transaction(() async {
      await (_db.update(
        _db.maintenanceLogs,
      )..where((t) => t.id.equals(log.id))).write(
        MaintenanceLogsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
        ),
      );
      await _syncRulesLastService(log.vehicleId, affectedRules);
      await _sync.enqueue(
        entityType: 'maintenance',
        entityId: log.id,
        operation: 'maintenance.delete',
        payload: {
          'logId': log.id,
          'vehicleId': log.vehicleId,
          '_previous': {
            'rules': [
              for (final rule in rulesBefore)
                {
                  'id': rule.id,
                  'lastServiceOdometer': rule.lastServiceOdometer,
                  'lastServiceDate': rule.lastServiceDate,
                },
            ],
          },
        },
      );
    });
    try {
      await _sync.process();
    } catch (_) {
      // Tombstone stays queued; list already hides it.
    }
  }

  @override
  Future<PartStatus> createRule({
    required String vehicleId,
    required String partName,
    required String intervalKm,
    required String intervalMonths,
  }) async {
    final name = _parseRuleName(partName);
    final km = _parseInterval(intervalKm, 'Interval km');
    final months = _parseInterval(intervalMonths, 'Interval bulan');
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null) throw ApiException('Kendaraan tidak ditemukan');
    final id = const Uuid().v4();
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final rule = MaintenanceRulesCompanion.insert(
      id: id,
      vehicleId: vehicleId,
      partName: name,
      intervalKm: Value(km),
      intervalMonths: Value(months),
      lastServiceOdometer: Value(vehicle.currentOdometer),
      lastServiceDate: Value(today),
      syncStatus: const Value('pending'),
    );
    await _db.transaction(() async {
      await _db.into(_db.maintenanceRules).insert(rule);
      await _sync.enqueue(
        entityType: 'rule',
        entityId: id,
        operation: 'rules.create',
        payload: {
          'vehicleId': vehicleId,
          'partName': name,
          'intervalKm': km?.toString() ?? '',
          'intervalMonths': months?.toString() ?? '',
        },
      );
    });
    await _syncBestEffort();
    return _partFor(vehicleId, id, vehicle.currentOdometer);
  }

  @override
  Future<PartStatus> updateRule({
    required String ruleId,
    required String vehicleId,
    required String partName,
    required String intervalKm,
    required String intervalMonths,
  }) async {
    final name = _parseRuleName(partName);
    final km = _parseInterval(intervalKm, 'Interval km');
    final months = _parseInterval(intervalMonths, 'Interval bulan');
    final existing = await (_db.select(
      _db.maintenanceRules,
    )..where((row) => row.id.equals(ruleId))).getSingleOrNull();
    if (existing == null || existing.vehicleId != vehicleId) {
      throw ApiException('Aturan servis tidak ditemukan');
    }
    await _db.transaction(() async {
      await (_db.update(
        _db.maintenanceRules,
      )..where((row) => row.id.equals(ruleId))).write(
        MaintenanceRulesCompanion(
          partName: Value(name),
          intervalKm: Value(km),
          intervalMonths: Value(months),
          syncStatus: const Value('pending'),
        ),
      );
      await _sync.enqueue(
        entityType: 'rule',
        entityId: ruleId,
        operation: 'rules.update',
        payload: {
          'ruleId': ruleId,
          'vehicleId': vehicleId,
          'partName': name,
          'intervalKm': km?.toString() ?? '',
          'intervalMonths': months?.toString() ?? '',
          '_previous': {
            'partName': existing.partName,
            'intervalKm': existing.intervalKm,
            'intervalMonths': existing.intervalMonths,
          },
        },
      );
    });
    await _syncBestEffort();
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    return _partFor(vehicleId, ruleId, vehicle?.currentOdometer ?? 0);
  }

  @override
  Future<void> deleteRule({
    required String ruleId,
    required String vehicleId,
  }) async {
    final existing = await (_db.select(
      _db.maintenanceRules,
    )..where((row) => row.id.equals(ruleId))).getSingleOrNull();
    if (existing == null || existing.vehicleId != vehicleId) {
      throw ApiException('Aturan servis tidak ditemukan');
    }
    final queued = await (_db.select(
      _db.syncQueue,
    )..where((q) => q.entityId.equals(ruleId))).get();
    final neverSynced = queued.any((q) => q.operation == 'rules.create');
    await _db.transaction(() async {
      if (neverSynced) {
        await _sync.cancelFor(ruleId);
        await (_db.delete(
          _db.maintenanceRules,
        )..where((row) => row.id.equals(ruleId))).go();
      } else {
        await (_db.update(
          _db.maintenanceRules,
        )..where((row) => row.id.equals(ruleId))).write(
          MaintenanceRulesCompanion(
            deletedAt: Value(DateTime.now()),
            syncStatus: const Value('pending'),
          ),
        );
        await _sync.enqueue(
          entityType: 'rule',
          entityId: ruleId,
          operation: 'rules.delete',
          payload: {'ruleId': ruleId, 'vehicleId': vehicleId},
        );
      }
    });
    await _syncBestEffort();
  }

  Future<void> _syncBestEffort() async {
    try {
      await _sync.process();
    } catch (_) {
      // Saved locally; queue retries on the next refresh.
    }
  }

  Future<PartStatus> _partFor(
    String vehicleId,
    String ruleId,
    int currentOdometer,
  ) async {
    final row = await (_db.select(
      _db.maintenanceRules,
    )..where((r) => r.id.equals(ruleId))).getSingleOrNull();
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((r) => r.id.equals(vehicleId))).getSingleOrNull();
    if (row == null) throw ApiException('Aturan servis tidak ditemukan');
    final odo = vehicle?.currentOdometer ?? currentOdometer;
    final status = calculatePartStatus(
      HealthRuleInput(
        ruleId: row.id,
        partName: row.partName,
        intervalKm: row.intervalKm,
        intervalMonths: row.intervalMonths,
        lastServiceOdometer: row.lastServiceOdometer,
        lastServiceDate: row.lastServiceDate,
        syncStatus: row.syncStatus,
      ),
      odo,
    );
    final logs =
        await (_db.select(_db.maintenanceLogs)..where(
              (row) => row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
            ))
            .get();
    if (logs.isNotEmpty) return status;
    return PartStatus(
      rule: status.rule,
      status: 'unconfigured',
      remainingKm: null,
      remainingDays: null,
      percentageRemaining: 0,
    );
  }

  String _parseRuleName(String raw) {
    final name = raw.trim();
    if (name.isEmpty) throw ApiException('Nama komponen wajib diisi');
    if (name.length > 100) {
      throw ApiException('Nama komponen maksimal 100 karakter');
    }
    return name;
  }

  int? _parseInterval(String raw, String label) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    final normalized = text.replaceAll('.', '').replaceAll(',', '.');
    final value = num.tryParse(normalized);
    if (value == null || value != value.roundToDouble()) {
      throw ApiException('$label harus bilangan bulat');
    }
    if (value < 1) throw ApiException('$label minimal 1');
    return value.toInt();
  }

  Future<Set<String>> _pendingIds() async {
    final rows = await _db.select(_db.syncQueue).get();
    return rows.map((row) => row.entityId).toSet();
  }
}
