import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DataClassName('VehicleRow')
class Vehicles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get licensePlate => text()();
  TextColumn get vehicleType =>
      text().withDefault(const Constant('motorcycle'))();
  TextColumn get transmissionType => text().nullable()();
  IntColumn get manufactureYear => integer().nullable()();
  IntColumn get currentOdometer => integer().withDefault(const Constant(0))();
  RealColumn get estimatedOdometer => real().nullable()();
  TextColumn get taxDueDate => text().nullable()();
  TextColumn get plateDueDate => text().nullable()();
  TextColumn get insuranceDueDate => text().nullable()();
  TextColumn get emissionDueDate => text().nullable()();
  TextColumn get simDueDate => text().nullable()();
  TextColumn get lastServiceDate => text().nullable()();
  RealColumn get lastTotalCost => real().withDefault(const Constant(0))();
  IntColumn get logCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MaintenanceRuleRow')
class MaintenanceRules extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get partName => text()();
  IntColumn get intervalKm => integer().nullable()();
  IntColumn get intervalMonths => integer().nullable()();
  IntColumn get lastServiceOdometer => integer().nullable()();
  TextColumn get lastServiceDate => text().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MaintenanceLogRow')
class MaintenanceLogs extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get serviceDate => text()();
  IntColumn get odometer => integer()();
  TextColumn get workshopName => text().nullable()();
  RealColumn get totalCost => real().withDefault(const Constant(0))();
  TextColumn get receiptImageUrl => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MaintenanceLogItemRow')
