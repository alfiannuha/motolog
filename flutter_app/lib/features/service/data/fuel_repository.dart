import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../api.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_queue_service.dart';
import '../../../models.dart';
import '../domain/fuel_repository.dart';

num _parseNumber(String raw, String label) {
  final normalized = raw.trim().replaceAll('.', '').replaceAll(',', '.');
  final value = num.tryParse(normalized);
  if (value == null || value <= 0) {
    throw ApiException('$label harus lebih dari 0');
  }
  return value;
}

class DriftFuelRepository implements FuelRepository {
  DriftFuelRepository(this._db, this._api, this._sync);

  final AppDatabase _db;
  final Api _api;
  final SyncQueueService _sync;
  static const _uuid = Uuid();

  @override
  Stream<List<FuelLog>> watchForVehicle(String vehicleId) {
    final query = _db.select(_db.fuelLogs)
      ..where((row) => row.vehicleId.equals(vehicleId) & row.deletedAt.isNull())
      ..orderBy([
        (row) => OrderingTerm.desc(row.logDate),
        (row) => OrderingTerm.desc(row.odometer),
      ]);
    return query.watch().map((rows) => rows.map(_toLog).toList());
  }

  @override
  Future<List<FuelLog>> cached(String vehicleId) =>
      watchForVehicle(vehicleId).first;

