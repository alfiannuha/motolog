import 'dart:convert';

import 'package:drift/drift.dart';

import '../../api.dart';
import '../../models.dart';
import '../database/app_database.dart';

/// Processes local mutations queued while offline, in insertion order.
class SyncQueueService {
  SyncQueueService(this._db, this._api);

  final AppDatabase _db;
  final Api _api;
  Future<bool>? _running;

  Future<void> enqueue({
    required String entityType,
    required String entityId,
    required String operation,
    Map<String, dynamic> payload = const {},
  }) {
    return _db
        .into(_db.syncQueue)
        .insert(
          SyncQueueCompanion.insert(
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payload: Value(jsonEncode(payload)),
          ),
        );
  }

  Future<void> cancelFor(String entityId) async {
    await (_db.delete(
      _db.syncQueue,
    )..where((row) => row.entityId.equals(entityId))).go();
  }

  /// Returns true when the queue is empty. Stops at the first failure so
  /// later mutations keep their order.
  Future<bool> process() {
    return _running ??= _process().whenComplete(() => _running = null);
  }

  Future<bool> _process() async {
    final rows = await (_db.select(
      _db.syncQueue,
    )..orderBy([(row) => OrderingTerm.asc(row.id)])).get();
    var hasConflict = false;
    for (final queued in rows) {
      // Reload because an earlier sync may have rewritten ids/payloads.
      final row = await (_db.select(
        _db.syncQueue,
      )..where((q) => q.id.equals(queued.id))).getSingleOrNull();
      if (row == null) continue;
      if (row.status == 'conflict') {
        hasConflict = true;
        continue;
      }
      try {
        final payloadRaw = row.payload;
        final payload = payloadRaw == null || payloadRaw.isEmpty
            ? <String, dynamic>{}
            : (jsonDecode(payloadRaw) as Map).cast<String, dynamic>();
        final result = await _api.call(row.operation, payload);
        await _db.transaction(() async {
          await _markSynced(row, result);
          await (_db.delete(
            _db.syncQueue,
          )..where((q) => q.id.equals(row.id))).go();
        });
      } on ApiException catch (error) {
        if (error.unauthorized || error.transient) {
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(row.id))).write(
            SyncQueueCompanion(
              attempts: Value(row.attempts + 1),
              lastError: Value(error.message),
            ),
          );
          return false;
        }
        // Server rejected the mutation: mark it as a conflict and keep
        // processing later operations so the queue does not stall.
        await (_db.update(
          _db.syncQueue,
        )..where((q) => q.id.equals(row.id))).write(
          SyncQueueCompanion(
            attempts: Value(row.attempts + 1),
            lastError: Value(error.message),
            status: const Value('conflict'),
          ),
        );
        hasConflict = true;
      } catch (error) {
        await (_db.update(
          _db.syncQueue,
        )..where((q) => q.id.equals(row.id))).write(
          SyncQueueCompanion(
            attempts: Value(row.attempts + 1),
            lastError: Value('$error'),
          ),
        );
        return false;
      }
    }
    return !hasConflict;
  }

  Future<void> retry(int id) async {
    await (_db.update(_db.syncQueue)..where((q) => q.id.equals(id))).write(
      const SyncQueueCompanion(
        status: Value('pending'),
        lastError: Value(null),
        attempts: Value(0),
      ),
    );
    await process();
  }

  Future<void> _clearComplaintLogLink(String logId) async {
    await (_db.update(_db.vehicleComplaints)
          ..where((t) => t.resolvedLogId.equals(logId)))
        .write(const VehicleComplaintsCompanion(resolvedLogId: Value(null)));
    final pendingQueue = await _db.select(_db.syncQueue).get();
    for (final queuedRow in pendingQueue) {
      final raw = queuedRow.payload;
      if (raw == null || raw.isEmpty) continue;
      try {
        final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
        if (payload['resolvedLogId'] != logId) continue;
        payload['resolvedLogId'] = null;
        await (_db.update(_db.syncQueue)
              ..where((q) => q.id.equals(queuedRow.id)))
            .write(SyncQueueCompanion(payload: Value(jsonEncode(payload))));
      } catch (_) {
        // Ignore malformed queue payloads.
      }
    }
  }

  /// Discards a rejected mutation and rolls back its local change.
  Future<void> discard(SyncQueueRow row) async {
    await _db.transaction(() async {
      await (_db.delete(_db.syncQueue)..where((q) => q.id.equals(row.id))).go();
      switch (row.operation) {
        case 'fuel.create':
          await (_db.delete(
            _db.fuelLogs,
          )..where((t) => t.id.equals(row.entityId))).go();
          final rawCreate = row.payload;
          if (rawCreate != null && rawCreate.isNotEmpty) {
            try {
              final payload = (jsonDecode(rawCreate) as Map)
                  .cast<String, dynamic>();
              final snapshot = payload['_previous'];
              if (snapshot is Map) {
                final map = snapshot.cast<String, dynamic>();
                final vehicle = map['vehicle'];
                final vehicleId = map['vehicleId'] as String?;
                if (vehicle is Map && vehicleId != null) {
                  final values = vehicle.cast<String, dynamic>();
                  await (_db.update(
                    _db.vehicles,
                  )..where((v) => v.id.equals(vehicleId))).write(
                    VehiclesCompanion(
                      currentOdometer: Value(
                        values['currentOdometer'] is num
                            ? (values['currentOdometer'] as num).toInt()
                            : 0,
                      ),
                      estimatedOdometer: Value(
                        (values['estimatedOdometer'] as num?)?.toDouble(),
                      ),
                    ),
                  );
                }
              }
            } catch (_) {
              // Still remove the created log when the payload is malformed.
            }
          }
        case 'fuel.delete':
          await (_db.update(
            _db.fuelLogs,
          )..where((t) => t.id.equals(row.entityId))).write(
            const FuelLogsCompanion(
              deletedAt: Value(null),
              syncStatus: Value('synced'),
            ),
          );
        case 'fuel.update':
          final raw = row.payload;
          Map<String, dynamic>? previous;
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final value = payload['_previous'];
              if (value is Map) previous = value.cast<String, dynamic>();
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
          if (previous != null) {
            num asNumber(Object? value) => value is num ? value : 0;
            await (_db.update(
              _db.fuelLogs,
            )..where((t) => t.id.equals(row.entityId))).write(
              FuelLogsCompanion(
                logDate: Value(previous['logDate'] as String? ?? ''),
                odometer: Value(asNumber(previous['odometer']).toInt()),
                liters: Value(asNumber(previous['liters']).toDouble()),
                pricePerLiter: Value(
                  asNumber(previous['pricePerLiter']).toDouble(),
                ),
                totalCost: Value(asNumber(previous['totalCost']).toDouble()),
                isFullTank: Value(previous['isFullTank'] == true),
                fuelType: Value(previous['fuelType'] as String?),
                notes: Value(previous['notes'] as String?),
                syncStatus: const Value('synced'),
              ),
            );
            final vehicle = previous['vehicle'];
            final vehicleId = previous['vehicleId'] as String?;
            if (vehicle is Map && vehicleId != null) {
              final values = vehicle.cast<String, dynamic>();
              await (_db.update(
                _db.vehicles,
              )..where((v) => v.id.equals(vehicleId))).write(
                VehiclesCompanion(
                  currentOdometer: Value(
                    values['currentOdometer'] is num
                        ? (values['currentOdometer'] as num).toInt()
                        : 0,
                  ),
                  estimatedOdometer: Value(
                    (values['estimatedOdometer'] as num?)?.toDouble(),
                  ),
                ),
              );
            }
          } else {
            await (_db.update(_db.fuelLogs)
                  ..where((t) => t.id.equals(row.entityId)))
                .write(const FuelLogsCompanion(syncStatus: Value('synced')));
          }
        case 'maintenance.create':
          await (_db.delete(
            _db.maintenanceLogItems,
          )..where((t) => t.logId.equals(row.entityId))).go();
          await (_db.delete(
            _db.maintenanceLogs,
          )..where((t) => t.id.equals(row.entityId))).go();
          final rawCreate = row.payload;
          if (rawCreate != null && rawCreate.isNotEmpty) {
            try {
              final payload = (jsonDecode(rawCreate) as Map)
                  .cast<String, dynamic>();
              final previous = payload['_previous'];
              if (previous is Map) {
                final snapshot = previous.cast<String, dynamic>();
                final rules = snapshot['rules'];
                if (rules is List) {
                  for (final rawRule in rules) {
                    if (rawRule is! Map) continue;
                    final rule = rawRule.cast<String, dynamic>();
                    final ruleId = rule['id'] as String?;
                    if (ruleId == null) continue;
                    final odometer = rule['lastServiceOdometer'];
                    await (_db.update(
                      _db.maintenanceRules,
                    )..where((r) => r.id.equals(ruleId))).write(
                      MaintenanceRulesCompanion(
                        lastServiceOdometer: Value(
                          odometer is num ? odometer.toInt() : null,
                        ),
                        lastServiceDate: Value(
                          rule['lastServiceDate'] as String?,
                        ),
                        syncStatus: Value(
                          rule['syncStatus'] as String? ?? 'synced',
                        ),
                      ),
                    );
                  }
                }
                final vehicle = snapshot['vehicle'];
                final vehicleId = snapshot['vehicleId'] as String?;
                if (vehicle is Map && vehicleId != null) {
                  final vehicleMap = vehicle.cast<String, dynamic>();
                  await (_db.update(
                    _db.vehicles,
                  )..where((v) => v.id.equals(vehicleId))).write(
                    VehiclesCompanion(
                      currentOdometer: Value(
                        vehicleMap['currentOdometer'] is num
                            ? (vehicleMap['currentOdometer'] as num).toInt()
                            : 0,
                      ),
                      estimatedOdometer: Value(
                        (vehicleMap['estimatedOdometer'] as num?)?.toDouble(),
                      ),
                    ),
                  );
                }
              }
            } catch (_) {
              // Still remove the created log when the payload is malformed.
            }
          }
          await _clearComplaintLogLink(row.entityId);
        case 'maintenance.update':
          final raw = row.payload;
          Map<String, dynamic>? previous;
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final value = payload['_previous'];
              if (value is Map) previous = value.cast<String, dynamic>();
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
          if (previous != null) {
            num asNumber(Object? value) => value is num ? value : 0;
            await (_db.update(
              _db.maintenanceLogs,
            )..where((t) => t.id.equals(row.entityId))).write(
              MaintenanceLogsCompanion(
                serviceDate: Value(previous['serviceDate'] as String? ?? ''),
                odometer: Value(asNumber(previous['odometer']).toInt()),
                workshopName: Value(previous['workshopName'] as String?),
                totalCost: Value(asNumber(previous['totalCost']).toDouble()),
                notes: Value(previous['notes'] as String?),
                syncStatus: const Value('synced'),
              ),
            );
            await (_db.delete(
              _db.maintenanceLogItems,
            )..where((t) => t.logId.equals(row.entityId))).go();
            final items = previous['items'];
            if (items is List) {
              for (var i = 0; i < items.length; i++) {
                final item = items[i];
                if (item is! Map) continue;
                final map = item.cast<String, dynamic>();
                await _db
                    .into(_db.maintenanceLogItems)
                    .insert(
                      MaintenanceLogItemsCompanion.insert(
                        id: map['id'] as String? ?? '${row.entityId}-$i',
                        logId: row.entityId,
                        ruleId: Value(map['ruleId'] as String?),
                        itemName: map['itemName'] as String? ?? '',
                        itemType: Value(map['itemType'] as String? ?? 'part'),
                        cost: Value(asNumber(map['cost']).toDouble()),
                      ),
                    );
              }
            }
            final rules = previous['rules'];
            if (rules is List) {
              for (final rawRule in rules) {
                if (rawRule is! Map) continue;
                final rule = rawRule.cast<String, dynamic>();
                final ruleId = rule['id'] as String?;
                if (ruleId == null) continue;
                await (_db.update(
                  _db.maintenanceRules,
                )..where((r) => r.id.equals(ruleId))).write(
                  MaintenanceRulesCompanion(
                    lastServiceOdometer: Value(
                      asNumber(rule['lastServiceOdometer']).toInt(),
                    ),
                    lastServiceDate: Value(rule['lastServiceDate'] as String?),
                  ),
                );
              }
            }
            final vehicle = previous['vehicle'];
            final vehicleId = previous['vehicleId'] as String?;
            if (vehicle is Map && vehicleId != null) {
              final snapshot = vehicle.cast<String, dynamic>();
              await (_db.update(
                _db.vehicles,
              )..where((v) => v.id.equals(vehicleId))).write(
                VehiclesCompanion(
                  currentOdometer: Value(
                    asNumber(snapshot['currentOdometer']).toInt(),
                  ),
                  estimatedOdometer: Value(
                    (snapshot['estimatedOdometer'] as num?)?.toDouble(),
                  ),
                ),
              );
            }
          } else {
            await (_db.update(
              _db.maintenanceLogs,
            )..where((t) => t.id.equals(row.entityId))).write(
              const MaintenanceLogsCompanion(syncStatus: Value('synced')),
            );
          }
        case 'maintenance.delete':
          await (_db.update(
            _db.maintenanceLogs,
          )..where((t) => t.id.equals(row.entityId))).write(
            const MaintenanceLogsCompanion(
              deletedAt: Value(null),
              syncStatus: Value('synced'),
            ),
          );
          final raw = row.payload;
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final previous = payload['_previous'];
              if (previous is Map) {
                final rules = previous['rules'];
                if (rules is List) {
                  for (final rawRule in rules) {
                    if (rawRule is! Map) continue;
                    final rule = rawRule.cast<String, dynamic>();
                    final ruleId = rule['id'] as String?;
                    if (ruleId == null) continue;
                    final odometer = rule['lastServiceOdometer'];
                    await (_db.update(
                      _db.maintenanceRules,
                    )..where((r) => r.id.equals(ruleId))).write(
                      MaintenanceRulesCompanion(
                        lastServiceOdometer: Value(
                          odometer is num ? odometer.toInt() : 0,
                        ),
                        lastServiceDate: Value(
                          rule['lastServiceDate'] as String?,
                        ),
                      ),
                    );
                  }
                }
              }
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
        case 'vehicles.create':
          final queued = await _db.select(_db.syncQueue).get();
          for (final item in queued) {
            var referencesVehicle = item.entityId == row.entityId;
            final raw = item.payload;
            if (!referencesVehicle && raw != null && raw.isNotEmpty) {
              try {
                final payload = (jsonDecode(raw) as Map)
                    .cast<String, dynamic>();
                referencesVehicle = payload['vehicleId'] == row.entityId;
              } catch (_) {
                // Ignore malformed queue payloads.
              }
            }
            if (referencesVehicle) {
              await (_db.delete(
                _db.syncQueue,
              )..where((q) => q.id.equals(item.id))).go();
            }
          }
          await (_db.delete(
            _db.vehicles,
          )..where((t) => t.id.equals(row.entityId))).go();
        case 'vehicles.updateOdometer':
          await (_db.update(_db.vehicles)
                ..where((t) => t.id.equals(row.entityId)))
              .write(const VehiclesCompanion(syncStatus: Value('synced')));
        case 'vehicles.correctOdometer':
          await (_db.update(_db.vehicles)
                ..where((t) => t.id.equals(row.entityId)))
              .write(const VehiclesCompanion(syncStatus: Value('synced')));
        case 'specs.upsert':
          final raw = row.payload;
          Map<String, dynamic>? previous;
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final value = payload['_previous'];
              if (value is Map) previous = value.cast<String, dynamic>();
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
          if (previous == null) {
            await (_db.delete(
              _db.vehicleSpecs,
            )..where((t) => t.vehicleId.equals(row.entityId))).go();
          } else {
            final spec = VehicleSpec.fromJson(previous);
            await (_db.update(
              _db.vehicleSpecs,
            )..where((t) => t.vehicleId.equals(row.entityId))).write(
              VehicleSpecsCompanion(
                engineOilSpec: Value(spec.engineOilSpec),
                transmissionOilSpec: Value(spec.transmissionOilSpec),
                sparkPlugCode: Value(spec.sparkPlugCode),
                frontTireSize: Value(spec.frontTireSize),
                rearTireSize: Value(spec.rearTireSize),
                batteryType: Value(spec.batteryType),
                coolantCapacity: Value(spec.coolantCapacity),
                notes: Value(spec.notes),
                syncStatus: const Value('synced'),
              ),
            );
          }
        case 'vehicles.updateDocuments':
          final raw = row.payload;
          Map<String, dynamic> previous = {};
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final value = payload['_previous'];
              if (value is Map) previous = value.cast<String, dynamic>();
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
          await (_db.update(
            _db.vehicles,
          )..where((t) => t.id.equals(row.entityId))).write(
            VehiclesCompanion(
              taxDueDate: Value(previous['taxDueDate'] as String?),
              plateDueDate: Value(previous['plateDueDate'] as String?),
              insuranceDueDate: Value(previous['insuranceDueDate'] as String?),
              emissionDueDate: Value(previous['emissionDueDate'] as String?),
              simDueDate: Value(previous['simDueDate'] as String?),
              syncStatus: const Value('synced'),
            ),
          );
        case 'vehicles.delete':
          await (_db.update(
            _db.vehicles,
          )..where((t) => t.id.equals(row.entityId))).write(
            const VehiclesCompanion(
              deletedAt: Value(null),
              syncStatus: Value('synced'),
            ),
          );
        case 'rules.create':
          await (_db.delete(
            _db.maintenanceRules,
          )..where((t) => t.id.equals(row.entityId))).go();
        case 'rules.update':
          final raw = row.payload;
          Map<String, dynamic>? previous;
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final value = payload['_previous'];
              if (value is Map) previous = value.cast<String, dynamic>();
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
          if (previous == null) {
            await (_db.update(
              _db.maintenanceRules,
            )..where((t) => t.id.equals(row.entityId))).write(
              const MaintenanceRulesCompanion(syncStatus: Value('synced')),
            );
          } else {
            num? asIntOrNull(Object? value) => value is num ? value : null;
            await (_db.update(
              _db.maintenanceRules,
            )..where((t) => t.id.equals(row.entityId))).write(
              MaintenanceRulesCompanion(
                partName: Value(previous['partName'] as String? ?? ''),
                intervalKm: Value(asIntOrNull(previous['intervalKm'])?.toInt()),
                intervalMonths: Value(
                  asIntOrNull(previous['intervalMonths'])?.toInt(),
                ),
                syncStatus: const Value('synced'),
              ),
            );
          }
        case 'rules.delete':
          await (_db.update(
            _db.maintenanceRules,
          )..where((t) => t.id.equals(row.entityId))).write(
            const MaintenanceRulesCompanion(
              deletedAt: Value(null),
              syncStatus: Value('synced'),
            ),
          );
        case 'workshops.create':
          await (_db.delete(
            _db.trustedWorkshops,
          )..where((t) => t.id.equals(row.entityId))).go();
        case 'workshops.update':
          final raw = row.payload;
          Map<String, dynamic>? previous;
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final value = payload['_previous'];
              if (value is Map) previous = value.cast<String, dynamic>();
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
          if (previous != null) {
            final workshop = TrustedWorkshop.fromJson(previous);
            await (_db.update(
              _db.trustedWorkshops,
            )..where((t) => t.id.equals(row.entityId))).write(
              TrustedWorkshopsCompanion(
                name: Value(workshop.name),
                specialty: Value(workshop.specialty),
                addressOrMapsUrl: Value(workshop.addressOrMapsUrl),
                phoneNumber: Value(workshop.phoneNumber),
                rating: Value(workshop.rating),
                notes: Value(workshop.notes),
                syncStatus: const Value('synced'),
              ),
            );
          } else {
            await (_db.update(
              _db.trustedWorkshops,
            )..where((t) => t.id.equals(row.entityId))).write(
              const TrustedWorkshopsCompanion(syncStatus: Value('synced')),
            );
          }
        case 'workshops.delete':
          await (_db.update(
            _db.trustedWorkshops,
          )..where((t) => t.id.equals(row.entityId))).write(
            const TrustedWorkshopsCompanion(
              deletedAt: Value(null),
              syncStatus: Value('synced'),
            ),
          );
        case 'complaints.create':
          await (_db.delete(
            _db.vehicleComplaints,
          )..where((t) => t.id.equals(row.entityId))).go();
        case 'complaints.resolve':
          final raw = row.payload;
          Map<String, dynamic>? previous;
          if (raw != null && raw.isNotEmpty) {
            try {
              final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
              final value = payload['_previous'];
              if (value is Map) previous = value.cast<String, dynamic>();
            } catch (_) {
              // Restore nothing when the stored payload is malformed.
            }
          }
          if (previous == null) {
            await (_db.update(
              _db.vehicleComplaints,
            )..where((t) => t.id.equals(row.entityId))).write(
              const VehicleComplaintsCompanion(syncStatus: Value('synced')),
            );
          } else {
            final complaint = VehicleComplaint.fromJson(previous);
            await (_db.update(
              _db.vehicleComplaints,
            )..where((t) => t.id.equals(row.entityId))).write(
              VehicleComplaintsCompanion(
                isResolved: Value(complaint.isResolved),
                resolvedAt: Value(complaint.resolvedAt),
                resolvedLogId: Value(complaint.resolvedLogId),
                syncStatus: const Value('synced'),
              ),
            );
          }
        case 'complaints.delete':
          await (_db.update(
            _db.vehicleComplaints,
          )..where((t) => t.id.equals(row.entityId))).write(
            const VehicleComplaintsCompanion(
              deletedAt: Value(null),
              syncStatus: Value('synced'),
            ),
          );
        case 'trips.save':
          await (_db.delete(
            _db.rideSessions,
          )..where((t) => t.id.equals(row.entityId))).go();
      }
    });
  }

  Future<void> _markSynced(SyncQueueRow row, dynamic result) async {
    switch (row.operation) {
      case 'fuel.create':
        // Server generates its own id; adopt it so the next refresh matches.
        final serverId = result is Map ? result['id'] as String? : null;
        await (_db.update(
          _db.fuelLogs,
        )..where((t) => t.id.equals(row.entityId))).write(
          FuelLogsCompanion(
            id: serverId == null ? const Value.absent() : Value(serverId),
            syncStatus: const Value('synced'),
          ),
        );
      case 'fuel.delete':
        await (_db.delete(_db.fuelLogs)..where(
              (t) => t.id.equals(row.entityId) & t.deletedAt.isNotNull(),
            ))
            .go();
      case 'fuel.update':
        await (_db.update(_db.fuelLogs)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(const FuelLogsCompanion(syncStatus: Value('synced')));
      case 'maintenance.create':
        final serverId = result is Map ? result['id'] as String? : null;
        if (serverId == null) {
          await (_db.update(
            _db.maintenanceLogs,
          )..where((t) => t.id.equals(row.entityId))).write(
            const MaintenanceLogsCompanion(syncStatus: Value('synced')),
          );
          return;
        }
        final followUps = await (_db.select(
          _db.syncQueue,
        )..where((q) => q.entityId.equals(row.entityId))).get();
        for (final followUp in followUps) {
          final raw = followUp.payload;
          final payload = raw == null || raw.isEmpty
              ? <String, dynamic>{}
              : (jsonDecode(raw) as Map).cast<String, dynamic>();
          if (payload.containsKey('logId')) payload['logId'] = serverId;
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(followUp.id))).write(
            SyncQueueCompanion(
              entityId: Value(serverId),
              payload: Value(jsonEncode(payload)),
            ),
          );
        }
        final allQueued = await _db.select(_db.syncQueue).get();
        for (final queued in allQueued) {
          final raw = queued.payload;
          if (raw == null || raw.isEmpty) continue;
          final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
          if (payload['resolvedLogId'] != row.entityId) continue;
          payload['resolvedLogId'] = serverId;
          await (_db.update(_db.syncQueue)
                ..where((q) => q.id.equals(queued.id)))
              .write(SyncQueueCompanion(payload: Value(jsonEncode(payload))));
        }
        await (_db.update(_db.vehicleComplaints)
              ..where((t) => t.resolvedLogId.equals(row.entityId)))
            .write(VehicleComplaintsCompanion(resolvedLogId: Value(serverId)));
        final items = await (_db.select(
          _db.maintenanceLogItems,
        )..where((t) => t.logId.equals(row.entityId))).get();
        await (_db.delete(
          _db.maintenanceLogItems,
        )..where((t) => t.logId.equals(row.entityId))).go();
        await (_db.update(
          _db.maintenanceLogs,
        )..where((t) => t.id.equals(row.entityId))).write(
          MaintenanceLogsCompanion(
            id: Value(serverId),
            syncStatus: const Value('synced'),
          ),
        );
        for (final item in items) {
          await _db
              .into(_db.maintenanceLogItems)
              .insert(
                MaintenanceLogItemsCompanion.insert(
                  id: item.id,
                  logId: serverId,
                  ruleId: Value(item.ruleId),
                  itemName: item.itemName,
                  itemType: Value(item.itemType),
                  cost: Value(item.cost),
                ),
              );
        }
      case 'maintenance.update':
        await (_db.update(_db.maintenanceLogs)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(const MaintenanceLogsCompanion(syncStatus: Value('synced')));
      case 'maintenance.delete':
        await (_db.delete(_db.maintenanceLogs)..where(
              (t) => t.id.equals(row.entityId) & t.deletedAt.isNotNull(),
            ))
            .go();
        await _clearComplaintLogLink(row.entityId);
      case 'vehicles.create':
        final serverId = result is Map ? result['id'] as String? : null;
        if (serverId == null) {
          await (_db.update(_db.vehicles)
                ..where((t) => t.id.equals(row.entityId)))
              .write(const VehiclesCompanion(syncStatus: Value('synced')));
          return;
        }
        final local = await (_db.select(
          _db.vehicles,
        )..where((t) => t.id.equals(row.entityId))).getSingleOrNull();
        if (local == null) return;
        await _db
            .into(_db.vehicles)
            .insert(
              VehiclesCompanion.insert(
                id: serverId,
                name: local.name,
                licensePlate: local.licensePlate,
                vehicleType: Value(local.vehicleType),
                transmissionType: Value(local.transmissionType),
                manufactureYear: Value(local.manufactureYear),
                currentOdometer: Value(local.currentOdometer),
                estimatedOdometer: Value(local.estimatedOdometer),
                taxDueDate: Value(local.taxDueDate),
                plateDueDate: Value(local.plateDueDate),
                insuranceDueDate: Value(local.insuranceDueDate),
                emissionDueDate: Value(local.emissionDueDate),
                simDueDate: Value(local.simDueDate),
                lastServiceDate: Value(local.lastServiceDate),
                lastTotalCost: Value(local.lastTotalCost),
                logCount: Value(local.logCount),
                createdAt: Value(local.createdAt),
                updatedAt: Value(local.updatedAt),
                syncStatus: const Value('synced'),
                deletedAt: Value(local.deletedAt),
              ),
            );
        await (_db.update(_db.maintenanceRules)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(MaintenanceRulesCompanion(vehicleId: Value(serverId)));
        await (_db.update(_db.maintenanceLogs)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(MaintenanceLogsCompanion(vehicleId: Value(serverId)));
        await (_db.update(_db.fuelLogs)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(FuelLogsCompanion(vehicleId: Value(serverId)));
        await (_db.update(_db.rideSessions)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(RideSessionsCompanion(vehicleId: Value(serverId)));
        await (_db.update(_db.vehicleSpecs)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(VehicleSpecsCompanion(vehicleId: Value(serverId)));
        await (_db.update(_db.trustedWorkshops)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(TrustedWorkshopsCompanion(vehicleId: Value(serverId)));
        await (_db.update(_db.vehicleComplaints)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(VehicleComplaintsCompanion(vehicleId: Value(serverId)));
        final queued = await _db.select(_db.syncQueue).get();
        for (final item in queued) {
          final raw = item.payload;
          Map<String, dynamic> payload = {};
          if (raw != null && raw.isNotEmpty) {
            try {
              payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
            } catch (_) {
              payload = {};
            }
          }
          final rewriteEntity = item.entityId == row.entityId;
          final rewriteVehicle = payload['vehicleId'] == row.entityId;
          if (!rewriteEntity && !rewriteVehicle) continue;
          if (rewriteVehicle) payload['vehicleId'] = serverId;
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(item.id))).write(
            SyncQueueCompanion(
              entityId: rewriteEntity ? Value(serverId) : const Value.absent(),
              payload: rewriteVehicle
                  ? Value(jsonEncode(payload))
                  : const Value.absent(),
            ),
          );
        }
        await (_db.delete(
          _db.vehicles,
        )..where((t) => t.id.equals(row.entityId))).go();
      case 'vehicles.updateOdometer':
        await (_db.update(_db.vehicles)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(const VehiclesCompanion(syncStatus: Value('synced')));
      case 'vehicles.correctOdometer':
        await (_db.update(_db.vehicles)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(const VehiclesCompanion(syncStatus: Value('synced')));
      case 'specs.upsert':
        await (_db.update(_db.vehicleSpecs)
              ..where((t) => t.vehicleId.equals(row.entityId)))
            .write(const VehicleSpecsCompanion(syncStatus: Value('synced')));
      case 'vehicles.updateDocuments':
        await (_db.update(_db.vehicles)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(const VehiclesCompanion(syncStatus: Value('synced')));
      case 'vehicles.delete':
        await (_db.delete(_db.vehicles)..where(
              (t) => t.id.equals(row.entityId) & t.deletedAt.isNotNull(),
            ))
            .go();
      case 'rules.create':
        final serverId = result is Map ? result['id'] as String? : null;
        if (serverId == null) {
          await (_db.update(
            _db.maintenanceRules,
          )..where((t) => t.id.equals(row.entityId))).write(
            const MaintenanceRulesCompanion(syncStatus: Value('synced')),
          );
          return;
        }
        final local = await (_db.select(
          _db.maintenanceRules,
        )..where((t) => t.id.equals(row.entityId))).getSingleOrNull();
        if (local == null) return;
        final followUps = await (_db.select(
          _db.syncQueue,
        )..where((q) => q.entityId.equals(row.entityId))).get();
        for (final followUp in followUps) {
          final raw = followUp.payload;
          final payload = raw == null || raw.isEmpty
              ? <String, dynamic>{}
              : (jsonDecode(raw) as Map).cast<String, dynamic>();
          if (payload.containsKey('ruleId')) payload['ruleId'] = serverId;
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(followUp.id))).write(
            SyncQueueCompanion(
              entityId: Value(serverId),
              payload: Value(jsonEncode(payload)),
            ),
          );
        }
        await _db
            .into(_db.maintenanceRules)
            .insert(
              MaintenanceRulesCompanion(
                id: Value(serverId),
                vehicleId: Value(local.vehicleId),
                partName: Value(local.partName),
                intervalKm: Value(local.intervalKm),
                intervalMonths: Value(local.intervalMonths),
                lastServiceOdometer: Value(local.lastServiceOdometer),
                lastServiceDate: Value(local.lastServiceDate),
                syncStatus: const Value('synced'),
                deletedAt: Value(local.deletedAt),
              ),
            );
        await (_db.update(_db.maintenanceLogItems)
              ..where((t) => t.ruleId.equals(row.entityId)))
            .write(MaintenanceLogItemsCompanion(ruleId: Value(serverId)));
        final allQueued = await _db.select(_db.syncQueue).get();
        for (final queuedRow in allQueued) {
          if (queuedRow.id == row.id) continue;
          final raw = queuedRow.payload;
          if (raw == null || raw.isEmpty) continue;
          final payload = (jsonDecode(raw) as Map).cast<String, dynamic>();
          var changed = false;
          bool rewriteItems(Object? items) {
            if (items is! List) return false;
            var updated = false;
            for (final item in items) {
              if (item is Map && item['ruleId'] == row.entityId) {
                item['ruleId'] = serverId;
                updated = true;
              }
            }
            return updated;
          }

          if (rewriteItems(payload['items'])) changed = true;
          final previous = payload['_previous'];
          if (previous is Map) {
            if (rewriteItems(previous['items'])) changed = true;
            final previousRules = previous['rules'];
            if (previousRules is List) {
              for (final rule in previousRules) {
                if (rule is Map && rule['id'] == row.entityId) {
                  rule['id'] = serverId;
                  changed = true;
                }
              }
            }
          }
          if (!changed) continue;
          await (_db.update(_db.syncQueue)
                ..where((q) => q.id.equals(queuedRow.id)))
              .write(SyncQueueCompanion(payload: Value(jsonEncode(payload))));
        }
        await (_db.delete(
          _db.maintenanceRules,
        )..where((t) => t.id.equals(row.entityId))).go();
      case 'rules.update':
        await (_db.update(_db.maintenanceRules)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(
              const MaintenanceRulesCompanion(syncStatus: Value('synced')),
            );
      case 'rules.delete':
        await (_db.delete(_db.maintenanceRules)..where(
              (t) => t.id.equals(row.entityId) & t.deletedAt.isNotNull(),
            ))
            .go();
      case 'workshops.create':
        final serverId = result is Map ? result['id'] as String? : null;
        if (serverId == null) {
          await (_db.update(
            _db.trustedWorkshops,
          )..where((t) => t.id.equals(row.entityId))).write(
            const TrustedWorkshopsCompanion(syncStatus: Value('synced')),
          );
          return;
        }
        final local = await (_db.select(
          _db.trustedWorkshops,
        )..where((t) => t.id.equals(row.entityId))).getSingleOrNull();
        if (local == null) return;
        final followUps = await (_db.select(
          _db.syncQueue,
        )..where((q) => q.entityId.equals(row.entityId))).get();
        for (final followUp in followUps) {
          final raw = followUp.payload;
          final payload = raw == null || raw.isEmpty
              ? <String, dynamic>{}
              : (jsonDecode(raw) as Map).cast<String, dynamic>();
          if (payload.containsKey('workshopId')) {
            payload['workshopId'] = serverId;
          }
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(followUp.id))).write(
            SyncQueueCompanion(
              entityId: Value(serverId),
              payload: Value(jsonEncode(payload)),
            ),
          );
        }
        await _db
            .into(_db.trustedWorkshops)
            .insert(
              TrustedWorkshopsCompanion(
                id: Value(serverId),
                vehicleId: Value(local.vehicleId),
                name: Value(local.name),
                specialty: Value(local.specialty),
                addressOrMapsUrl: Value(local.addressOrMapsUrl),
                phoneNumber: Value(local.phoneNumber),
                rating: Value(local.rating),
                notes: Value(local.notes),
                createdAt: Value(local.createdAt),
                syncStatus: const Value('synced'),
                deletedAt: Value(local.deletedAt),
              ),
            );
        await (_db.delete(
          _db.trustedWorkshops,
        )..where((t) => t.id.equals(row.entityId))).go();
      case 'workshops.update':
        await (_db.update(_db.trustedWorkshops)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(
              const TrustedWorkshopsCompanion(syncStatus: Value('synced')),
            );
      case 'workshops.delete':
        await (_db.delete(_db.trustedWorkshops)..where(
              (t) => t.id.equals(row.entityId) & t.deletedAt.isNotNull(),
            ))
            .go();
      case 'complaints.create':
        final serverId = result is Map ? result['id'] as String? : null;
        if (serverId == null) {
          await (_db.update(
            _db.vehicleComplaints,
          )..where((t) => t.id.equals(row.entityId))).write(
            const VehicleComplaintsCompanion(syncStatus: Value('synced')),
          );
          return;
        }
        final local = await (_db.select(
          _db.vehicleComplaints,
        )..where((t) => t.id.equals(row.entityId))).getSingleOrNull();
        if (local == null) return;
        final followUps = await (_db.select(
          _db.syncQueue,
        )..where((q) => q.entityId.equals(row.entityId))).get();
        for (final followUp in followUps) {
          final raw = followUp.payload;
          final payload = raw == null || raw.isEmpty
              ? <String, dynamic>{}
              : (jsonDecode(raw) as Map).cast<String, dynamic>();
          if (payload.containsKey('complaintId')) {
            payload['complaintId'] = serverId;
          }
          await (_db.update(
            _db.syncQueue,
          )..where((q) => q.id.equals(followUp.id))).write(
            SyncQueueCompanion(
              entityId: Value(serverId),
              payload: Value(jsonEncode(payload)),
            ),
          );
        }
        await _db
            .into(_db.vehicleComplaints)
            .insert(
              VehicleComplaintsCompanion(
                id: Value(serverId),
                vehicleId: Value(local.vehicleId),
                title: Value(local.title),
                symptomCategory: Value(local.symptomCategory),
                severity: Value(local.severity),
                isResolved: Value(local.isResolved),
                resolvedAt: Value(local.resolvedAt),
                resolvedLogId: Value(local.resolvedLogId),
                createdAt: Value(local.createdAt),
                syncStatus: const Value('synced'),
                deletedAt: Value(local.deletedAt),
              ),
            );
        await (_db.delete(
          _db.vehicleComplaints,
        )..where((t) => t.id.equals(row.entityId))).go();
      case 'complaints.resolve':
        await (_db.update(_db.vehicleComplaints)
              ..where((t) => t.id.equals(row.entityId) & t.deletedAt.isNull()))
            .write(
              const VehicleComplaintsCompanion(syncStatus: Value('synced')),
            );
      case 'complaints.delete':
        await (_db.delete(_db.vehicleComplaints)..where(
              (t) => t.id.equals(row.entityId) & t.deletedAt.isNotNull(),
            ))
            .go();
      case 'trips.save':
        final serverId = result is Map ? result['id'] as String? : null;
        if (serverId == null) {
          await (_db.update(_db.rideSessions)
                ..where((t) => t.id.equals(row.entityId)))
              .write(const RideSessionsCompanion(syncStatus: Value('synced')));
          return;
        }
        final points = await (_db.select(
          _db.ridePoints,
        )..where((t) => t.sessionId.equals(row.entityId))).get();
        await (_db.delete(
          _db.ridePoints,
        )..where((t) => t.sessionId.equals(row.entityId))).go();
        await (_db.update(
          _db.rideSessions,
        )..where((t) => t.id.equals(row.entityId))).write(
          RideSessionsCompanion(
            id: Value(serverId),
            syncStatus: const Value('synced'),
          ),
        );
        for (final point in points) {
          await _db
              .into(_db.ridePoints)
              .insert(
                RidePointsCompanion.insert(
                  sessionId: serverId,
                  sequence: point.sequence,
                  lat: point.lat,
                  lng: point.lng,
                  accuracy: Value(point.accuracy),
                  speed: Value(point.speed),
                  timestampMs: point.timestampMs,
                ),
              );
        }
    }
  }
}