class MaintenanceLogItems extends Table {
  TextColumn get id => text()();
  TextColumn get logId =>
      text().references(MaintenanceLogs, #id, onDelete: KeyAction.cascade)();
  TextColumn get ruleId => text().nullable().references(
    MaintenanceRules,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get itemName => text()();
  TextColumn get itemType => text().withDefault(const Constant('part'))();
  RealColumn get cost => real().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FuelLogRow')
class FuelLogs extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId => text().nullable().references(
    Vehicles,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get logDate => text()();
  IntColumn get odometer => integer()();
  RealColumn get liters => real()();
  RealColumn get pricePerLiter => real()();
  RealColumn get totalCost => real()();
  BoolColumn get isFullTank => boolean().withDefault(const Constant(true))();
  TextColumn get fuelType => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TrustedWorkshopRow')
class TrustedWorkshops extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get specialty => text().nullable()();
  TextColumn get addressOrMapsUrl => text().nullable()();
  TextColumn get phoneNumber => text().nullable()();
  IntColumn get rating => integer().withDefault(const Constant(5))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VehicleComplaintRow')
class VehicleComplaints extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get symptomCategory =>
      text().withDefault(const Constant('other'))();
  TextColumn get severity => text().withDefault(const Constant('medium'))();
  BoolColumn get isResolved => boolean().withDefault(const Constant(false))();
  DateTimeColumn get resolvedAt => dateTime().nullable()();
  TextColumn get resolvedLogId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VehicleSpecRow')
class VehicleSpecs extends Table {
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get engineOilSpec => text().nullable()();
  TextColumn get transmissionOilSpec => text().nullable()();
  TextColumn get sparkPlugCode => text().nullable()();
  TextColumn get frontTireSize => text().nullable()();
  TextColumn get rearTireSize => text().nullable()();
  TextColumn get batteryType => text().nullable()();
  TextColumn get coolantCapacity => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {vehicleId};
}

@DataClassName('RideSessionRow')
class RideSessions extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime()();
  RealColumn get distanceM => real().withDefault(const Constant(0))();
  IntColumn get durationS => integer().withDefault(const Constant(0))();
  RealColumn get avgSpeedKmh => real().withDefault(const Constant(0))();
  RealColumn get maxSpeedKmh => real().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RidePointRow')
class RidePoints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sessionId =>
      text().references(RideSessions, #id, onDelete: KeyAction.cascade)();
  IntColumn get sequence => integer()();
  RealColumn get lat => real()();
  RealColumn get lng => real()();
  RealColumn get accuracy => real().nullable()();
  RealColumn get speed => real().nullable()();
  IntColumn get timestampMs => integer()();
}

/// Cached ride share metadata from the server (links are server-managed).
@DataClassName('RideShareRow')
class RideShares extends Table {
  TextColumn get id => text()();
  TextColumn get tripId => text()();
  TextColumn get token => text()();
  TextColumn get title => text()();
  BoolColumn get isPublic => boolean().withDefault(const Constant(false))();
  BoolColumn get hideEndpoints => boolean().withDefault(const Constant(true))();
  DateTimeColumn get expiresAt => dateTime().nullable()();
  DateTimeColumn get revokedAt => dateTime().nullable()();
  TextColumn get routePointsJson => text().withDefault(const Constant('[]'))();
  RealColumn get distanceM => real().withDefault(const Constant(0))();
  IntColumn get durationS => integer().withDefault(const Constant(0))();
  RealColumn get avgSpeedKmh => real().withDefault(const Constant(0))();
  RealColumn get maxSpeedKmh => real().withDefault(const Constant(0))();
  TextColumn get startedAt => text()();
  TextColumn get endedAt => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local photos/videos attached to a recorded trip.
@DataClassName('TripMediaRow')
class TripMediaItems extends Table {
  TextColumn get id => text()();
  TextColumn get tripId =>
      text().references(RideSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get mediaType => text()();
  TextColumn get path => text()();
  IntColumn get createdAtMs => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Configurable document types (built-in + user custom).
@DataClassName('DocumentTypeRow')
@TableIndex(name: 'idx_document_types_builtin', columns: {#isBuiltIn})
class DocumentTypes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get iconKey => text().withDefault(const Constant('document'))();
  BoolColumn get isBuiltIn => boolean().withDefault(const Constant(false))();
  BoolColumn get allowsExpiration => boolean().withDefault(const Constant(true))();
  TextColumn get fieldsJson => text().withDefault(const Constant('[]'))();
  IntColumn get defaultLeadMonths => integer().withDefault(const Constant(3))();
  IntColumn get defaultRepeatMonths =>
      integer().withDefault(const Constant(1))();
  IntColumn get sortOrder => integer().withDefault(const Constant(100))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Individual vehicle documents (STNK, SIM, insurance, custom, etc.).
@DataClassName('VehicleDocumentRow')
@TableIndex(name: 'idx_vehicle_documents_vehicle', columns: {#vehicleId})
@TableIndex(name: 'idx_vehicle_documents_expiry', columns: {#expirationDate})
class VehicleDocumentRecords extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get typeId => text().nullable().references(
    DocumentTypes,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get name => text()();
  TextColumn get documentNumber => text().nullable()();
  TextColumn get issueDate => text().nullable()();
  TextColumn get validFrom => text().nullable()();
  TextColumn get expirationDate => text().nullable()();
  TextColumn get lastRenewalDate => text().nullable()();
  BoolColumn get reminderEnabled => boolean().withDefault(const Constant(true))();
  IntColumn get reminderLeadMonths => integer().withDefault(const Constant(3))();
  IntColumn get reminderRepeatMonths =>
      integer().withDefault(const Constant(1))();
  TextColumn get additionalReminderDaysJson =>
      text().withDefault(const Constant('[7,1]'))();
  TextColumn get afterExpirationDaysJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get reminderTime => text().withDefault(const Constant('09:00'))();
  TextColumn get nextReminderOverride => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get customFieldsJson => text().withDefault(const Constant('{}'))();
  TextColumn get attachmentsJson => text().withDefault(const Constant('[]'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Immutable record of explicit document renewals.
@DataClassName('DocumentRenewalHistoryRow')
@TableIndex(
  name: 'idx_document_renewal_history_document',
  columns: {#documentId},
)
class DocumentRenewalHistory extends Table {
  TextColumn get id => text()();
  TextColumn get documentId => text().references(
    VehicleDocumentRecords,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get renewalDate => text()();
  TextColumn get previousExpirationDate => text().nullable()();
  TextColumn get newExpirationDate => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Deterministic generated reminder occurrences (also prevents duplicates).
@DataClassName('DocumentReminderRow')
@TableIndex(name: 'idx_document_reminders_document', columns: {#documentId})
class DocumentReminders extends Table {
  TextColumn get id => text()();
  TextColumn get documentId => text().references(
    VehicleDocumentRecords,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get dueDate => text()();
  TextColumn get kind => text()();
  IntColumn get notificationId => integer()();
  DateTimeColumn get createdAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Vehicle-aware component catalog (built-in templates + custom components).
@DataClassName('ComponentCatalogRow')
@TableIndex(name: 'idx_component_catalog_category', columns: {#category})
class ComponentCatalog extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get description => text().nullable()();
  TextColumn get iconKey => text().withDefault(const Constant('part'))();
  TextColumn get imagePath => text().nullable()();
  IntColumn get defaultIntervalKm => integer().nullable()();
  IntColumn get defaultIntervalMonths => integer().nullable()();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get ownerVehicleId => text().nullable().references(
    Vehicles,
    #id,
    onDelete: KeyAction.cascade,
  )();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Compatibility metadata per catalog component.
@DataClassName('ComponentCompatibilityRow')
class ComponentCompatibilities extends Table {
  TextColumn get id => text()();
  TextColumn get componentId => text().references(
    ComponentCatalog,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get vehicleTypesJson => text().withDefault(const Constant('[]'))();
  TextColumn get transmissionTypesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get modelKeywordsJson => text().withDefault(const Constant('[]'))();
  TextColumn get excludeModelKeywordsJson =>
      text().withDefault(const Constant('[]'))();
  BoolColumn get requiresLiquidCooling =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Components installed on (or tracked for) a specific vehicle.
@DataClassName('VehicleComponentRow')
@TableIndex(name: 'idx_vehicle_components_vehicle', columns: {#vehicleId})
class VehicleComponents extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get catalogId => text().nullable().references(
    ComponentCatalog,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get iconKey => text().withDefault(const Constant('part'))();
  TextColumn get imagePath => text().nullable()();
  TextColumn get brand => text().nullable()();
  TextColumn get model => text().nullable()();
  TextColumn get partNumber => text().nullable()();
  TextColumn get installationDate => text().nullable()();
  IntColumn get installationOdometer => integer().nullable()();
  TextColumn get condition => text().withDefault(const Constant('good'))();
  IntColumn get replacementIntervalKm => integer().nullable()();
  IntColumn get replacementIntervalMonths => integer().nullable()();
  RealColumn get purchasePrice => real().nullable()();
  TextColumn get supplier => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Immutable replacement records for vehicle components.
@DataClassName('ComponentReplacementHistoryRow')
@TableIndex(
  name: 'idx_component_replacement_history_component',
  columns: {#componentId},
)
class ComponentReplacementHistory extends Table {
  TextColumn get id => text()();
  TextColumn get componentId => text().references(
    VehicleComponents,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get previousComponent => text()();
  TextColumn get replacementDate => text()();
  IntColumn get odometerAtReplacement => integer().nullable()();
  RealColumn get cost => real().nullable()();
  TextColumn get brand => text().nullable()();
  TextColumn get model => text().nullable()();
  TextColumn get partNumber => text().nullable()();
  TextColumn get supplier => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Pending local mutations waiting to be pushed to `/api/mobile`.
@DataClassName('SyncQueueRow')
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()();
  TextColumn get payload => text().nullable()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
}

@DriftDatabase(
  tables: [
    Vehicles,
    VehicleSpecs,
    TrustedWorkshops,
    VehicleComplaints,
    MaintenanceRules,
    MaintenanceLogs,
    MaintenanceLogItems,
    FuelLogs,
    RideSessions,
    RidePoints,
    RideShares,
    TripMediaItems,
    DocumentTypes,
    VehicleDocumentRecords,
    DocumentRenewalHistory,
    DocumentReminders,
    ComponentCatalog,
    ComponentCompatibilities,
    VehicleComponents,
    ComponentReplacementHistory,
    SyncQueue,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 10;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(syncQueue, syncQueue.status);
      }
      if (from < 3) {
        await m.addColumn(vehicles, vehicles.insuranceDueDate);
        await m.addColumn(vehicles, vehicles.emissionDueDate);
        await m.addColumn(vehicles, vehicles.simDueDate);
      }
      if (from < 4) {
        await m.createTable(vehicleSpecs);
      }
      if (from < 5) {
        await m.createTable(trustedWorkshops);
      }
      if (from < 6) {
        await m.createTable(vehicleComplaints);
      }
      if (from < 7) {
        await m.createTable(rideShares);
      }
      if (from < 8) {
        await m.createTable(tripMediaItems);
      }
      if (from < 9) {
        await m.createTable(documentTypes);
        await m.createTable(vehicleDocumentRecords);
        await m.createTable(documentRenewalHistory);
        await m.createTable(documentReminders);
        await m.createTable(componentCatalog);
        await m.createTable(componentCompatibilities);
        await m.createTable(vehicleComponents);
        await m.createTable(componentReplacementHistory);
      }
      if (from < 10) {
        await m.addColumn(
          componentReplacementHistory,
          componentReplacementHistory.supplier,
        );
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'motolog');
  }
}

AppDatabase? _appDatabase;

AppDatabase get appDatabase => _appDatabase ??= AppDatabase();