  @override
  Future<List<FuelLog>> refresh(String vehicleId) async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached data; queue retries on the next refresh.
    }
    final data = await _api.call('fuel.list', {'vehicleId': vehicleId});
    final items = ((data as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    await _db.transaction(() async {
      final pendingIds = await _pendingIds();
      final seen = <String>{};
      for (final json in items) {
        final log = FuelLog.fromJson(json);
        seen.add(log.id);
        if (pendingIds.contains(log.id)) continue;
        await _db
            .into(_db.fuelLogs)
            .insertOnConflictUpdate(_companion(log, json));
      }
      await (_db.update(_db.fuelLogs)..where(
            (row) =>
                row.vehicleId.equals(vehicleId) &
                row.syncStatus.equals('synced') &
                row.deletedAt.isNull() &
                row.id.isNotIn(seen),
          ))
          .write(FuelLogsCompanion(deletedAt: Value(DateTime.now())));
    });
    return cached(vehicleId);
  }

  @override
  Future<FuelLog> create({
    required String vehicleId,
    required String logDate,
    required String odometer,
    required String pricePerLiter,
    required String totalCost,
    required bool isFullTank,
    String? fuelType,
    String? notes,
  }) async {
    final odo = int.tryParse(odometer.trim());
    if (odo == null || odo < 0) {
      throw ApiException('Odometer tidak boleh negatif');
    }
    final price = _parseNumber(pricePerLiter, 'Harga per liter');
    final total = _parseNumber(totalCost, 'Total bayar');
    final liters = (total / price * 100).round() / 100;
    final id = _uuid.v4();
    final cleanFuelType = fuelType?.trim();
    final cleanNotes = notes?.trim();
    final vehicleBefore = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    final log = FuelLog(
      id: id,
      vehicleId: vehicleId,
      logDate: logDate,
      odometer: odo,
      liters: liters,
      pricePerLiter: price.toDouble(),
      totalCost: total.toDouble(),
      isFullTank: isFullTank,
      fuelType: cleanFuelType == null || cleanFuelType.isEmpty
          ? null
          : cleanFuelType,
      notes: cleanNotes == null || cleanNotes.isEmpty ? null : cleanNotes,
      syncStatus: 'pending',
    );
    await _db.transaction(() async {
      await _db
          .into(_db.fuelLogs)
          .insert(
            FuelLogsCompanion.insert(
              id: log.id,
              vehicleId: Value(vehicleId),
              logDate: logDate,
              odometer: odo,
              liters: liters,
              pricePerLiter: price.toDouble(),
              totalCost: total.toDouble(),
              isFullTank: Value(isFullTank),
              fuelType: Value(log.fuelType),
              notes: Value(log.notes),
              createdAt: Value(DateTime.now()),
              syncStatus: const Value('pending'),
            ),
          );
      if (vehicleBefore != null && odo > vehicleBefore.currentOdometer) {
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
        entityType: 'fuel',
        entityId: id,
        operation: 'fuel.create',
        payload: {
          'vehicleId': vehicleId,
          'id': id,
          'logDate': logDate,
          'odometer': odo.toString(),
          'pricePerLiter': price.toString(),
          'totalCost': total.toString(),
          'isFullTank': isFullTank,
          'fuelType': log.fuelType ?? '',
          'notes': log.notes ?? '',
          '_previous': {
            'vehicleId': vehicleId,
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
    return log;
  }

  @override
  Future<FuelLog> update({
    required FuelLog log,
    required String logDate,
    required String odometer,
    required String pricePerLiter,
    required String totalCost,
    required bool isFullTank,
    String? fuelType,
    String? notes,
  }) async {
    final odo = int.tryParse(odometer.trim());
    if (odo == null || odo < 0) {
      throw ApiException('Odometer tidak boleh negatif');
    }
    final price = _parseNumber(pricePerLiter, 'Harga per liter');
    final total = _parseNumber(totalCost, 'Total bayar');
    final liters = (total / price * 100).round() / 100;
    final row = await (_db.select(
      _db.fuelLogs,
    )..where((t) => t.id.equals(log.id))).getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Catatan BBM tidak ditemukan');
    }
    final cleanFuelType = fuelType?.trim();
    final cleanNotes = notes?.trim();
    final vehicleId = row.vehicleId ?? log.vehicleId;
    final vehicleBefore = await (_db.select(
      _db.vehicles,
    )..where((r) => r.id.equals(vehicleId))).getSingleOrNull();
    final updated = FuelLog(
      id: log.id,
      vehicleId: vehicleId,
      logDate: logDate,
      odometer: odo,
      liters: liters,
      pricePerLiter: price.toDouble(),
      totalCost: total.toDouble(),
      isFullTank: isFullTank,
      fuelType: cleanFuelType == null || cleanFuelType.isEmpty
          ? null
          : cleanFuelType,
      notes: cleanNotes == null || cleanNotes.isEmpty ? null : cleanNotes,
      syncStatus: 'pending',
    );
    await _db.transaction(() async {
      await (_db.update(_db.fuelLogs)..where((t) => t.id.equals(log.id))).write(
        FuelLogsCompanion(
          logDate: Value(updated.logDate),
          odometer: Value(updated.odometer),
          liters: Value(updated.liters),
          pricePerLiter: Value(updated.pricePerLiter),
          totalCost: Value(updated.totalCost),
          isFullTank: Value(updated.isFullTank),
          fuelType: Value(updated.fuelType),
          notes: Value(updated.notes),
          syncStatus: const Value('pending'),
        ),
      );
      if (vehicleBefore != null && odo > vehicleBefore.currentOdometer) {
        await (_db.update(
          _db.vehicles,
        )..where((r) => r.id.equals(vehicleId))).write(
          VehiclesCompanion(
            currentOdometer: Value(odo),
            estimatedOdometer: const Value(null),
          ),
        );
      }
      final previous = _toLog(row).toJson();
      previous['vehicle'] = vehicleBefore == null
          ? null
          : {
              'currentOdometer': vehicleBefore.currentOdometer,
              'estimatedOdometer': vehicleBefore.estimatedOdometer,
            };
      await _sync.enqueue(
        entityType: 'fuel',
        entityId: log.id,
        operation: 'fuel.update',
        payload: {
          'logId': log.id,
          'vehicleId': updated.vehicleId,
          'logDate': logDate,
          'odometer': odo.toString(),
          'pricePerLiter': price.toString(),
          'totalCost': total.toString(),
          'isFullTank': isFullTank,
          'fuelType': updated.fuelType ?? '',
          'notes': updated.notes ?? '',
          '_previous': previous,
        },
      );
    });
    try {
      await _sync.process();
    } catch (_) {
      // Saved locally; stays in queue for retry.
    }
    return updated;
  }

  @override
  Future<void> delete(FuelLog log) async {
    final row = await (_db.select(
      _db.fuelLogs,
    )..where((t) => t.id.equals(log.id))).getSingleOrNull();
    if (row == null) return;
    if (row.syncStatus == 'pending') {
      await _db.transaction(() async {
        await (_db.delete(
          _db.fuelLogs,
        )..where((t) => t.id.equals(log.id))).go();
        await _sync.cancelFor(log.id);
      });
      return;
    }
    await _db.transaction(() async {
      await (_db.update(_db.fuelLogs)..where((t) => t.id.equals(log.id))).write(
        FuelLogsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
        ),
      );
      await _sync.enqueue(
        entityType: 'fuel',
        entityId: log.id,
        operation: 'fuel.delete',
        payload: {'logId': log.id, 'vehicleId': log.vehicleId},
      );
    });
    try {
      await _sync.process();
    } catch (_) {
      // Tombstone stays queued; list already hides it.
    }
  }

  Future<Set<String>> _pendingIds() async {
    final rows = await _db.select(_db.syncQueue).get();
    return rows.map((row) => row.entityId).toSet();
  }

  FuelLogsCompanion _companion(FuelLog log, Map<String, dynamic> json) {
    return FuelLogsCompanion(
      id: Value(log.id),
      vehicleId: Value(log.vehicleId),
      logDate: Value(log.logDate),
      odometer: Value(log.odometer),
      liters: Value(log.liters),
      pricePerLiter: Value(log.pricePerLiter),
      totalCost: Value(log.totalCost),
      isFullTank: Value(log.isFullTank),
      fuelType: Value(log.fuelType),
      notes: Value(log.notes),
      createdAt: Value(DateTime.tryParse('${json['created_at'] ?? ''}')),
      syncStatus: const Value('synced'),
      deletedAt: const Value(null),
    );
  }

  FuelLog _toLog(FuelLogRow row) => FuelLog(
    id: row.id,
    vehicleId: row.vehicleId ?? '',
    logDate: row.logDate,
    odometer: row.odometer,
    liters: row.liters,
    pricePerLiter: row.pricePerLiter,
    totalCost: row.totalCost,
    isFullTank: row.isFullTank,
    fuelType: row.fuelType,
    notes: row.notes,
    syncStatus: row.syncStatus,
  );
}
