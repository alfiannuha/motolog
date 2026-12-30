import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../api.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_queue_service.dart';
import '../../../logic/health.dart';
import '../../../logic/odometer.dart';
import '../../../logic/standard_rules.dart';
import '../../../models.dart';
import '../domain/vehicle_repository.dart';

String _formatKm(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

class DriftVehicleRepository implements VehicleRepository {
  DriftVehicleRepository(this._db, [Api? api, SyncQueueService? sync])
    : _api = api ?? Api(),
      _sync = sync ?? SyncQueueService(_db, api ?? Api());

  final AppDatabase _db;
  final Api _api;
  final SyncQueueService _sync;

  @override
  Stream<List<Vehicle>> watchAll() {
    final query = _db.select(_db.vehicles)
      ..where((row) => row.deletedAt.isNull())
      ..orderBy([
        (row) => OrderingTerm.desc(row.createdAt),
        (row) => OrderingTerm.asc(row.id),
      ]);
    return query.watch().map((rows) => rows.map(_toVehicle).toList());
  }

  @override
  Future<List<Vehicle>> cached() async => watchAll().first;

  @override
  Future<List<Vehicle>> refresh() async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached data; queue retries on the next refresh.
    }
    final data = await _api.call('vehicles.list');
    final items = ((data as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    await _db.transaction(() async {
      final now = DateTime.now();
      final seen = <String>{};
      for (final json in items) {
        final vehicle = Vehicle.fromJson(json);
        seen.add(vehicle.id);
        final local = await (_db.select(
          _db.vehicles,
        )..where((row) => row.id.equals(vehicle.id))).getSingleOrNull();
        if (local != null &&
            (local.syncStatus != 'synced' || local.deletedAt != null)) {
          continue;
        }
        await _db
            .into(_db.vehicles)
            .insertOnConflictUpdate(_companion(vehicle, json, now));
      }
      await (_db.update(_db.vehicles)..where(
            (row) =>
                row.syncStatus.equals('synced') &
                row.deletedAt.isNull() &
                row.id.isNotIn(seen),
          ))
          .write(VehiclesCompanion(deletedAt: Value(now)));
    });
    final vehicles = await cached();
    for (final vehicle in vehicles) {
      await _cacheDocuments(vehicle.id);
    }
    return cached();
  }

  @override
  Future<List<PartStatus>> cachedParts(String vehicleId) async {
    final vehicleRow = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    if (vehicleRow == null) return const [];
    final ruleRows =
        await (_db.select(_db.maintenanceRules)..where(
              (row) => row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
            ))
            .get();
    final logs =
        await (_db.select(_db.maintenanceLogs)..where(
              (row) => row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
            ))
            .get();
    final hasHistory = logs.isNotEmpty;
    final parts = <PartStatus>[];
    for (final rule in ruleRows) {
      final status = calculatePartStatus(
        HealthRuleInput(
          ruleId: rule.id,
          partName: rule.partName,
          intervalKm: rule.intervalKm,
          intervalMonths: rule.intervalMonths,
          lastServiceOdometer: rule.lastServiceOdometer,
          lastServiceDate: rule.lastServiceDate,
          syncStatus: rule.syncStatus,
        ),
        vehicleRow.currentOdometer,
      );
      parts.add(
        hasHistory
            ? status
            : PartStatus(
                rule: status.rule,
                status: 'unconfigured',
                remainingKm: null,
                remainingDays: null,
                percentageRemaining: 0,
              ),
      );
    }
    return sortByUrgency(parts);
  }

  @override
  Future<List<PartStatus>> refreshDetail(String vehicleId) async {
    final data = await _api.call('vehicles.detail', {'vehicleId': vehicleId});
    final map = data as Map<String, dynamic>?;
    final vehicleJson = map?['vehicle'] as Map<String, dynamic>?;
    if (map == null || vehicleJson == null) {
      throw ApiException('Kendaraan tidak ditemukan.');
    }
    final parts = ((map['parts'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(PartStatus.fromJson)
        .toList();
    await _db.transaction(() async {
      final existing = await (_db.select(
        _db.vehicles,
      )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
      final now = DateTime.now();
      await _db
          .into(_db.vehicles)
          .insertOnConflictUpdate(
            VehiclesCompanion(
              id: Value(vehicleId),
              name: Value(vehicleJson['name'] as String? ?? '-'),
              licensePlate: Value(
                vehicleJson['license_plate'] as String? ?? '-',
              ),
              vehicleType: Value(
                vehicleJson['vehicle_type'] as String? ?? 'motorcycle',
              ),
              transmissionType: Value(
                vehicleJson['transmission_type'] as String?,
              ),
              manufactureYear: Value(
                (vehicleJson['manufacture_year'] as num?)?.toInt(),
              ),
              currentOdometer: Value(
                (vehicleJson['current_odometer'] as num?)?.toInt() ?? 0,
              ),
              estimatedOdometer: Value(
                (vehicleJson['estimated_odometer'] as num?)?.toDouble(),
              ),
              taxDueDate: Value(
                existing != null && existing.syncStatus != 'synced'
                    ? existing.taxDueDate
                    : vehicleJson['tax_due_date'] as String?,
              ),
              plateDueDate: Value(
                existing != null && existing.syncStatus != 'synced'
                    ? existing.plateDueDate
                    : vehicleJson['plate_due_date'] as String?,
              ),
              insuranceDueDate: Value(existing?.insuranceDueDate),
              emissionDueDate: Value(existing?.emissionDueDate),
              simDueDate: Value(existing?.simDueDate),
              lastServiceDate: Value(existing?.lastServiceDate),
              lastTotalCost: Value(existing?.lastTotalCost ?? 0),
              logCount: Value(existing?.logCount ?? 0),
              createdAt: Value(
                DateTime.tryParse('${vehicleJson['created_at'] ?? ''}') ??
                    existing?.createdAt,
              ),
              updatedAt: Value(
                DateTime.tryParse('${vehicleJson['updated_at'] ?? ''}') ?? now,
              ),
              syncStatus: Value(
                existing != null && existing.syncStatus != 'synced'
                    ? existing.syncStatus
                    : 'synced',
              ),
              deletedAt: const Value(null),
            ),
          );
      final seen = <String>{};
      for (final part in parts) {
        seen.add(part.ruleId);
        final local = await (_db.select(
          _db.maintenanceRules,
        )..where((row) => row.id.equals(part.ruleId))).getSingleOrNull();
        if (local != null &&
            (local.syncStatus != 'synced' || local.deletedAt != null)) {
          continue;
        }
        await _db
            .into(_db.maintenanceRules)
            .insertOnConflictUpdate(
              MaintenanceRulesCompanion(
                id: Value(part.ruleId),
                vehicleId: Value(vehicleId),
                partName: Value(part.partName),
                intervalKm: Value(part.rule.intervalKm),
                intervalMonths: Value(part.rule.intervalMonths),
                lastServiceOdometer: Value(part.rule.lastServiceOdometer),
                lastServiceDate: Value(part.rule.lastServiceDate),
                syncStatus: const Value('synced'),
                deletedAt: const Value(null),
              ),
            );
      }
      await (_db.update(_db.maintenanceRules)..where(
            (row) =>
                row.vehicleId.equals(vehicleId) &
                row.syncStatus.equals('synced') &
                row.deletedAt.isNull() &
                row.id.isNotIn(seen),
          ))
          .write(MaintenanceRulesCompanion(deletedAt: Value(now)));
    });
    await _cacheDocuments(vehicleId);
    return cachedParts(vehicleId);
  }

  Future<void> _cacheDocuments(String vehicleId) async {
    try {
      final data = await _api.call('vehicles.documents', {
        'vehicleId': vehicleId,
      });
      if (data is! Map) return;
      final docs = VehicleDocuments.fromJson(data.cast<String, dynamic>());
      await (_db.update(_db.vehicles)..where(
            (t) =>
                t.id.equals(vehicleId) &
                t.syncStatus.equals('synced') &
                t.deletedAt.isNull(),
          ))
          .write(
            VehiclesCompanion(
              taxDueDate: Value(docs.taxDueDate),
              plateDueDate: Value(docs.plateDueDate),
              insuranceDueDate: Value(docs.insuranceDueDate),
              emissionDueDate: Value(docs.emissionDueDate),
              simDueDate: Value(docs.simDueDate),
            ),
          );
    } on ApiException catch (error) {
      if (error.unauthorized) rethrow;
      // Documents are best-effort; keep cached values when unavailable.
    } catch (_) {
      // Ignore malformed responses and keep cached documents.
    }
  }

  @override
  Future<Vehicle> create({
    required String name,
    required String licensePlate,
    required String vehicleType,
    String? transmissionType,
    required String manufactureYear,
    required String currentOdometer,
  }) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty) throw ApiException('Nama kendaraan wajib diisi');
    if (cleanName.length > 100) {
      throw ApiException('Nama kendaraan maksimal 100 karakter');
    }
    final cleanPlate = licensePlate.trim();
    if (cleanPlate.isEmpty) throw ApiException('Plat nomor wajib diisi');
    if (cleanPlate.length > 20) {
      throw ApiException('Plat nomor maksimal 20 karakter');
    }
    if (vehicleType != 'motorcycle' && vehicleType != 'car') {
      throw ApiException('Jenis kendaraan harus motorcycle atau car');
    }
    final transmissionRaw = (transmissionType ?? '').trim();
    final transmission = transmissionRaw.isEmpty ? 'matic' : transmissionRaw;
    if (transmission != 'matic' && transmission != 'manual') {
      throw ApiException('Transmisi tidak valid');
    }
    int? year;
    if (manufactureYear.trim().isNotEmpty) {
      year = int.tryParse(manufactureYear.trim());
      if (year == null || year < 1900 || year > 2100) {
        throw ApiException('Tahun tidak valid');
      }
    }
    final odoText = currentOdometer.trim();
    int odo = 0;
    if (odoText.isNotEmpty) {
      final normalized = odoText.replaceAll('.', '').replaceAll(',', '.');
      final value = num.tryParse(normalized);
      if (value == null || value != value.roundToDouble()) {
        throw ApiException('Odometer harus bilangan bulat');
      }
      if (value < 0) throw ApiException('Odometer tidak boleh negatif');
      odo = value.toInt();
    }

    final id = const Uuid().v4();
    final now = DateTime.now();
    final today = now.toUtc().toIso8601String().substring(0, 10);
    final rules = getStandardRules(vehicleType, transmission);
    await _db.transaction(() async {
      await _db
          .into(_db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: id,
              name: cleanName,
              licensePlate: cleanPlate,
              vehicleType: Value(vehicleType),
              transmissionType: Value(transmission),
              manufactureYear: Value(year),
              currentOdometer: Value(odo),
              estimatedOdometer: const Value(null),
              createdAt: Value(now),
              updatedAt: Value(now),
              syncStatus: const Value('pending'),
            ),
          );
      for (final rule in rules) {
        await _db
            .into(_db.maintenanceRules)
            .insert(
              MaintenanceRulesCompanion.insert(
                id: const Uuid().v4(),
                vehicleId: id,
                partName: rule.partName,
                intervalKm: Value(rule.intervalKm),
                intervalMonths: Value(rule.intervalMonths),
                lastServiceOdometer: Value(odo),
                lastServiceDate: Value(today),
              ),
            );
      }
      await _sync.enqueue(
        entityType: 'vehicle',
        entityId: id,
        operation: 'vehicles.create',
        payload: {
          'name': cleanName,
          'license_plate': cleanPlate,
          'vehicle_type': vehicleType,
          'transmission_type': transmission,
          'manufacture_year': year?.toString() ?? '',
          'current_odometer': odo.toString(),
        },
      );
    });
    await _syncBestEffort();
    return Vehicle(
      id: id,
      name: cleanName,
      licensePlate: cleanPlate,
      vehicleType: vehicleType,
      transmissionType: transmission,
      manufactureYear: year,
      currentOdometer: odo,
      estimatedOdometer: null,
      taxDueDate: null,
      plateDueDate: null,
      lastServiceDate: null,
      lastTotalCost: 0,
      logCount: 0,
    );
  }

  @override
  Future<Vehicle> updateOdometer({
    required String vehicleId,
    required String odometer,
    bool confirmSpike = false,
  }) async {
    final parsed = int.tryParse(odometer.trim());
    if (parsed == null || parsed < 0) {
      throw ApiException('Odometer harus bilangan bulat positif');
    }
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null || vehicle.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    if (parsed < vehicle.currentOdometer) {
      throw ApiException(
        'Odometer tidak boleh lebih kecil dari ${vehicle.currentOdometer} km',
      );
    }
    if (!confirmSpike) {
      final dates = <String>[];
      final updatedDate = vehicle.updatedAt?.toUtc().toIso8601String();
      if (updatedDate != null && updatedDate.length >= 10) {
        dates.add(updatedDate.substring(0, 10));
      }
      final log =
          await (_db.select(_db.maintenanceLogs)
                ..where(
                  (row) =>
                      row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
                )
                ..orderBy([(row) => OrderingTerm.desc(row.serviceDate)])
                ..limit(1))
              .getSingleOrNull();
      if (log != null) dates.add(log.serviceDate);
      final fuel =
          await (_db.select(_db.fuelLogs)
                ..where(
                  (row) =>
                      row.vehicleId.equals(vehicleId) & row.deletedAt.isNull(),
                )
                ..orderBy([(row) => OrderingTerm.desc(row.logDate)])
                ..limit(1))
              .getSingleOrNull();
      if (fuel != null) dates.add(fuel.logDate);
      dates.sort();
      final latestDate = dates.isEmpty ? null : dates.last;
      var days = 1;
      if (latestDate != null) {
        final latest = DateTime.tryParse('${latestDate}T00:00:00Z');
        final today = DateTime.now().toUtc();
        if (latest != null) {
          final todayDay = DateTime.utc(today.year, today.month, today.day);
          final computed =
              ((todayDay.difference(latest).inMilliseconds) / 86400000).round();
          if (computed > days) days = computed;
        }
      }
      final delta = parsed - vehicle.currentOdometer;
      if (delta > days * 1000) {
        throw ApiException(
          'Kenaikan ${_formatKm(delta)} km dalam $days hari melebihi '
          '1.000 km/hari. Konfirmasi untuk tetap menyimpan.',
          requiresConfirmation: true,
        );
      }
    }
    final now = DateTime.now();
    await _db.transaction(() async {
      await (_db.update(
        _db.vehicles,
      )..where((row) => row.id.equals(vehicleId))).write(
        VehiclesCompanion(
          currentOdometer: Value(parsed),
          estimatedOdometer: const Value(null),
          updatedAt: Value(now),
          syncStatus: const Value('pending'),
        ),
      );
      await _sync.enqueue(
        entityType: 'vehicle',
        entityId: vehicleId,
        operation: 'vehicles.updateOdometer',
        payload: {
          'vehicleId': vehicleId,
          'odometer': parsed,
          'confirmSpike': true,
        },
      );
    });
    await _syncBestEffort();
    final updated = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingle();
    return _toVehicle(updated);
  }

  @override
  Future<Vehicle> correctOdometer({
    required String vehicleId,
    required String correctedOdometer,
    required String reason,
  }) async {
    final parsed = int.tryParse(correctedOdometer.trim());
    if (parsed == null) {
      throw ApiException('Odometer harus bilangan bulat');
    }
    final check = validateOdometerCorrection(
      correctedOdometer: parsed,
      reason: reason,
    );
    if (!check.ok) throw ApiException(check.error!);
    final row = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    final now = DateTime.now();
    await _db.transaction(() async {
      await (_db.update(
        _db.vehicles,
      )..where((t) => t.id.equals(vehicleId))).write(
        VehiclesCompanion(
          currentOdometer: Value(check.correctedOdometer),
          estimatedOdometer: const Value(null),
          updatedAt: Value(now),
          syncStatus: const Value('pending'),
        ),
      );
      await _sync.enqueue(
        entityType: 'vehicle',
        entityId: vehicleId,
        operation: 'vehicles.correctOdometer',
        payload: {
          'vehicleId': vehicleId,
          'correctedOdometer': check.correctedOdometer,
          'reason': check.reason,
        },
      );
    });
    await _syncBestEffort();
    final updated = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingle();
    return _toVehicle(updated);
  }

  @override
  Future<VehicleDocuments> cachedDocuments(String vehicleId) async {
    final row = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    return _documentsOf(row);
  }

  @override
  Future<VehicleDocuments> refreshDocuments(String vehicleId) async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached documents; queue retries on the next refresh.
    }
    final local = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (local == null || local.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    if (local.syncStatus != 'synced') return _documentsOf(local);
    final data = await _api.call('vehicles.documents', {
      'vehicleId': vehicleId,
    });
    final map = data is Map ? data.cast<String, dynamic>() : null;
    if (map == null) throw ApiException('Data dokumen tidak valid');
    final docs = VehicleDocuments.fromJson(map);
    await (_db.update(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).write(
      VehiclesCompanion(
        taxDueDate: Value(docs.taxDueDate),
        plateDueDate: Value(docs.plateDueDate),
        insuranceDueDate: Value(docs.insuranceDueDate),
        emissionDueDate: Value(docs.emissionDueDate),
        simDueDate: Value(docs.simDueDate),
      ),
    );
    return docs;
  }

  @override
  Future<VehicleDocuments> updateDocuments({
    required String vehicleId,
    required VehicleDocuments documents,
  }) async {
    final docs = VehicleDocuments(
      taxDueDate: _cleanDocumentDate(documents.taxDueDate, 'Tanggal pajak'),
      plateDueDate: _cleanDocumentDate(documents.plateDueDate, 'Tanggal plat'),
      insuranceDueDate: _cleanDocumentDate(
        documents.insuranceDueDate,
        'Tanggal asuransi',
      ),
      emissionDueDate: _cleanDocumentDate(
        documents.emissionDueDate,
        'Tanggal uji emisi',
      ),
      simDueDate: _cleanDocumentDate(documents.simDueDate, 'Tanggal SIM'),
    );
    final row = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    final previous = _documentsOf(row);
    await _db.transaction(() async {
      await (_db.update(
        _db.vehicles,
      )..where((t) => t.id.equals(vehicleId))).write(
        VehiclesCompanion(
          taxDueDate: Value(docs.taxDueDate),
          plateDueDate: Value(docs.plateDueDate),
          insuranceDueDate: Value(docs.insuranceDueDate),
          emissionDueDate: Value(docs.emissionDueDate),
          simDueDate: Value(docs.simDueDate),
          syncStatus: const Value('pending'),
        ),
      );
      await _sync.enqueue(
        entityType: 'vehicle',
        entityId: vehicleId,
        operation: 'vehicles.updateDocuments',
        payload: {
          'vehicleId': vehicleId,
          ...docs.toJson(),
          '_previous': previous.toJson(),
        },
      );
    });
    await _syncBestEffort();
    return docs;
  }

  VehicleDocuments _documentsOf(VehicleRow row) => VehicleDocuments(
    taxDueDate: row.taxDueDate,
    plateDueDate: row.plateDueDate,
    insuranceDueDate: row.insuranceDueDate,
    emissionDueDate: row.emissionDueDate,
    simDueDate: row.simDueDate,
  );

  String? _cleanDocumentDate(String? raw, String label) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) return null;
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(text) ||
        DateTime.tryParse('${text}T00:00:00Z') == null) {
      throw ApiException('$label tidak valid');
    }
    return text;
  }

  @override
  Future<VehicleSpec?> cachedSpec(String vehicleId) async {
    final row = await (_db.select(
      _db.vehicleSpecs,
    )..where((t) => t.vehicleId.equals(vehicleId))).getSingleOrNull();
    return row == null ? null : _specOf(row);
  }

  @override
  Future<VehicleSpec?> refreshSpec(String vehicleId) async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached spec; queue retries on the next refresh.
    }
    final local = await (_db.select(
      _db.vehicleSpecs,
    )..where((t) => t.vehicleId.equals(vehicleId))).getSingleOrNull();
    if (local != null && local.syncStatus != 'synced') return _specOf(local);
    final data = await _api.call('specs.get', {'vehicleId': vehicleId});
    if (data == null) {
      if (local != null) {
        await (_db.delete(
          _db.vehicleSpecs,
        )..where((t) => t.vehicleId.equals(vehicleId))).go();
      }
      return null;
    }
    if (data is! Map) throw ApiException('Data spesifikasi tidak valid');
    final spec = VehicleSpec.fromJson(data.cast<String, dynamic>());
    await (_db
        .into(_db.vehicleSpecs)
        .insertOnConflictUpdate(
          VehicleSpecsCompanion(
            vehicleId: Value(vehicleId),
            engineOilSpec: Value(spec.engineOilSpec),
            transmissionOilSpec: Value(spec.transmissionOilSpec),
            sparkPlugCode: Value(spec.sparkPlugCode),
            frontTireSize: Value(spec.frontTireSize),
            rearTireSize: Value(spec.rearTireSize),
            batteryType: Value(spec.batteryType),
            coolantCapacity: Value(spec.coolantCapacity),
            notes: Value(spec.notes),
            updatedAt: Value(DateTime.now()),
            syncStatus: const Value('synced'),
          ),
        ));
    return spec;
  }

  @override
  Future<VehicleSpec> updateSpec({
    required String vehicleId,
    required VehicleSpec spec,
  }) async {
    final cleaned = VehicleSpec(
      engineOilSpec: _cleanSpecText(spec.engineOilSpec, 100, 'Spesifikasi oli'),
      transmissionOilSpec: _cleanSpecText(
        spec.transmissionOilSpec,
        100,
        'Oli transmisi',
      ),
      sparkPlugCode: _cleanSpecText(spec.sparkPlugCode, 50, 'Kode busi'),
      frontTireSize: _cleanSpecText(spec.frontTireSize, 50, 'Ban depan'),
      rearTireSize: _cleanSpecText(spec.rearTireSize, 50, 'Ban belakang'),
      batteryType: _cleanSpecText(spec.batteryType, 50, 'Tipe aki'),
      coolantCapacity: _cleanSpecText(spec.coolantCapacity, 50, 'Coolant'),
      notes: _cleanSpecText(spec.notes, 2000, 'Catatan'),
    );
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null || vehicle.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    final local = await (_db.select(
      _db.vehicleSpecs,
    )..where((t) => t.vehicleId.equals(vehicleId))).getSingleOrNull();
    final previous = local == null ? null : _specOf(local).toJson();
    await _db.transaction(() async {
      await _db
          .into(_db.vehicleSpecs)
          .insertOnConflictUpdate(
            VehicleSpecsCompanion(
              vehicleId: Value(vehicleId),
              engineOilSpec: Value(cleaned.engineOilSpec),
              transmissionOilSpec: Value(cleaned.transmissionOilSpec),
              sparkPlugCode: Value(cleaned.sparkPlugCode),
              frontTireSize: Value(cleaned.frontTireSize),
              rearTireSize: Value(cleaned.rearTireSize),
              batteryType: Value(cleaned.batteryType),
              coolantCapacity: Value(cleaned.coolantCapacity),
              notes: Value(cleaned.notes),
              updatedAt: Value(DateTime.now()),
              syncStatus: const Value('pending'),
            ),
          );
      await _sync.enqueue(
        entityType: 'vehicle',
        entityId: vehicleId,
        operation: 'specs.upsert',
        payload: {
          'vehicleId': vehicleId,
          ...cleaned.toJson(),
          '_previous': previous,
        },
      );
    });
    await _syncBestEffort();
    return cleaned;
  }

  VehicleSpec _specOf(VehicleSpecRow row) => VehicleSpec(
    engineOilSpec: row.engineOilSpec,
    transmissionOilSpec: row.transmissionOilSpec,
    sparkPlugCode: row.sparkPlugCode,
    frontTireSize: row.frontTireSize,
    rearTireSize: row.rearTireSize,
    batteryType: row.batteryType,
    coolantCapacity: row.coolantCapacity,
    notes: row.notes,
  );

  String? _cleanSpecText(String? raw, int max, String label) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) return null;
    if (text.length > max) throw ApiException('$label maksimal $max karakter');
    return text;
  }

  @override
  Future<List<TrustedWorkshop>> cachedWorkshops(String vehicleId) async {
    final rows =
        await (_db.select(_db.trustedWorkshops)
              ..where(
                (t) => t.vehicleId.equals(vehicleId) & t.deletedAt.isNull(),
              )
              ..orderBy([
                (t) => OrderingTerm.desc(t.rating),
                (t) => OrderingTerm.desc(t.createdAt),
              ]))
            .get();
    return rows.map(_workshopOf).toList();
  }

  @override
  Future<List<TrustedWorkshop>> refreshWorkshops(String vehicleId) async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached workshops; queue retries on the next refresh.
    }
    final data = await _api.call('workshops.list', {'vehicleId': vehicleId});
    final items = ((data as List?) ?? const [])
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .toList();
    await _db.transaction(() async {
      final now = DateTime.now();
      final seen = <String>{};
      for (final json in items) {
        final workshop = TrustedWorkshop.fromJson(json);
        if (workshop.id.isEmpty) continue;
        seen.add(workshop.id);
        final local = await (_db.select(
          _db.trustedWorkshops,
        )..where((t) => t.id.equals(workshop.id))).getSingleOrNull();
        if (local != null &&
            (local.syncStatus != 'synced' || local.deletedAt != null)) {
          continue;
        }
        await _db
            .into(_db.trustedWorkshops)
            .insertOnConflictUpdate(
              TrustedWorkshopsCompanion(
                id: Value(workshop.id),
                vehicleId: Value(vehicleId),
                name: Value(workshop.name),
                specialty: Value(workshop.specialty),
                addressOrMapsUrl: Value(workshop.addressOrMapsUrl),
                phoneNumber: Value(workshop.phoneNumber),
                rating: Value(workshop.rating),
                notes: Value(workshop.notes),
                createdAt: Value(workshop.createdAt),
                syncStatus: const Value('synced'),
                deletedAt: const Value(null),
              ),
            );
      }
      await (_db.update(_db.trustedWorkshops)..where(
            (t) =>
                t.vehicleId.equals(vehicleId) &
                t.syncStatus.equals('synced') &
                t.deletedAt.isNull() &
                t.id.isNotIn(seen),
          ))
          .write(TrustedWorkshopsCompanion(deletedAt: Value(now)));
    });
    return cachedWorkshops(vehicleId);
  }

  @override
  Future<TrustedWorkshop> createWorkshop({
    required String vehicleId,
    required String name,
    String? specialty,
    String? addressOrMapsUrl,
    String? phoneNumber,
    int rating = 5,
    String? notes,
  }) async {
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null || vehicle.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    final cleaned = _cleanWorkshop(
      name: name,
      specialty: specialty,
      addressOrMapsUrl: addressOrMapsUrl,
      phoneNumber: phoneNumber,
      rating: rating,
      notes: notes,
    );
    final workshop = TrustedWorkshop(
      id: const Uuid().v4(),
      vehicleId: vehicleId,
      name: cleaned.name,
      specialty: cleaned.specialty,
      addressOrMapsUrl: cleaned.addressOrMapsUrl,
      phoneNumber: cleaned.phoneNumber,
      rating: cleaned.rating,
      notes: cleaned.notes,
      createdAt: DateTime.now(),
      syncStatus: 'pending',
    );
    await _db.transaction(() async {
      await _db
          .into(_db.trustedWorkshops)
          .insert(
            TrustedWorkshopsCompanion.insert(
              id: workshop.id,
              vehicleId: vehicleId,
              name: workshop.name,
              specialty: Value(workshop.specialty),
              addressOrMapsUrl: Value(workshop.addressOrMapsUrl),
              phoneNumber: Value(workshop.phoneNumber),
              rating: Value(workshop.rating),
              notes: Value(workshop.notes),
              createdAt: Value(workshop.createdAt),
              syncStatus: const Value('pending'),
            ),
          );
      await _sync.enqueue(
        entityType: 'workshop',
        entityId: workshop.id,
        operation: 'workshops.create',
        payload: {
          'vehicleId': vehicleId,
          'name': workshop.name,
          'specialty': workshop.specialty,
          'addressOrMapsUrl': workshop.addressOrMapsUrl,
          'phoneNumber': workshop.phoneNumber,
          'rating': workshop.rating,
          'notes': workshop.notes,
        },
      );
    });
    await _syncBestEffort();
    return workshop;
  }

  @override
  Future<TrustedWorkshop> updateWorkshop({
    required String workshopId,
    required String vehicleId,
    required String name,
    String? specialty,
    String? addressOrMapsUrl,
    String? phoneNumber,
    int rating = 5,
    String? notes,
  }) async {
    final cleaned = _cleanWorkshop(
      name: name,
      specialty: specialty,
      addressOrMapsUrl: addressOrMapsUrl,
      phoneNumber: phoneNumber,
      rating: rating,
      notes: notes,
    );
    final row =
        await (_db.select(_db.trustedWorkshops)..where(
              (t) => t.id.equals(workshopId) & t.vehicleId.equals(vehicleId),
            ))
            .getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Bengkel tidak ditemukan');
    }
    final previous = _workshopOf(row).toJson();
    final updated = TrustedWorkshop(
      id: workshopId,
      vehicleId: vehicleId,
      name: cleaned.name,
      specialty: cleaned.specialty,
      addressOrMapsUrl: cleaned.addressOrMapsUrl,
      phoneNumber: cleaned.phoneNumber,
      rating: cleaned.rating,
      notes: cleaned.notes,
      createdAt: row.createdAt,
      syncStatus: 'pending',
    );
    await _db.transaction(() async {
      await (_db.update(
        _db.trustedWorkshops,
      )..where((t) => t.id.equals(workshopId))).write(
        TrustedWorkshopsCompanion(
          name: Value(updated.name),
          specialty: Value(updated.specialty),
          addressOrMapsUrl: Value(updated.addressOrMapsUrl),
          phoneNumber: Value(updated.phoneNumber),
          rating: Value(updated.rating),
          notes: Value(updated.notes),
          syncStatus: const Value('pending'),
        ),
      );
      await _sync.enqueue(
        entityType: 'workshop',
        entityId: workshopId,
        operation: 'workshops.update',
        payload: {
          'workshopId': workshopId,
          'vehicleId': vehicleId,
          'name': updated.name,
          'specialty': updated.specialty,
          'addressOrMapsUrl': updated.addressOrMapsUrl,
          'phoneNumber': updated.phoneNumber,
          'rating': updated.rating,
          'notes': updated.notes,
          '_previous': previous,
        },
      );
    });
    await _syncBestEffort();
    return updated;
  }

  @override
  Future<void> deleteWorkshop({
    required String workshopId,
    required String vehicleId,
  }) async {
    final row =
        await (_db.select(_db.trustedWorkshops)..where(
              (t) => t.id.equals(workshopId) & t.vehicleId.equals(vehicleId),
            ))
            .getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Bengkel tidak ditemukan');
    }
    final queued = await _db.select(_db.syncQueue).get();
    var neverSynced = false;
    for (final item in queued) {
      if (item.entityId == workshopId && item.operation == 'workshops.create') {
        neverSynced = true;
        break;
      }
    }
    await _db.transaction(() async {
      if (neverSynced) {
        for (final item in queued) {
          if (item.entityId == workshopId) {
            await (_db.delete(
              _db.syncQueue,
            )..where((q) => q.id.equals(item.id))).go();
            continue;
          }
          final raw = item.payload;
          if (raw == null || raw.isEmpty) continue;
          try {
            final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
            if (payload['workshopId'] == workshopId) {
              await (_db.delete(
                _db.syncQueue,
              )..where((q) => q.id.equals(item.id))).go();
            }
          } catch (_) {
            // Ignore malformed queue payloads.
          }
        }
        await (_db.delete(
          _db.trustedWorkshops,
        )..where((t) => t.id.equals(workshopId))).go();
      } else {
        await (_db.update(
          _db.trustedWorkshops,
        )..where((t) => t.id.equals(workshopId))).write(
          TrustedWorkshopsCompanion(
            deletedAt: Value(DateTime.now()),
            syncStatus: const Value('pending'),
          ),
        );
        await _sync.enqueue(
          entityType: 'workshop',
          entityId: workshopId,
          operation: 'workshops.delete',
          payload: {'workshopId': workshopId, 'vehicleId': vehicleId},
        );
      }
    });
    await _syncBestEffort();
  }

  TrustedWorkshop _workshopOf(TrustedWorkshopRow row) => TrustedWorkshop(
    id: row.id,
    vehicleId: row.vehicleId,
    name: row.name,
    specialty: row.specialty,
    addressOrMapsUrl: row.addressOrMapsUrl,
    phoneNumber: row.phoneNumber,
    rating: row.rating,
    notes: row.notes,
    createdAt: row.createdAt,
    syncStatus: row.syncStatus,
  );

  TrustedWorkshop _cleanWorkshop({
    required String name,
    String? specialty,
    String? addressOrMapsUrl,
    String? phoneNumber,
    required int rating,
    String? notes,
  }) {
    final cleanName = name.trim();
    if (cleanName.isEmpty) {
      throw ApiException('Nama bengkel wajib diisi');
    }
    if (cleanName.length > 150) {
      throw ApiException('Nama bengkel maksimal 150 karakter');
    }
    if (rating < 1 || rating > 5) {
      throw ApiException('Rating harus 1 sampai 5');
    }
    return TrustedWorkshop(
      id: '',
      vehicleId: '',
      name: cleanName,
      specialty: _cleanSpecText(specialty, 100, 'Spesialisasi'),
      addressOrMapsUrl: _cleanSpecText(addressOrMapsUrl, 2000, 'Alamat/link'),
      phoneNumber: _cleanSpecText(phoneNumber, 30, 'Nomor telepon'),
      rating: rating,
      notes: _cleanSpecText(notes, 2000, 'Catatan'),
    );
  }

  @override
  Future<List<VehicleComplaint>> cachedComplaints(
    String vehicleId, {
    bool includeResolved = false,
  }) async {
    final rows =
        await (_db.select(_db.vehicleComplaints)
              ..where(
                (t) =>
                    t.vehicleId.equals(vehicleId) &
                    t.deletedAt.isNull() &
                    (includeResolved
                        ? const CustomExpression<bool>('1 = 1')
                        : t.isResolved.equals(false)),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .get();
    return rows.map(_complaintOf).toList();
  }

  @override
  Future<List<VehicleComplaint>> refreshComplaints(
    String vehicleId, {
    bool includeResolved = false,
  }) async {
    try {
      await _sync.process();
    } catch (_) {
      // Keep cached complaints; queue retries on the next refresh.
    }
    final data = await _api.call('complaints.list', {
      'vehicleId': vehicleId,
      'includeResolved': true,
    });
    final items = ((data as List?) ?? const [])
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .toList();
    await _db.transaction(() async {
      final now = DateTime.now();
      final seen = <String>{};
      for (final json in items) {
        final complaint = VehicleComplaint.fromJson(json);
        if (complaint.id.isEmpty) continue;
        seen.add(complaint.id);
        final local = await (_db.select(
          _db.vehicleComplaints,
        )..where((t) => t.id.equals(complaint.id))).getSingleOrNull();
        if (local != null &&
            (local.syncStatus != 'synced' || local.deletedAt != null)) {
          continue;
        }
        await _db
            .into(_db.vehicleComplaints)
            .insertOnConflictUpdate(
              VehicleComplaintsCompanion(
                id: Value(complaint.id),
                vehicleId: Value(vehicleId),
                title: Value(complaint.title),
                symptomCategory: Value(complaint.symptomCategory),
                severity: Value(complaint.severity),
                isResolved: Value(complaint.isResolved),
                resolvedAt: Value(complaint.resolvedAt),
                resolvedLogId: Value(complaint.resolvedLogId),
                createdAt: Value(complaint.createdAt),
                syncStatus: const Value('synced'),
                deletedAt: const Value(null),
              ),
            );
      }
      await (_db.update(_db.vehicleComplaints)..where(
            (t) =>
                t.vehicleId.equals(vehicleId) &
                t.syncStatus.equals('synced') &
                t.deletedAt.isNull() &
                t.id.isNotIn(seen),
          ))
          .write(VehicleComplaintsCompanion(deletedAt: Value(now)));
    });
    return cachedComplaints(vehicleId, includeResolved: includeResolved);
  }

  @override
  Future<VehicleComplaint> createComplaint({
    required String vehicleId,
    required String title,
    String symptomCategory = 'other',
    String severity = 'medium',
  }) async {
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((t) => t.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null || vehicle.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    final cleanTitle = _cleanComplaintTitle(title);
    _checkComplaintCategory(symptomCategory);
    _checkComplaintSeverity(severity);
    final complaint = VehicleComplaint(
      id: const Uuid().v4(),
      vehicleId: vehicleId,
      title: cleanTitle,
      symptomCategory: symptomCategory,
      severity: severity,
      createdAt: DateTime.now(),
      syncStatus: 'pending',
    );
    await _db.transaction(() async {
      await _db
          .into(_db.vehicleComplaints)
          .insert(
            VehicleComplaintsCompanion.insert(
              id: complaint.id,
              vehicleId: vehicleId,
              title: complaint.title,
              symptomCategory: Value(complaint.symptomCategory),
              severity: Value(complaint.severity),
              isResolved: const Value(false),
              createdAt: Value(complaint.createdAt),
              syncStatus: const Value('pending'),
            ),
          );
      await _sync.enqueue(
        entityType: 'complaint',
        entityId: complaint.id,
        operation: 'complaints.create',
        payload: {
          'vehicleId': vehicleId,
          'title': complaint.title,
          'symptomCategory': complaint.symptomCategory,
          'severity': complaint.severity,
        },
      );
    });
    await _syncBestEffort();
    return complaint;
  }

  @override
  Future<VehicleComplaint> resolveComplaint({
    required String complaintId,
    required String vehicleId,
    required bool resolved,
    String? resolvedLogId,
  }) async {
    final row =
        await (_db.select(_db.vehicleComplaints)..where(
              (t) => t.id.equals(complaintId) & t.vehicleId.equals(vehicleId),
            ))
            .getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Keluhan tidak ditemukan');
    }
    final previous = _complaintOf(row).toJson();
    final now = DateTime.now();
    final logId = resolved ? resolvedLogId : null;
    await _db.transaction(() async {
      await (_db.update(
        _db.vehicleComplaints,
      )..where((t) => t.id.equals(complaintId))).write(
        VehicleComplaintsCompanion(
          isResolved: Value(resolved),
          resolvedAt: Value(resolved ? now : null),
          resolvedLogId: Value(logId),
          syncStatus: const Value('pending'),
        ),
      );
      await _sync.enqueue(
        entityType: 'complaint',
        entityId: complaintId,
        operation: 'complaints.resolve',
        payload: {
          'complaintId': complaintId,
          'vehicleId': vehicleId,
          'resolved': resolved,
          'resolvedLogId': logId,
          '_previous': previous,
        },
      );
    });
    await _syncBestEffort();
    final updated = await (_db.select(
      _db.vehicleComplaints,
    )..where((t) => t.id.equals(complaintId))).getSingle();
    return _complaintOf(updated);
  }

  @override
  Future<void> deleteComplaint({
    required String complaintId,
    required String vehicleId,
  }) async {
    final row =
        await (_db.select(_db.vehicleComplaints)..where(
              (t) => t.id.equals(complaintId) & t.vehicleId.equals(vehicleId),
            ))
            .getSingleOrNull();
    if (row == null || row.deletedAt != null) {
      throw ApiException('Keluhan tidak ditemukan');
    }
    final queued = await _db.select(_db.syncQueue).get();
    var neverSynced = false;
    for (final item in queued) {
      if (item.entityId == complaintId &&
          item.operation == 'complaints.create') {
        neverSynced = true;
        break;
      }
    }
    await _db.transaction(() async {
      if (neverSynced) {
        for (final item in queued) {
          if (item.entityId == complaintId) {
            await (_db.delete(
              _db.syncQueue,
            )..where((q) => q.id.equals(item.id))).go();
            continue;
          }
          final raw = item.payload;
          if (raw == null || raw.isEmpty) continue;
          try {
            final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
            if (payload['complaintId'] == complaintId) {
              await (_db.delete(
                _db.syncQueue,
              )..where((q) => q.id.equals(item.id))).go();
            }
          } catch (_) {
            // Ignore malformed queue payloads.
          }
        }
        await (_db.delete(
          _db.vehicleComplaints,
        )..where((t) => t.id.equals(complaintId))).go();
      } else {
        await (_db.update(
          _db.vehicleComplaints,
        )..where((t) => t.id.equals(complaintId))).write(
          VehicleComplaintsCompanion(
            deletedAt: Value(DateTime.now()),
            syncStatus: const Value('pending'),
          ),
        );
        await _sync.enqueue(
          entityType: 'complaint',
          entityId: complaintId,
          operation: 'complaints.delete',
          payload: {'complaintId': complaintId, 'vehicleId': vehicleId},
        );
      }
    });
    await _syncBestEffort();
  }

  VehicleComplaint _complaintOf(VehicleComplaintRow row) => VehicleComplaint(
    id: row.id,
    vehicleId: row.vehicleId,
    title: row.title,
    symptomCategory: row.symptomCategory,
    severity: row.severity,
    isResolved: row.isResolved,
    resolvedAt: row.resolvedAt,
    resolvedLogId: row.resolvedLogId,
    createdAt: row.createdAt,
    syncStatus: row.syncStatus,
  );

  String _cleanComplaintTitle(String title) {
    final clean = title.trim();
    if (clean.isEmpty) throw ApiException('Judul keluhan wajib diisi');
    if (clean.length > 150) {
      throw ApiException('Judul keluhan maksimal 150 karakter');
    }
    return clean;
  }

  void _checkComplaintCategory(String category) {
    const allowed = {
      'engine',
      'cvt_transmission',
      'braking',
      'electrical',
      'handling',
      'other',
    };
    if (!allowed.contains(category)) {
      throw ApiException('Kategori keluhan tidak valid');
    }
  }

  void _checkComplaintSeverity(String severity) {
    const allowed = {'low', 'medium', 'high'};
    if (!allowed.contains(severity)) {
      throw ApiException('Tingkat keluhan tidak valid');
    }
  }

  @override
  Future<void> delete(String vehicleId) async {
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null || vehicle.deletedAt != null) {
      throw ApiException('Kendaraan tidak ditemukan');
    }
    final queued = await _db.select(_db.syncQueue).get();
    var neverSynced = false;
    for (final row in queued) {
      if (row.entityId == vehicleId && row.operation == 'vehicles.create') {
        neverSynced = true;
        break;
      }
    }
    await _db.transaction(() async {
      if (neverSynced) {
        for (final row in queued) {
          if (row.entityId == vehicleId) {
            await (_db.delete(
              _db.syncQueue,
            )..where((q) => q.id.equals(row.id))).go();
            continue;
          }
          final raw = row.payload;
          if (raw == null || raw.isEmpty) continue;
          try {
            final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
            if (payload['vehicleId'] == vehicleId) {
              await (_db.delete(
                _db.syncQueue,
              )..where((q) => q.id.equals(row.id))).go();
            }
          } catch (_) {
            // Ignore malformed queue payloads; leave them untouched.
          }
        }
        await (_db.delete(
          _db.vehicles,
        )..where((row) => row.id.equals(vehicleId))).go();
      } else {
        await (_db.update(
          _db.vehicles,
        )..where((row) => row.id.equals(vehicleId))).write(
          VehiclesCompanion(
            deletedAt: Value(DateTime.now()),
            syncStatus: const Value('pending'),
          ),
        );
        await _sync.enqueue(
          entityType: 'vehicle',
          entityId: vehicleId,
          operation: 'vehicles.delete',
          payload: {'vehicleId': vehicleId},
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

  VehiclesCompanion _companion(
    Vehicle vehicle,
    Map<String, dynamic> json,
    DateTime now,
  ) {
    return VehiclesCompanion(
      id: Value(vehicle.id),
      name: Value(vehicle.name),
      licensePlate: Value(vehicle.licensePlate),
      vehicleType: Value(vehicle.vehicleType),
      transmissionType: Value(vehicle.transmissionType),
      manufactureYear: Value(vehicle.manufactureYear),
      currentOdometer: Value(vehicle.currentOdometer),
      estimatedOdometer: Value(vehicle.estimatedOdometer),
      taxDueDate: Value(vehicle.taxDueDate),
      plateDueDate: Value(vehicle.plateDueDate),
      lastServiceDate: Value(vehicle.lastServiceDate),
      lastTotalCost: Value(vehicle.lastTotalCost.toDouble()),
      logCount: Value(vehicle.logCount),
      createdAt: Value(DateTime.tryParse('${json['created_at'] ?? ''}')),
      updatedAt: Value(DateTime.tryParse('${json['updated_at'] ?? ''}')),
      syncStatus: const Value('synced'),
      deletedAt: const Value(null),
    );
  }

  Vehicle _toVehicle(VehicleRow row) => Vehicle.fromJson({
    'id': row.id,
    'name': row.name,
    'license_plate': row.licensePlate,
    'vehicle_type': row.vehicleType,
    'transmission_type': row.transmissionType,
    'manufacture_year': row.manufactureYear,
    'current_odometer': row.currentOdometer,
    'estimated_odometer': row.estimatedOdometer,
    'tax_due_date': row.taxDueDate,
    'plate_due_date': row.plateDueDate,
    'insurance_due_date': row.insuranceDueDate,
    'emission_due_date': row.emissionDueDate,
    'sim_due_date': row.simDueDate,
    'last_service_date': row.lastServiceDate,
    'last_total_cost': row.lastTotalCost,
    'log_count': row.logCount,
    'sync_status': row.syncStatus,
  });
}
