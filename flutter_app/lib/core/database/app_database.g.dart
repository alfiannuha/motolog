// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $VehiclesTable extends Vehicles
    with TableInfo<$VehiclesTable, VehicleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licensePlateMeta = const VerificationMeta(
    'licensePlate',
  );
  @override
  late final GeneratedColumn<String> licensePlate = GeneratedColumn<String>(
    'license_plate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleTypeMeta = const VerificationMeta(
    'vehicleType',
  );
  @override
  late final GeneratedColumn<String> vehicleType = GeneratedColumn<String>(
    'vehicle_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('motorcycle'),
  );
  static const VerificationMeta _transmissionTypeMeta = const VerificationMeta(
    'transmissionType',
  );
  @override
  late final GeneratedColumn<String> transmissionType = GeneratedColumn<String>(
    'transmission_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manufactureYearMeta = const VerificationMeta(
    'manufactureYear',
  );
  @override
  late final GeneratedColumn<int> manufactureYear = GeneratedColumn<int>(
    'manufacture_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentOdometerMeta = const VerificationMeta(
    'currentOdometer',
  );
  @override
  late final GeneratedColumn<int> currentOdometer = GeneratedColumn<int>(
    'current_odometer',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _estimatedOdometerMeta = const VerificationMeta(
    'estimatedOdometer',
  );
  @override
  late final GeneratedColumn<double> estimatedOdometer =
      GeneratedColumn<double>(
        'estimated_odometer',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _taxDueDateMeta = const VerificationMeta(
    'taxDueDate',
  );
  @override
  late final GeneratedColumn<String> taxDueDate = GeneratedColumn<String>(
    'tax_due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plateDueDateMeta = const VerificationMeta(
    'plateDueDate',
  );
  @override
  late final GeneratedColumn<String> plateDueDate = GeneratedColumn<String>(
    'plate_due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _insuranceDueDateMeta = const VerificationMeta(
    'insuranceDueDate',
  );
  @override
  late final GeneratedColumn<String> insuranceDueDate = GeneratedColumn<String>(
    'insurance_due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emissionDueDateMeta = const VerificationMeta(
    'emissionDueDate',
  );
  @override
  late final GeneratedColumn<String> emissionDueDate = GeneratedColumn<String>(
    'emission_due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _simDueDateMeta = const VerificationMeta(
    'simDueDate',
  );
  @override
  late final GeneratedColumn<String> simDueDate = GeneratedColumn<String>(
    'sim_due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastServiceDateMeta = const VerificationMeta(
    'lastServiceDate',
  );
  @override
  late final GeneratedColumn<String> lastServiceDate = GeneratedColumn<String>(
    'last_service_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastTotalCostMeta = const VerificationMeta(
    'lastTotalCost',
  );
  @override
  late final GeneratedColumn<double> lastTotalCost = GeneratedColumn<double>(
    'last_total_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _logCountMeta = const VerificationMeta(
    'logCount',
  );
  @override
  late final GeneratedColumn<int> logCount = GeneratedColumn<int>(
    'log_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    licensePlate,
    vehicleType,
    transmissionType,
    manufactureYear,
    currentOdometer,
    estimatedOdometer,
    taxDueDate,
    plateDueDate,
    insuranceDueDate,
    emissionDueDate,
    simDueDate,
    lastServiceDate,
    lastTotalCost,
    logCount,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('license_plate')) {
      context.handle(
        _licensePlateMeta,
        licensePlate.isAcceptableOrUnknown(
          data['license_plate']!,
          _licensePlateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_licensePlateMeta);
    }
    if (data.containsKey('vehicle_type')) {
      context.handle(
        _vehicleTypeMeta,
        vehicleType.isAcceptableOrUnknown(
          data['vehicle_type']!,
          _vehicleTypeMeta,
        ),
      );
    }
    if (data.containsKey('transmission_type')) {
      context.handle(
        _transmissionTypeMeta,
        transmissionType.isAcceptableOrUnknown(
          data['transmission_type']!,
          _transmissionTypeMeta,
        ),
      );
    }
    if (data.containsKey('manufacture_year')) {
      context.handle(
        _manufactureYearMeta,
        manufactureYear.isAcceptableOrUnknown(
          data['manufacture_year']!,
          _manufactureYearMeta,
        ),
      );
    }
    if (data.containsKey('current_odometer')) {
      context.handle(
        _currentOdometerMeta,
        currentOdometer.isAcceptableOrUnknown(
          data['current_odometer']!,
          _currentOdometerMeta,
        ),
      );
    }
    if (data.containsKey('estimated_odometer')) {
      context.handle(
        _estimatedOdometerMeta,
        estimatedOdometer.isAcceptableOrUnknown(
          data['estimated_odometer']!,
          _estimatedOdometerMeta,
        ),
      );
    }
    if (data.containsKey('tax_due_date')) {
      context.handle(
        _taxDueDateMeta,
        taxDueDate.isAcceptableOrUnknown(
          data['tax_due_date']!,
          _taxDueDateMeta,
        ),
      );
    }
    if (data.containsKey('plate_due_date')) {
      context.handle(
        _plateDueDateMeta,
        plateDueDate.isAcceptableOrUnknown(
          data['plate_due_date']!,
          _plateDueDateMeta,
        ),
      );
    }
    if (data.containsKey('insurance_due_date')) {
      context.handle(
        _insuranceDueDateMeta,
        insuranceDueDate.isAcceptableOrUnknown(
          data['insurance_due_date']!,
          _insuranceDueDateMeta,
        ),
      );
    }
    if (data.containsKey('emission_due_date')) {
      context.handle(
        _emissionDueDateMeta,
        emissionDueDate.isAcceptableOrUnknown(
          data['emission_due_date']!,
          _emissionDueDateMeta,
        ),
      );
    }
    if (data.containsKey('sim_due_date')) {
      context.handle(
        _simDueDateMeta,
        simDueDate.isAcceptableOrUnknown(
          data['sim_due_date']!,
          _simDueDateMeta,
        ),
      );
    }
    if (data.containsKey('last_service_date')) {
      context.handle(
        _lastServiceDateMeta,
        lastServiceDate.isAcceptableOrUnknown(
          data['last_service_date']!,
          _lastServiceDateMeta,
        ),
      );
    }
    if (data.containsKey('last_total_cost')) {
      context.handle(
        _lastTotalCostMeta,
        lastTotalCost.isAcceptableOrUnknown(
          data['last_total_cost']!,
          _lastTotalCostMeta,
        ),
      );
    }
    if (data.containsKey('log_count')) {
      context.handle(
        _logCountMeta,
        logCount.isAcceptableOrUnknown(data['log_count']!, _logCountMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      licensePlate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_plate'],
      )!,
      vehicleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_type'],
      )!,
      transmissionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transmission_type'],
      ),
      manufactureYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}manufacture_year'],
      ),
      currentOdometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_odometer'],
      )!,
      estimatedOdometer: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_odometer'],
      ),
      taxDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tax_due_date'],
      ),
      plateDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate_due_date'],
      ),
      insuranceDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}insurance_due_date'],
      ),
      emissionDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emission_due_date'],
      ),
      simDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sim_due_date'],
      ),
      lastServiceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_service_date'],
      ),
      lastTotalCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}last_total_cost'],
      )!,
      logCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}log_count'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class VehicleRow extends DataClass implements Insertable<VehicleRow> {
  final String id;
  final String name;
  final String licensePlate;
  final String vehicleType;
  final String? transmissionType;
  final int? manufactureYear;
  final int currentOdometer;
  final double? estimatedOdometer;
  final String? taxDueDate;
  final String? plateDueDate;
  final String? insuranceDueDate;
  final String? emissionDueDate;
  final String? simDueDate;
  final String? lastServiceDate;
  final double lastTotalCost;
  final int logCount;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const VehicleRow({
    required this.id,
    required this.name,
    required this.licensePlate,
    required this.vehicleType,
    this.transmissionType,
    this.manufactureYear,
    required this.currentOdometer,
    this.estimatedOdometer,
    this.taxDueDate,
    this.plateDueDate,
    this.insuranceDueDate,
    this.emissionDueDate,
    this.simDueDate,
    this.lastServiceDate,
    required this.lastTotalCost,
    required this.logCount,
    this.createdAt,
    this.updatedAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['license_plate'] = Variable<String>(licensePlate);
    map['vehicle_type'] = Variable<String>(vehicleType);
    if (!nullToAbsent || transmissionType != null) {
      map['transmission_type'] = Variable<String>(transmissionType);
    }
    if (!nullToAbsent || manufactureYear != null) {
      map['manufacture_year'] = Variable<int>(manufactureYear);
    }
    map['current_odometer'] = Variable<int>(currentOdometer);
    if (!nullToAbsent || estimatedOdometer != null) {
      map['estimated_odometer'] = Variable<double>(estimatedOdometer);
    }
    if (!nullToAbsent || taxDueDate != null) {
      map['tax_due_date'] = Variable<String>(taxDueDate);
    }
    if (!nullToAbsent || plateDueDate != null) {
      map['plate_due_date'] = Variable<String>(plateDueDate);
    }
    if (!nullToAbsent || insuranceDueDate != null) {
      map['insurance_due_date'] = Variable<String>(insuranceDueDate);
    }
    if (!nullToAbsent || emissionDueDate != null) {
      map['emission_due_date'] = Variable<String>(emissionDueDate);
    }
    if (!nullToAbsent || simDueDate != null) {
      map['sim_due_date'] = Variable<String>(simDueDate);
    }
    if (!nullToAbsent || lastServiceDate != null) {
      map['last_service_date'] = Variable<String>(lastServiceDate);
    }
    map['last_total_cost'] = Variable<double>(lastTotalCost);
    map['log_count'] = Variable<int>(logCount);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      licensePlate: Value(licensePlate),
      vehicleType: Value(vehicleType),
      transmissionType: transmissionType == null && nullToAbsent
          ? const Value.absent()
          : Value(transmissionType),
      manufactureYear: manufactureYear == null && nullToAbsent
          ? const Value.absent()
          : Value(manufactureYear),
      currentOdometer: Value(currentOdometer),
      estimatedOdometer: estimatedOdometer == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedOdometer),
      taxDueDate: taxDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(taxDueDate),
      plateDueDate: plateDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(plateDueDate),
      insuranceDueDate: insuranceDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(insuranceDueDate),
      emissionDueDate: emissionDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(emissionDueDate),
      simDueDate: simDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(simDueDate),
      lastServiceDate: lastServiceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastServiceDate),
      lastTotalCost: Value(lastTotalCost),
      logCount: Value(logCount),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory VehicleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      licensePlate: serializer.fromJson<String>(json['licensePlate']),
      vehicleType: serializer.fromJson<String>(json['vehicleType']),
      transmissionType: serializer.fromJson<String?>(json['transmissionType']),
      manufactureYear: serializer.fromJson<int?>(json['manufactureYear']),
      currentOdometer: serializer.fromJson<int>(json['currentOdometer']),
      estimatedOdometer: serializer.fromJson<double?>(
        json['estimatedOdometer'],
      ),
      taxDueDate: serializer.fromJson<String?>(json['taxDueDate']),
      plateDueDate: serializer.fromJson<String?>(json['plateDueDate']),
      insuranceDueDate: serializer.fromJson<String?>(json['insuranceDueDate']),
      emissionDueDate: serializer.fromJson<String?>(json['emissionDueDate']),
      simDueDate: serializer.fromJson<String?>(json['simDueDate']),
      lastServiceDate: serializer.fromJson<String?>(json['lastServiceDate']),
      lastTotalCost: serializer.fromJson<double>(json['lastTotalCost']),
      logCount: serializer.fromJson<int>(json['logCount']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'licensePlate': serializer.toJson<String>(licensePlate),
      'vehicleType': serializer.toJson<String>(vehicleType),
      'transmissionType': serializer.toJson<String?>(transmissionType),
      'manufactureYear': serializer.toJson<int?>(manufactureYear),
      'currentOdometer': serializer.toJson<int>(currentOdometer),
      'estimatedOdometer': serializer.toJson<double?>(estimatedOdometer),
      'taxDueDate': serializer.toJson<String?>(taxDueDate),
      'plateDueDate': serializer.toJson<String?>(plateDueDate),
      'insuranceDueDate': serializer.toJson<String?>(insuranceDueDate),
      'emissionDueDate': serializer.toJson<String?>(emissionDueDate),
      'simDueDate': serializer.toJson<String?>(simDueDate),
      'lastServiceDate': serializer.toJson<String?>(lastServiceDate),
      'lastTotalCost': serializer.toJson<double>(lastTotalCost),
      'logCount': serializer.toJson<int>(logCount),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  VehicleRow copyWith({
    String? id,
    String? name,
    String? licensePlate,
    String? vehicleType,
    Value<String?> transmissionType = const Value.absent(),
    Value<int?> manufactureYear = const Value.absent(),
    int? currentOdometer,
    Value<double?> estimatedOdometer = const Value.absent(),
    Value<String?> taxDueDate = const Value.absent(),
    Value<String?> plateDueDate = const Value.absent(),
    Value<String?> insuranceDueDate = const Value.absent(),
    Value<String?> emissionDueDate = const Value.absent(),
    Value<String?> simDueDate = const Value.absent(),
    Value<String?> lastServiceDate = const Value.absent(),
    double? lastTotalCost,
    int? logCount,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => VehicleRow(
    id: id ?? this.id,
    name: name ?? this.name,
    licensePlate: licensePlate ?? this.licensePlate,
    vehicleType: vehicleType ?? this.vehicleType,
    transmissionType: transmissionType.present
        ? transmissionType.value
        : this.transmissionType,
    manufactureYear: manufactureYear.present
        ? manufactureYear.value
        : this.manufactureYear,
    currentOdometer: currentOdometer ?? this.currentOdometer,
    estimatedOdometer: estimatedOdometer.present
        ? estimatedOdometer.value
        : this.estimatedOdometer,
    taxDueDate: taxDueDate.present ? taxDueDate.value : this.taxDueDate,
    plateDueDate: plateDueDate.present ? plateDueDate.value : this.plateDueDate,
    insuranceDueDate: insuranceDueDate.present
        ? insuranceDueDate.value
        : this.insuranceDueDate,
    emissionDueDate: emissionDueDate.present
        ? emissionDueDate.value
        : this.emissionDueDate,
    simDueDate: simDueDate.present ? simDueDate.value : this.simDueDate,
    lastServiceDate: lastServiceDate.present
        ? lastServiceDate.value
        : this.lastServiceDate,
    lastTotalCost: lastTotalCost ?? this.lastTotalCost,
    logCount: logCount ?? this.logCount,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  VehicleRow copyWithCompanion(VehiclesCompanion data) {
    return VehicleRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      licensePlate: data.licensePlate.present
          ? data.licensePlate.value
          : this.licensePlate,
      vehicleType: data.vehicleType.present
          ? data.vehicleType.value
          : this.vehicleType,
      transmissionType: data.transmissionType.present
          ? data.transmissionType.value
          : this.transmissionType,
      manufactureYear: data.manufactureYear.present
          ? data.manufactureYear.value
          : this.manufactureYear,
      currentOdometer: data.currentOdometer.present
          ? data.currentOdometer.value
          : this.currentOdometer,
      estimatedOdometer: data.estimatedOdometer.present
          ? data.estimatedOdometer.value
          : this.estimatedOdometer,
      taxDueDate: data.taxDueDate.present
          ? data.taxDueDate.value
          : this.taxDueDate,
      plateDueDate: data.plateDueDate.present
          ? data.plateDueDate.value
          : this.plateDueDate,
      insuranceDueDate: data.insuranceDueDate.present
          ? data.insuranceDueDate.value
          : this.insuranceDueDate,
      emissionDueDate: data.emissionDueDate.present
          ? data.emissionDueDate.value
          : this.emissionDueDate,
      simDueDate: data.simDueDate.present
          ? data.simDueDate.value
          : this.simDueDate,
      lastServiceDate: data.lastServiceDate.present
          ? data.lastServiceDate.value
          : this.lastServiceDate,
      lastTotalCost: data.lastTotalCost.present
          ? data.lastTotalCost.value
          : this.lastTotalCost,
      logCount: data.logCount.present ? data.logCount.value : this.logCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('licensePlate: $licensePlate, ')
          ..write('vehicleType: $vehicleType, ')
          ..write('transmissionType: $transmissionType, ')
          ..write('manufactureYear: $manufactureYear, ')
          ..write('currentOdometer: $currentOdometer, ')
          ..write('estimatedOdometer: $estimatedOdometer, ')
          ..write('taxDueDate: $taxDueDate, ')
          ..write('plateDueDate: $plateDueDate, ')
          ..write('insuranceDueDate: $insuranceDueDate, ')
          ..write('emissionDueDate: $emissionDueDate, ')
          ..write('simDueDate: $simDueDate, ')
          ..write('lastServiceDate: $lastServiceDate, ')
          ..write('lastTotalCost: $lastTotalCost, ')
          ..write('logCount: $logCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    licensePlate,
    vehicleType,
    transmissionType,
    manufactureYear,
    currentOdometer,
    estimatedOdometer,
    taxDueDate,
    plateDueDate,
    insuranceDueDate,
    emissionDueDate,
    simDueDate,
    lastServiceDate,
    lastTotalCost,
    logCount,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.licensePlate == this.licensePlate &&
          other.vehicleType == this.vehicleType &&
          other.transmissionType == this.transmissionType &&
          other.manufactureYear == this.manufactureYear &&
          other.currentOdometer == this.currentOdometer &&
          other.estimatedOdometer == this.estimatedOdometer &&
          other.taxDueDate == this.taxDueDate &&
          other.plateDueDate == this.plateDueDate &&
          other.insuranceDueDate == this.insuranceDueDate &&
          other.emissionDueDate == this.emissionDueDate &&
          other.simDueDate == this.simDueDate &&
          other.lastServiceDate == this.lastServiceDate &&
          other.lastTotalCost == this.lastTotalCost &&
          other.logCount == this.logCount &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class VehiclesCompanion extends UpdateCompanion<VehicleRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> licensePlate;
  final Value<String> vehicleType;
  final Value<String?> transmissionType;
  final Value<int?> manufactureYear;
  final Value<int> currentOdometer;
  final Value<double?> estimatedOdometer;
  final Value<String?> taxDueDate;
  final Value<String?> plateDueDate;
  final Value<String?> insuranceDueDate;
  final Value<String?> emissionDueDate;
  final Value<String?> simDueDate;
  final Value<String?> lastServiceDate;
  final Value<double> lastTotalCost;
  final Value<int> logCount;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.licensePlate = const Value.absent(),
    this.vehicleType = const Value.absent(),
    this.transmissionType = const Value.absent(),
    this.manufactureYear = const Value.absent(),
    this.currentOdometer = const Value.absent(),
    this.estimatedOdometer = const Value.absent(),
    this.taxDueDate = const Value.absent(),
    this.plateDueDate = const Value.absent(),
    this.insuranceDueDate = const Value.absent(),
    this.emissionDueDate = const Value.absent(),
    this.simDueDate = const Value.absent(),
    this.lastServiceDate = const Value.absent(),
    this.lastTotalCost = const Value.absent(),
    this.logCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiclesCompanion.insert({
    required String id,
    required String name,
    required String licensePlate,
    this.vehicleType = const Value.absent(),
    this.transmissionType = const Value.absent(),
    this.manufactureYear = const Value.absent(),
    this.currentOdometer = const Value.absent(),
    this.estimatedOdometer = const Value.absent(),
    this.taxDueDate = const Value.absent(),
    this.plateDueDate = const Value.absent(),
    this.insuranceDueDate = const Value.absent(),
    this.emissionDueDate = const Value.absent(),
    this.simDueDate = const Value.absent(),
    this.lastServiceDate = const Value.absent(),
    this.lastTotalCost = const Value.absent(),
    this.logCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       licensePlate = Value(licensePlate);
  static Insertable<VehicleRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? licensePlate,
    Expression<String>? vehicleType,
    Expression<String>? transmissionType,
    Expression<int>? manufactureYear,
    Expression<int>? currentOdometer,
    Expression<double>? estimatedOdometer,
    Expression<String>? taxDueDate,
    Expression<String>? plateDueDate,
    Expression<String>? insuranceDueDate,
    Expression<String>? emissionDueDate,
    Expression<String>? simDueDate,
    Expression<String>? lastServiceDate,
    Expression<double>? lastTotalCost,
    Expression<int>? logCount,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (licensePlate != null) 'license_plate': licensePlate,
      if (vehicleType != null) 'vehicle_type': vehicleType,
      if (transmissionType != null) 'transmission_type': transmissionType,
      if (manufactureYear != null) 'manufacture_year': manufactureYear,
      if (currentOdometer != null) 'current_odometer': currentOdometer,
      if (estimatedOdometer != null) 'estimated_odometer': estimatedOdometer,
      if (taxDueDate != null) 'tax_due_date': taxDueDate,
      if (plateDueDate != null) 'plate_due_date': plateDueDate,
      if (insuranceDueDate != null) 'insurance_due_date': insuranceDueDate,
      if (emissionDueDate != null) 'emission_due_date': emissionDueDate,
      if (simDueDate != null) 'sim_due_date': simDueDate,
      if (lastServiceDate != null) 'last_service_date': lastServiceDate,
      if (lastTotalCost != null) 'last_total_cost': lastTotalCost,
      if (logCount != null) 'log_count': logCount,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiclesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? licensePlate,
    Value<String>? vehicleType,
    Value<String?>? transmissionType,
    Value<int?>? manufactureYear,
    Value<int>? currentOdometer,
    Value<double?>? estimatedOdometer,
    Value<String?>? taxDueDate,
    Value<String?>? plateDueDate,
    Value<String?>? insuranceDueDate,
    Value<String?>? emissionDueDate,
    Value<String?>? simDueDate,
    Value<String?>? lastServiceDate,
    Value<double>? lastTotalCost,
    Value<int>? logCount,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      licensePlate: licensePlate ?? this.licensePlate,
      vehicleType: vehicleType ?? this.vehicleType,
      transmissionType: transmissionType ?? this.transmissionType,
      manufactureYear: manufactureYear ?? this.manufactureYear,
      currentOdometer: currentOdometer ?? this.currentOdometer,
      estimatedOdometer: estimatedOdometer ?? this.estimatedOdometer,
      taxDueDate: taxDueDate ?? this.taxDueDate,
      plateDueDate: plateDueDate ?? this.plateDueDate,
      insuranceDueDate: insuranceDueDate ?? this.insuranceDueDate,
      emissionDueDate: emissionDueDate ?? this.emissionDueDate,
      simDueDate: simDueDate ?? this.simDueDate,
      lastServiceDate: lastServiceDate ?? this.lastServiceDate,
      lastTotalCost: lastTotalCost ?? this.lastTotalCost,
      logCount: logCount ?? this.logCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (licensePlate.present) {
      map['license_plate'] = Variable<String>(licensePlate.value);
    }
    if (vehicleType.present) {
      map['vehicle_type'] = Variable<String>(vehicleType.value);
    }
    if (transmissionType.present) {
      map['transmission_type'] = Variable<String>(transmissionType.value);
    }
    if (manufactureYear.present) {
      map['manufacture_year'] = Variable<int>(manufactureYear.value);
    }
    if (currentOdometer.present) {
      map['current_odometer'] = Variable<int>(currentOdometer.value);
    }
    if (estimatedOdometer.present) {
      map['estimated_odometer'] = Variable<double>(estimatedOdometer.value);
    }
    if (taxDueDate.present) {
      map['tax_due_date'] = Variable<String>(taxDueDate.value);
    }
    if (plateDueDate.present) {
      map['plate_due_date'] = Variable<String>(plateDueDate.value);
    }
    if (insuranceDueDate.present) {
      map['insurance_due_date'] = Variable<String>(insuranceDueDate.value);
    }
    if (emissionDueDate.present) {
      map['emission_due_date'] = Variable<String>(emissionDueDate.value);
    }
    if (simDueDate.present) {
      map['sim_due_date'] = Variable<String>(simDueDate.value);
    }
    if (lastServiceDate.present) {
      map['last_service_date'] = Variable<String>(lastServiceDate.value);
    }
    if (lastTotalCost.present) {
      map['last_total_cost'] = Variable<double>(lastTotalCost.value);
    }
    if (logCount.present) {
      map['log_count'] = Variable<int>(logCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('licensePlate: $licensePlate, ')
          ..write('vehicleType: $vehicleType, ')
          ..write('transmissionType: $transmissionType, ')
          ..write('manufactureYear: $manufactureYear, ')
          ..write('currentOdometer: $currentOdometer, ')
          ..write('estimatedOdometer: $estimatedOdometer, ')
          ..write('taxDueDate: $taxDueDate, ')
          ..write('plateDueDate: $plateDueDate, ')
          ..write('insuranceDueDate: $insuranceDueDate, ')
          ..write('emissionDueDate: $emissionDueDate, ')
          ..write('simDueDate: $simDueDate, ')
          ..write('lastServiceDate: $lastServiceDate, ')
          ..write('lastTotalCost: $lastTotalCost, ')
          ..write('logCount: $logCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleSpecsTable extends VehicleSpecs
    with TableInfo<$VehicleSpecsTable, VehicleSpecRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleSpecsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _engineOilSpecMeta = const VerificationMeta(
    'engineOilSpec',
  );
  @override
  late final GeneratedColumn<String> engineOilSpec = GeneratedColumn<String>(
    'engine_oil_spec',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transmissionOilSpecMeta =
      const VerificationMeta('transmissionOilSpec');
  @override
  late final GeneratedColumn<String> transmissionOilSpec =
      GeneratedColumn<String>(
        'transmission_oil_spec',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sparkPlugCodeMeta = const VerificationMeta(
    'sparkPlugCode',
  );
  @override
  late final GeneratedColumn<String> sparkPlugCode = GeneratedColumn<String>(
    'spark_plug_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _frontTireSizeMeta = const VerificationMeta(
    'frontTireSize',
  );
  @override
  late final GeneratedColumn<String> frontTireSize = GeneratedColumn<String>(
    'front_tire_size',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rearTireSizeMeta = const VerificationMeta(
    'rearTireSize',
  );
  @override
  late final GeneratedColumn<String> rearTireSize = GeneratedColumn<String>(
    'rear_tire_size',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryTypeMeta = const VerificationMeta(
    'batteryType',
  );
  @override
  late final GeneratedColumn<String> batteryType = GeneratedColumn<String>(
    'battery_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coolantCapacityMeta = const VerificationMeta(
    'coolantCapacity',
  );
  @override
  late final GeneratedColumn<String> coolantCapacity = GeneratedColumn<String>(
    'coolant_capacity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    vehicleId,
    engineOilSpec,
    transmissionOilSpec,
    sparkPlugCode,
    frontTireSize,
    rearTireSize,
    batteryType,
    coolantCapacity,
    notes,
    updatedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_specs';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleSpecRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('engine_oil_spec')) {
      context.handle(
        _engineOilSpecMeta,
        engineOilSpec.isAcceptableOrUnknown(
          data['engine_oil_spec']!,
          _engineOilSpecMeta,
        ),
      );
    }
    if (data.containsKey('transmission_oil_spec')) {
      context.handle(
        _transmissionOilSpecMeta,
        transmissionOilSpec.isAcceptableOrUnknown(
          data['transmission_oil_spec']!,
          _transmissionOilSpecMeta,
        ),
      );
    }
    if (data.containsKey('spark_plug_code')) {
      context.handle(
        _sparkPlugCodeMeta,
        sparkPlugCode.isAcceptableOrUnknown(
          data['spark_plug_code']!,
          _sparkPlugCodeMeta,
        ),
      );
    }
    if (data.containsKey('front_tire_size')) {
      context.handle(
        _frontTireSizeMeta,
        frontTireSize.isAcceptableOrUnknown(
          data['front_tire_size']!,
          _frontTireSizeMeta,
        ),
      );
    }
    if (data.containsKey('rear_tire_size')) {
      context.handle(
        _rearTireSizeMeta,
        rearTireSize.isAcceptableOrUnknown(
          data['rear_tire_size']!,
          _rearTireSizeMeta,
        ),
      );
    }
    if (data.containsKey('battery_type')) {
      context.handle(
        _batteryTypeMeta,
        batteryType.isAcceptableOrUnknown(
          data['battery_type']!,
          _batteryTypeMeta,
        ),
      );
    }
    if (data.containsKey('coolant_capacity')) {
      context.handle(
        _coolantCapacityMeta,
        coolantCapacity.isAcceptableOrUnknown(
          data['coolant_capacity']!,
          _coolantCapacityMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {vehicleId};
  @override
  VehicleSpecRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleSpecRow(
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      engineOilSpec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine_oil_spec'],
      ),
      transmissionOilSpec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transmission_oil_spec'],
      ),
      sparkPlugCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spark_plug_code'],
      ),
      frontTireSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}front_tire_size'],
      ),
      rearTireSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rear_tire_size'],
      ),
      batteryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}battery_type'],
      ),
      coolantCapacity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coolant_capacity'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
    );
  }

  @override
  $VehicleSpecsTable createAlias(String alias) {
    return $VehicleSpecsTable(attachedDatabase, alias);
  }
}

class VehicleSpecRow extends DataClass implements Insertable<VehicleSpecRow> {
  final String vehicleId;
  final String? engineOilSpec;
  final String? transmissionOilSpec;
  final String? sparkPlugCode;
  final String? frontTireSize;
  final String? rearTireSize;
  final String? batteryType;
  final String? coolantCapacity;
  final String? notes;
  final DateTime? updatedAt;
  final String syncStatus;
  const VehicleSpecRow({
    required this.vehicleId,
    this.engineOilSpec,
    this.transmissionOilSpec,
    this.sparkPlugCode,
    this.frontTireSize,
    this.rearTireSize,
    this.batteryType,
    this.coolantCapacity,
    this.notes,
    this.updatedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['vehicle_id'] = Variable<String>(vehicleId);
    if (!nullToAbsent || engineOilSpec != null) {
      map['engine_oil_spec'] = Variable<String>(engineOilSpec);
    }
    if (!nullToAbsent || transmissionOilSpec != null) {
      map['transmission_oil_spec'] = Variable<String>(transmissionOilSpec);
    }
    if (!nullToAbsent || sparkPlugCode != null) {
      map['spark_plug_code'] = Variable<String>(sparkPlugCode);
    }
    if (!nullToAbsent || frontTireSize != null) {
      map['front_tire_size'] = Variable<String>(frontTireSize);
    }
    if (!nullToAbsent || rearTireSize != null) {
      map['rear_tire_size'] = Variable<String>(rearTireSize);
    }
    if (!nullToAbsent || batteryType != null) {
      map['battery_type'] = Variable<String>(batteryType);
    }
    if (!nullToAbsent || coolantCapacity != null) {
      map['coolant_capacity'] = Variable<String>(coolantCapacity);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  VehicleSpecsCompanion toCompanion(bool nullToAbsent) {
    return VehicleSpecsCompanion(
      vehicleId: Value(vehicleId),
      engineOilSpec: engineOilSpec == null && nullToAbsent
          ? const Value.absent()
          : Value(engineOilSpec),
      transmissionOilSpec: transmissionOilSpec == null && nullToAbsent
          ? const Value.absent()
          : Value(transmissionOilSpec),
      sparkPlugCode: sparkPlugCode == null && nullToAbsent
          ? const Value.absent()
          : Value(sparkPlugCode),
      frontTireSize: frontTireSize == null && nullToAbsent
          ? const Value.absent()
          : Value(frontTireSize),
      rearTireSize: rearTireSize == null && nullToAbsent
          ? const Value.absent()
          : Value(rearTireSize),
      batteryType: batteryType == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryType),
      coolantCapacity: coolantCapacity == null && nullToAbsent
          ? const Value.absent()
          : Value(coolantCapacity),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory VehicleSpecRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleSpecRow(
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      engineOilSpec: serializer.fromJson<String?>(json['engineOilSpec']),
      transmissionOilSpec: serializer.fromJson<String?>(
        json['transmissionOilSpec'],
      ),
      sparkPlugCode: serializer.fromJson<String?>(json['sparkPlugCode']),
      frontTireSize: serializer.fromJson<String?>(json['frontTireSize']),
      rearTireSize: serializer.fromJson<String?>(json['rearTireSize']),
      batteryType: serializer.fromJson<String?>(json['batteryType']),
      coolantCapacity: serializer.fromJson<String?>(json['coolantCapacity']),
      notes: serializer.fromJson<String?>(json['notes']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'vehicleId': serializer.toJson<String>(vehicleId),
      'engineOilSpec': serializer.toJson<String?>(engineOilSpec),
      'transmissionOilSpec': serializer.toJson<String?>(transmissionOilSpec),
      'sparkPlugCode': serializer.toJson<String?>(sparkPlugCode),
      'frontTireSize': serializer.toJson<String?>(frontTireSize),
      'rearTireSize': serializer.toJson<String?>(rearTireSize),
      'batteryType': serializer.toJson<String?>(batteryType),
      'coolantCapacity': serializer.toJson<String?>(coolantCapacity),
      'notes': serializer.toJson<String?>(notes),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  VehicleSpecRow copyWith({
    String? vehicleId,
    Value<String?> engineOilSpec = const Value.absent(),
    Value<String?> transmissionOilSpec = const Value.absent(),
    Value<String?> sparkPlugCode = const Value.absent(),
    Value<String?> frontTireSize = const Value.absent(),
    Value<String?> rearTireSize = const Value.absent(),
    Value<String?> batteryType = const Value.absent(),
    Value<String?> coolantCapacity = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    String? syncStatus,
  }) => VehicleSpecRow(
    vehicleId: vehicleId ?? this.vehicleId,
    engineOilSpec: engineOilSpec.present
        ? engineOilSpec.value
        : this.engineOilSpec,
    transmissionOilSpec: transmissionOilSpec.present
        ? transmissionOilSpec.value
        : this.transmissionOilSpec,
    sparkPlugCode: sparkPlugCode.present
        ? sparkPlugCode.value
        : this.sparkPlugCode,
    frontTireSize: frontTireSize.present
        ? frontTireSize.value
        : this.frontTireSize,
    rearTireSize: rearTireSize.present ? rearTireSize.value : this.rearTireSize,
    batteryType: batteryType.present ? batteryType.value : this.batteryType,
    coolantCapacity: coolantCapacity.present
        ? coolantCapacity.value
        : this.coolantCapacity,
    notes: notes.present ? notes.value : this.notes,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  VehicleSpecRow copyWithCompanion(VehicleSpecsCompanion data) {
    return VehicleSpecRow(
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      engineOilSpec: data.engineOilSpec.present
          ? data.engineOilSpec.value
          : this.engineOilSpec,
      transmissionOilSpec: data.transmissionOilSpec.present
          ? data.transmissionOilSpec.value
          : this.transmissionOilSpec,
      sparkPlugCode: data.sparkPlugCode.present
          ? data.sparkPlugCode.value
          : this.sparkPlugCode,
      frontTireSize: data.frontTireSize.present
          ? data.frontTireSize.value
          : this.frontTireSize,
      rearTireSize: data.rearTireSize.present
          ? data.rearTireSize.value
          : this.rearTireSize,
      batteryType: data.batteryType.present
          ? data.batteryType.value
          : this.batteryType,
      coolantCapacity: data.coolantCapacity.present
          ? data.coolantCapacity.value
          : this.coolantCapacity,
      notes: data.notes.present ? data.notes.value : this.notes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleSpecRow(')
          ..write('vehicleId: $vehicleId, ')
          ..write('engineOilSpec: $engineOilSpec, ')
          ..write('transmissionOilSpec: $transmissionOilSpec, ')
          ..write('sparkPlugCode: $sparkPlugCode, ')
          ..write('frontTireSize: $frontTireSize, ')
          ..write('rearTireSize: $rearTireSize, ')
          ..write('batteryType: $batteryType, ')
          ..write('coolantCapacity: $coolantCapacity, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    vehicleId,
    engineOilSpec,
    transmissionOilSpec,
    sparkPlugCode,
    frontTireSize,
    rearTireSize,
    batteryType,
    coolantCapacity,
    notes,
    updatedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleSpecRow &&
          other.vehicleId == this.vehicleId &&
          other.engineOilSpec == this.engineOilSpec &&
          other.transmissionOilSpec == this.transmissionOilSpec &&
          other.sparkPlugCode == this.sparkPlugCode &&
          other.frontTireSize == this.frontTireSize &&
          other.rearTireSize == this.rearTireSize &&
          other.batteryType == this.batteryType &&
          other.coolantCapacity == this.coolantCapacity &&
          other.notes == this.notes &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus);
}

class VehicleSpecsCompanion extends UpdateCompanion<VehicleSpecRow> {
  final Value<String> vehicleId;
  final Value<String?> engineOilSpec;
  final Value<String?> transmissionOilSpec;
  final Value<String?> sparkPlugCode;
  final Value<String?> frontTireSize;
  final Value<String?> rearTireSize;
  final Value<String?> batteryType;
  final Value<String?> coolantCapacity;
  final Value<String?> notes;
  final Value<DateTime?> updatedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const VehicleSpecsCompanion({
    this.vehicleId = const Value.absent(),
    this.engineOilSpec = const Value.absent(),
    this.transmissionOilSpec = const Value.absent(),
    this.sparkPlugCode = const Value.absent(),
    this.frontTireSize = const Value.absent(),
    this.rearTireSize = const Value.absent(),
    this.batteryType = const Value.absent(),
    this.coolantCapacity = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleSpecsCompanion.insert({
    required String vehicleId,
    this.engineOilSpec = const Value.absent(),
    this.transmissionOilSpec = const Value.absent(),
    this.sparkPlugCode = const Value.absent(),
    this.frontTireSize = const Value.absent(),
    this.rearTireSize = const Value.absent(),
    this.batteryType = const Value.absent(),
    this.coolantCapacity = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : vehicleId = Value(vehicleId);
  static Insertable<VehicleSpecRow> custom({
    Expression<String>? vehicleId,
    Expression<String>? engineOilSpec,
    Expression<String>? transmissionOilSpec,
    Expression<String>? sparkPlugCode,
    Expression<String>? frontTireSize,
    Expression<String>? rearTireSize,
    Expression<String>? batteryType,
    Expression<String>? coolantCapacity,
    Expression<String>? notes,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (engineOilSpec != null) 'engine_oil_spec': engineOilSpec,
      if (transmissionOilSpec != null)
        'transmission_oil_spec': transmissionOilSpec,
      if (sparkPlugCode != null) 'spark_plug_code': sparkPlugCode,
      if (frontTireSize != null) 'front_tire_size': frontTireSize,
      if (rearTireSize != null) 'rear_tire_size': rearTireSize,
      if (batteryType != null) 'battery_type': batteryType,
      if (coolantCapacity != null) 'coolant_capacity': coolantCapacity,
      if (notes != null) 'notes': notes,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleSpecsCompanion copyWith({
    Value<String>? vehicleId,
    Value<String?>? engineOilSpec,
    Value<String?>? transmissionOilSpec,
    Value<String?>? sparkPlugCode,
    Value<String?>? frontTireSize,
    Value<String?>? rearTireSize,
    Value<String?>? batteryType,
    Value<String?>? coolantCapacity,
    Value<String?>? notes,
    Value<DateTime?>? updatedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return VehicleSpecsCompanion(
      vehicleId: vehicleId ?? this.vehicleId,
      engineOilSpec: engineOilSpec ?? this.engineOilSpec,
      transmissionOilSpec: transmissionOilSpec ?? this.transmissionOilSpec,
      sparkPlugCode: sparkPlugCode ?? this.sparkPlugCode,
      frontTireSize: frontTireSize ?? this.frontTireSize,
      rearTireSize: rearTireSize ?? this.rearTireSize,
      batteryType: batteryType ?? this.batteryType,
      coolantCapacity: coolantCapacity ?? this.coolantCapacity,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (engineOilSpec.present) {
      map['engine_oil_spec'] = Variable<String>(engineOilSpec.value);
    }
    if (transmissionOilSpec.present) {
      map['transmission_oil_spec'] = Variable<String>(
        transmissionOilSpec.value,
      );
    }
    if (sparkPlugCode.present) {
      map['spark_plug_code'] = Variable<String>(sparkPlugCode.value);
    }
    if (frontTireSize.present) {
      map['front_tire_size'] = Variable<String>(frontTireSize.value);
    }
    if (rearTireSize.present) {
      map['rear_tire_size'] = Variable<String>(rearTireSize.value);
    }
    if (batteryType.present) {
      map['battery_type'] = Variable<String>(batteryType.value);
    }
    if (coolantCapacity.present) {
      map['coolant_capacity'] = Variable<String>(coolantCapacity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleSpecsCompanion(')
          ..write('vehicleId: $vehicleId, ')
          ..write('engineOilSpec: $engineOilSpec, ')
          ..write('transmissionOilSpec: $transmissionOilSpec, ')
          ..write('sparkPlugCode: $sparkPlugCode, ')
          ..write('frontTireSize: $frontTireSize, ')
          ..write('rearTireSize: $rearTireSize, ')
          ..write('batteryType: $batteryType, ')
          ..write('coolantCapacity: $coolantCapacity, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrustedWorkshopsTable extends TrustedWorkshops
    with TableInfo<$TrustedWorkshopsTable, TrustedWorkshopRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrustedWorkshopsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _specialtyMeta = const VerificationMeta(
    'specialty',
  );
  @override
  late final GeneratedColumn<String> specialty = GeneratedColumn<String>(
    'specialty',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressOrMapsUrlMeta = const VerificationMeta(
    'addressOrMapsUrl',
  );
  @override
  late final GeneratedColumn<String> addressOrMapsUrl = GeneratedColumn<String>(
    'address_or_maps_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    name,
    specialty,
    addressOrMapsUrl,
    phoneNumber,
    rating,
    notes,
    createdAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trusted_workshops';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrustedWorkshopRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('specialty')) {
      context.handle(
        _specialtyMeta,
        specialty.isAcceptableOrUnknown(data['specialty']!, _specialtyMeta),
      );
    }
    if (data.containsKey('address_or_maps_url')) {
      context.handle(
        _addressOrMapsUrlMeta,
        addressOrMapsUrl.isAcceptableOrUnknown(
          data['address_or_maps_url']!,
          _addressOrMapsUrlMeta,
        ),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrustedWorkshopRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrustedWorkshopRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      specialty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}specialty'],
      ),
      addressOrMapsUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_or_maps_url'],
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $TrustedWorkshopsTable createAlias(String alias) {
    return $TrustedWorkshopsTable(attachedDatabase, alias);
  }
}

class TrustedWorkshopRow extends DataClass
    implements Insertable<TrustedWorkshopRow> {
  final String id;
  final String vehicleId;
  final String name;
  final String? specialty;
  final String? addressOrMapsUrl;
  final String? phoneNumber;
  final int rating;
  final String? notes;
  final DateTime? createdAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const TrustedWorkshopRow({
    required this.id,
    required this.vehicleId,
    required this.name,
    this.specialty,
    this.addressOrMapsUrl,
    this.phoneNumber,
    required this.rating,
    this.notes,
    this.createdAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || specialty != null) {
      map['specialty'] = Variable<String>(specialty);
    }
    if (!nullToAbsent || addressOrMapsUrl != null) {
      map['address_or_maps_url'] = Variable<String>(addressOrMapsUrl);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    map['rating'] = Variable<int>(rating);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  TrustedWorkshopsCompanion toCompanion(bool nullToAbsent) {
    return TrustedWorkshopsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      name: Value(name),
      specialty: specialty == null && nullToAbsent
          ? const Value.absent()
          : Value(specialty),
      addressOrMapsUrl: addressOrMapsUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(addressOrMapsUrl),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      rating: Value(rating),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory TrustedWorkshopRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrustedWorkshopRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      name: serializer.fromJson<String>(json['name']),
      specialty: serializer.fromJson<String?>(json['specialty']),
      addressOrMapsUrl: serializer.fromJson<String?>(json['addressOrMapsUrl']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      rating: serializer.fromJson<int>(json['rating']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'name': serializer.toJson<String>(name),
      'specialty': serializer.toJson<String?>(specialty),
      'addressOrMapsUrl': serializer.toJson<String?>(addressOrMapsUrl),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'rating': serializer.toJson<int>(rating),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  TrustedWorkshopRow copyWith({
    String? id,
    String? vehicleId,
    String? name,
    Value<String?> specialty = const Value.absent(),
    Value<String?> addressOrMapsUrl = const Value.absent(),
    Value<String?> phoneNumber = const Value.absent(),
    int? rating,
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => TrustedWorkshopRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    name: name ?? this.name,
    specialty: specialty.present ? specialty.value : this.specialty,
    addressOrMapsUrl: addressOrMapsUrl.present
        ? addressOrMapsUrl.value
        : this.addressOrMapsUrl,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    rating: rating ?? this.rating,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  TrustedWorkshopRow copyWithCompanion(TrustedWorkshopsCompanion data) {
    return TrustedWorkshopRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      name: data.name.present ? data.name.value : this.name,
      specialty: data.specialty.present ? data.specialty.value : this.specialty,
      addressOrMapsUrl: data.addressOrMapsUrl.present
          ? data.addressOrMapsUrl.value
          : this.addressOrMapsUrl,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      rating: data.rating.present ? data.rating.value : this.rating,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrustedWorkshopRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('name: $name, ')
          ..write('specialty: $specialty, ')
          ..write('addressOrMapsUrl: $addressOrMapsUrl, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    name,
    specialty,
    addressOrMapsUrl,
    phoneNumber,
    rating,
    notes,
    createdAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrustedWorkshopRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.name == this.name &&
          other.specialty == this.specialty &&
          other.addressOrMapsUrl == this.addressOrMapsUrl &&
          other.phoneNumber == this.phoneNumber &&
          other.rating == this.rating &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class TrustedWorkshopsCompanion extends UpdateCompanion<TrustedWorkshopRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> name;
  final Value<String?> specialty;
  final Value<String?> addressOrMapsUrl;
  final Value<String?> phoneNumber;
  final Value<int> rating;
  final Value<String?> notes;
  final Value<DateTime?> createdAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const TrustedWorkshopsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.name = const Value.absent(),
    this.specialty = const Value.absent(),
    this.addressOrMapsUrl = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrustedWorkshopsCompanion.insert({
    required String id,
    required String vehicleId,
    required String name,
    this.specialty = const Value.absent(),
    this.addressOrMapsUrl = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       name = Value(name);
  static Insertable<TrustedWorkshopRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? name,
    Expression<String>? specialty,
    Expression<String>? addressOrMapsUrl,
    Expression<String>? phoneNumber,
    Expression<int>? rating,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (name != null) 'name': name,
      if (specialty != null) 'specialty': specialty,
      if (addressOrMapsUrl != null) 'address_or_maps_url': addressOrMapsUrl,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (rating != null) 'rating': rating,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrustedWorkshopsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? name,
    Value<String?>? specialty,
    Value<String?>? addressOrMapsUrl,
    Value<String?>? phoneNumber,
    Value<int>? rating,
    Value<String?>? notes,
    Value<DateTime?>? createdAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return TrustedWorkshopsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      addressOrMapsUrl: addressOrMapsUrl ?? this.addressOrMapsUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      rating: rating ?? this.rating,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (specialty.present) {
      map['specialty'] = Variable<String>(specialty.value);
    }
    if (addressOrMapsUrl.present) {
      map['address_or_maps_url'] = Variable<String>(addressOrMapsUrl.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrustedWorkshopsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('name: $name, ')
          ..write('specialty: $specialty, ')
          ..write('addressOrMapsUrl: $addressOrMapsUrl, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleComplaintsTable extends VehicleComplaints
    with TableInfo<$VehicleComplaintsTable, VehicleComplaintRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleComplaintsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _symptomCategoryMeta = const VerificationMeta(
    'symptomCategory',
  );
  @override
  late final GeneratedColumn<String> symptomCategory = GeneratedColumn<String>(
    'symptom_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('medium'),
  );
  static const VerificationMeta _isResolvedMeta = const VerificationMeta(
    'isResolved',
  );
  @override
  late final GeneratedColumn<bool> isResolved = GeneratedColumn<bool>(
    'is_resolved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_resolved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
    'resolved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resolvedLogIdMeta = const VerificationMeta(
    'resolvedLogId',
  );
  @override
  late final GeneratedColumn<String> resolvedLogId = GeneratedColumn<String>(
    'resolved_log_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    title,
    symptomCategory,
    severity,
    isResolved,
    resolvedAt,
    resolvedLogId,
    createdAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_complaints';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleComplaintRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('symptom_category')) {
      context.handle(
        _symptomCategoryMeta,
        symptomCategory.isAcceptableOrUnknown(
          data['symptom_category']!,
          _symptomCategoryMeta,
        ),
      );
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    }
    if (data.containsKey('is_resolved')) {
      context.handle(
        _isResolvedMeta,
        isResolved.isAcceptableOrUnknown(data['is_resolved']!, _isResolvedMeta),
      );
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    }
    if (data.containsKey('resolved_log_id')) {
      context.handle(
        _resolvedLogIdMeta,
        resolvedLogId.isAcceptableOrUnknown(
          data['resolved_log_id']!,
          _resolvedLogIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleComplaintRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleComplaintRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      symptomCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptom_category'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      isResolved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_resolved'],
      )!,
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at'],
      ),
      resolvedLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolved_log_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $VehicleComplaintsTable createAlias(String alias) {
    return $VehicleComplaintsTable(attachedDatabase, alias);
  }
}

class VehicleComplaintRow extends DataClass
    implements Insertable<VehicleComplaintRow> {
  final String id;
  final String vehicleId;
  final String title;
  final String symptomCategory;
  final String severity;
  final bool isResolved;
  final DateTime? resolvedAt;
  final String? resolvedLogId;
  final DateTime? createdAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const VehicleComplaintRow({
    required this.id,
    required this.vehicleId,
    required this.title,
    required this.symptomCategory,
    required this.severity,
    required this.isResolved,
    this.resolvedAt,
    this.resolvedLogId,
    this.createdAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['title'] = Variable<String>(title);
    map['symptom_category'] = Variable<String>(symptomCategory);
    map['severity'] = Variable<String>(severity);
    map['is_resolved'] = Variable<bool>(isResolved);
    if (!nullToAbsent || resolvedAt != null) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt);
    }
    if (!nullToAbsent || resolvedLogId != null) {
      map['resolved_log_id'] = Variable<String>(resolvedLogId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  VehicleComplaintsCompanion toCompanion(bool nullToAbsent) {
    return VehicleComplaintsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      title: Value(title),
      symptomCategory: Value(symptomCategory),
      severity: Value(severity),
      isResolved: Value(isResolved),
      resolvedAt: resolvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAt),
      resolvedLogId: resolvedLogId == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedLogId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory VehicleComplaintRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleComplaintRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      title: serializer.fromJson<String>(json['title']),
      symptomCategory: serializer.fromJson<String>(json['symptomCategory']),
      severity: serializer.fromJson<String>(json['severity']),
      isResolved: serializer.fromJson<bool>(json['isResolved']),
      resolvedAt: serializer.fromJson<DateTime?>(json['resolvedAt']),
      resolvedLogId: serializer.fromJson<String?>(json['resolvedLogId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'title': serializer.toJson<String>(title),
      'symptomCategory': serializer.toJson<String>(symptomCategory),
      'severity': serializer.toJson<String>(severity),
      'isResolved': serializer.toJson<bool>(isResolved),
      'resolvedAt': serializer.toJson<DateTime?>(resolvedAt),
      'resolvedLogId': serializer.toJson<String?>(resolvedLogId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  VehicleComplaintRow copyWith({
    String? id,
    String? vehicleId,
    String? title,
    String? symptomCategory,
    String? severity,
    bool? isResolved,
    Value<DateTime?> resolvedAt = const Value.absent(),
    Value<String?> resolvedLogId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => VehicleComplaintRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    title: title ?? this.title,
    symptomCategory: symptomCategory ?? this.symptomCategory,
    severity: severity ?? this.severity,
    isResolved: isResolved ?? this.isResolved,
    resolvedAt: resolvedAt.present ? resolvedAt.value : this.resolvedAt,
    resolvedLogId: resolvedLogId.present
        ? resolvedLogId.value
        : this.resolvedLogId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  VehicleComplaintRow copyWithCompanion(VehicleComplaintsCompanion data) {
    return VehicleComplaintRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      title: data.title.present ? data.title.value : this.title,
      symptomCategory: data.symptomCategory.present
          ? data.symptomCategory.value
          : this.symptomCategory,
      severity: data.severity.present ? data.severity.value : this.severity,
      isResolved: data.isResolved.present
          ? data.isResolved.value
          : this.isResolved,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
      resolvedLogId: data.resolvedLogId.present
          ? data.resolvedLogId.value
          : this.resolvedLogId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleComplaintRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('title: $title, ')
          ..write('symptomCategory: $symptomCategory, ')
          ..write('severity: $severity, ')
          ..write('isResolved: $isResolved, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('resolvedLogId: $resolvedLogId, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    title,
    symptomCategory,
    severity,
    isResolved,
    resolvedAt,
    resolvedLogId,
    createdAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleComplaintRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.title == this.title &&
          other.symptomCategory == this.symptomCategory &&
          other.severity == this.severity &&
          other.isResolved == this.isResolved &&
          other.resolvedAt == this.resolvedAt &&
          other.resolvedLogId == this.resolvedLogId &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class VehicleComplaintsCompanion extends UpdateCompanion<VehicleComplaintRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> title;
  final Value<String> symptomCategory;
  final Value<String> severity;
  final Value<bool> isResolved;
  final Value<DateTime?> resolvedAt;
  final Value<String?> resolvedLogId;
  final Value<DateTime?> createdAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const VehicleComplaintsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.title = const Value.absent(),
    this.symptomCategory = const Value.absent(),
    this.severity = const Value.absent(),
    this.isResolved = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.resolvedLogId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleComplaintsCompanion.insert({
    required String id,
    required String vehicleId,
    required String title,
    this.symptomCategory = const Value.absent(),
    this.severity = const Value.absent(),
    this.isResolved = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.resolvedLogId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       title = Value(title);
  static Insertable<VehicleComplaintRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? title,
    Expression<String>? symptomCategory,
    Expression<String>? severity,
    Expression<bool>? isResolved,
    Expression<DateTime>? resolvedAt,
    Expression<String>? resolvedLogId,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (title != null) 'title': title,
      if (symptomCategory != null) 'symptom_category': symptomCategory,
      if (severity != null) 'severity': severity,
      if (isResolved != null) 'is_resolved': isResolved,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
      if (resolvedLogId != null) 'resolved_log_id': resolvedLogId,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleComplaintsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? title,
    Value<String>? symptomCategory,
    Value<String>? severity,
    Value<bool>? isResolved,
    Value<DateTime?>? resolvedAt,
    Value<String?>? resolvedLogId,
    Value<DateTime?>? createdAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return VehicleComplaintsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      title: title ?? this.title,
      symptomCategory: symptomCategory ?? this.symptomCategory,
      severity: severity ?? this.severity,
      isResolved: isResolved ?? this.isResolved,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      resolvedLogId: resolvedLogId ?? this.resolvedLogId,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (symptomCategory.present) {
      map['symptom_category'] = Variable<String>(symptomCategory.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (isResolved.present) {
      map['is_resolved'] = Variable<bool>(isResolved.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    if (resolvedLogId.present) {
      map['resolved_log_id'] = Variable<String>(resolvedLogId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleComplaintsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('title: $title, ')
          ..write('symptomCategory: $symptomCategory, ')
          ..write('severity: $severity, ')
          ..write('isResolved: $isResolved, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('resolvedLogId: $resolvedLogId, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MaintenanceRulesTable extends MaintenanceRules
    with TableInfo<$MaintenanceRulesTable, MaintenanceRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaintenanceRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _partNameMeta = const VerificationMeta(
    'partName',
  );
  @override
  late final GeneratedColumn<String> partName = GeneratedColumn<String>(
    'part_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalKmMeta = const VerificationMeta(
    'intervalKm',
  );
  @override
  late final GeneratedColumn<int> intervalKm = GeneratedColumn<int>(
    'interval_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intervalMonthsMeta = const VerificationMeta(
    'intervalMonths',
  );
  @override
  late final GeneratedColumn<int> intervalMonths = GeneratedColumn<int>(
    'interval_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastServiceOdometerMeta =
      const VerificationMeta('lastServiceOdometer');
  @override
  late final GeneratedColumn<int> lastServiceOdometer = GeneratedColumn<int>(
    'last_service_odometer',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastServiceDateMeta = const VerificationMeta(
    'lastServiceDate',
  );
  @override
  late final GeneratedColumn<String> lastServiceDate = GeneratedColumn<String>(
    'last_service_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    partName,
    intervalKm,
    intervalMonths,
    lastServiceOdometer,
    lastServiceDate,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaintenanceRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('part_name')) {
      context.handle(
        _partNameMeta,
        partName.isAcceptableOrUnknown(data['part_name']!, _partNameMeta),
      );
    } else if (isInserting) {
      context.missing(_partNameMeta);
    }
    if (data.containsKey('interval_km')) {
      context.handle(
        _intervalKmMeta,
        intervalKm.isAcceptableOrUnknown(data['interval_km']!, _intervalKmMeta),
      );
    }
    if (data.containsKey('interval_months')) {
      context.handle(
        _intervalMonthsMeta,
        intervalMonths.isAcceptableOrUnknown(
          data['interval_months']!,
          _intervalMonthsMeta,
        ),
      );
    }
    if (data.containsKey('last_service_odometer')) {
      context.handle(
        _lastServiceOdometerMeta,
        lastServiceOdometer.isAcceptableOrUnknown(
          data['last_service_odometer']!,
          _lastServiceOdometerMeta,
        ),
      );
    }
    if (data.containsKey('last_service_date')) {
      context.handle(
        _lastServiceDateMeta,
        lastServiceDate.isAcceptableOrUnknown(
          data['last_service_date']!,
          _lastServiceDateMeta,
        ),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaintenanceRuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceRuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      partName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_name'],
      )!,
      intervalKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_km'],
      ),
      intervalMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_months'],
      ),
      lastServiceOdometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_service_odometer'],
      ),
      lastServiceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_service_date'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $MaintenanceRulesTable createAlias(String alias) {
    return $MaintenanceRulesTable(attachedDatabase, alias);
  }
}

class MaintenanceRuleRow extends DataClass
    implements Insertable<MaintenanceRuleRow> {
  final String id;
  final String vehicleId;
  final String partName;
  final int? intervalKm;
  final int? intervalMonths;
  final int? lastServiceOdometer;
  final String? lastServiceDate;
  final String syncStatus;
  final DateTime? deletedAt;
  const MaintenanceRuleRow({
    required this.id,
    required this.vehicleId,
    required this.partName,
    this.intervalKm,
    this.intervalMonths,
    this.lastServiceOdometer,
    this.lastServiceDate,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['part_name'] = Variable<String>(partName);
    if (!nullToAbsent || intervalKm != null) {
      map['interval_km'] = Variable<int>(intervalKm);
    }
    if (!nullToAbsent || intervalMonths != null) {
      map['interval_months'] = Variable<int>(intervalMonths);
    }
    if (!nullToAbsent || lastServiceOdometer != null) {
      map['last_service_odometer'] = Variable<int>(lastServiceOdometer);
    }
    if (!nullToAbsent || lastServiceDate != null) {
      map['last_service_date'] = Variable<String>(lastServiceDate);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  MaintenanceRulesCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceRulesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      partName: Value(partName),
      intervalKm: intervalKm == null && nullToAbsent
          ? const Value.absent()
          : Value(intervalKm),
      intervalMonths: intervalMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(intervalMonths),
      lastServiceOdometer: lastServiceOdometer == null && nullToAbsent
          ? const Value.absent()
          : Value(lastServiceOdometer),
      lastServiceDate: lastServiceDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastServiceDate),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory MaintenanceRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceRuleRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      partName: serializer.fromJson<String>(json['partName']),
      intervalKm: serializer.fromJson<int?>(json['intervalKm']),
      intervalMonths: serializer.fromJson<int?>(json['intervalMonths']),
      lastServiceOdometer: serializer.fromJson<int?>(
        json['lastServiceOdometer'],
      ),
      lastServiceDate: serializer.fromJson<String?>(json['lastServiceDate']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'partName': serializer.toJson<String>(partName),
      'intervalKm': serializer.toJson<int?>(intervalKm),
      'intervalMonths': serializer.toJson<int?>(intervalMonths),
      'lastServiceOdometer': serializer.toJson<int?>(lastServiceOdometer),
      'lastServiceDate': serializer.toJson<String?>(lastServiceDate),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  MaintenanceRuleRow copyWith({
    String? id,
    String? vehicleId,
    String? partName,
    Value<int?> intervalKm = const Value.absent(),
    Value<int?> intervalMonths = const Value.absent(),
    Value<int?> lastServiceOdometer = const Value.absent(),
    Value<String?> lastServiceDate = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => MaintenanceRuleRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    partName: partName ?? this.partName,
    intervalKm: intervalKm.present ? intervalKm.value : this.intervalKm,
    intervalMonths: intervalMonths.present
        ? intervalMonths.value
        : this.intervalMonths,
    lastServiceOdometer: lastServiceOdometer.present
        ? lastServiceOdometer.value
        : this.lastServiceOdometer,
    lastServiceDate: lastServiceDate.present
        ? lastServiceDate.value
        : this.lastServiceDate,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  MaintenanceRuleRow copyWithCompanion(MaintenanceRulesCompanion data) {
    return MaintenanceRuleRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      partName: data.partName.present ? data.partName.value : this.partName,
      intervalKm: data.intervalKm.present
          ? data.intervalKm.value
          : this.intervalKm,
      intervalMonths: data.intervalMonths.present
          ? data.intervalMonths.value
          : this.intervalMonths,
      lastServiceOdometer: data.lastServiceOdometer.present
          ? data.lastServiceOdometer.value
          : this.lastServiceOdometer,
      lastServiceDate: data.lastServiceDate.present
          ? data.lastServiceDate.value
          : this.lastServiceDate,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceRuleRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('partName: $partName, ')
          ..write('intervalKm: $intervalKm, ')
          ..write('intervalMonths: $intervalMonths, ')
          ..write('lastServiceOdometer: $lastServiceOdometer, ')
          ..write('lastServiceDate: $lastServiceDate, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    partName,
    intervalKm,
    intervalMonths,
    lastServiceOdometer,
    lastServiceDate,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceRuleRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.partName == this.partName &&
          other.intervalKm == this.intervalKm &&
          other.intervalMonths == this.intervalMonths &&
          other.lastServiceOdometer == this.lastServiceOdometer &&
          other.lastServiceDate == this.lastServiceDate &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class MaintenanceRulesCompanion extends UpdateCompanion<MaintenanceRuleRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> partName;
  final Value<int?> intervalKm;
  final Value<int?> intervalMonths;
  final Value<int?> lastServiceOdometer;
  final Value<String?> lastServiceDate;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const MaintenanceRulesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.partName = const Value.absent(),
    this.intervalKm = const Value.absent(),
    this.intervalMonths = const Value.absent(),
    this.lastServiceOdometer = const Value.absent(),
    this.lastServiceDate = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MaintenanceRulesCompanion.insert({
    required String id,
    required String vehicleId,
    required String partName,
    this.intervalKm = const Value.absent(),
    this.intervalMonths = const Value.absent(),
    this.lastServiceOdometer = const Value.absent(),
    this.lastServiceDate = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       partName = Value(partName);
  static Insertable<MaintenanceRuleRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? partName,
    Expression<int>? intervalKm,
    Expression<int>? intervalMonths,
    Expression<int>? lastServiceOdometer,
    Expression<String>? lastServiceDate,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (partName != null) 'part_name': partName,
      if (intervalKm != null) 'interval_km': intervalKm,
      if (intervalMonths != null) 'interval_months': intervalMonths,
      if (lastServiceOdometer != null)
        'last_service_odometer': lastServiceOdometer,
      if (lastServiceDate != null) 'last_service_date': lastServiceDate,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MaintenanceRulesCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? partName,
    Value<int?>? intervalKm,
    Value<int?>? intervalMonths,
    Value<int?>? lastServiceOdometer,
    Value<String?>? lastServiceDate,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return MaintenanceRulesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      partName: partName ?? this.partName,
      intervalKm: intervalKm ?? this.intervalKm,
      intervalMonths: intervalMonths ?? this.intervalMonths,
      lastServiceOdometer: lastServiceOdometer ?? this.lastServiceOdometer,
      lastServiceDate: lastServiceDate ?? this.lastServiceDate,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (partName.present) {
      map['part_name'] = Variable<String>(partName.value);
    }
    if (intervalKm.present) {
      map['interval_km'] = Variable<int>(intervalKm.value);
    }
    if (intervalMonths.present) {
      map['interval_months'] = Variable<int>(intervalMonths.value);
    }
    if (lastServiceOdometer.present) {
      map['last_service_odometer'] = Variable<int>(lastServiceOdometer.value);
    }
    if (lastServiceDate.present) {
      map['last_service_date'] = Variable<String>(lastServiceDate.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceRulesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('partName: $partName, ')
          ..write('intervalKm: $intervalKm, ')
          ..write('intervalMonths: $intervalMonths, ')
          ..write('lastServiceOdometer: $lastServiceOdometer, ')
          ..write('lastServiceDate: $lastServiceDate, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MaintenanceLogsTable extends MaintenanceLogs
    with TableInfo<$MaintenanceLogsTable, MaintenanceLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaintenanceLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _serviceDateMeta = const VerificationMeta(
    'serviceDate',
  );
  @override
  late final GeneratedColumn<String> serviceDate = GeneratedColumn<String>(
    'service_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerMeta = const VerificationMeta(
    'odometer',
  );
  @override
  late final GeneratedColumn<int> odometer = GeneratedColumn<int>(
    'odometer',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workshopNameMeta = const VerificationMeta(
    'workshopName',
  );
  @override
  late final GeneratedColumn<String> workshopName = GeneratedColumn<String>(
    'workshop_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalCostMeta = const VerificationMeta(
    'totalCost',
  );
  @override
  late final GeneratedColumn<double> totalCost = GeneratedColumn<double>(
    'total_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _receiptImageUrlMeta = const VerificationMeta(
    'receiptImageUrl',
  );
  @override
  late final GeneratedColumn<String> receiptImageUrl = GeneratedColumn<String>(
    'receipt_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    serviceDate,
    odometer,
    workshopName,
    totalCost,
    receiptImageUrl,
    notes,
    createdAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaintenanceLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('service_date')) {
      context.handle(
        _serviceDateMeta,
        serviceDate.isAcceptableOrUnknown(
          data['service_date']!,
          _serviceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceDateMeta);
    }
    if (data.containsKey('odometer')) {
      context.handle(
        _odometerMeta,
        odometer.isAcceptableOrUnknown(data['odometer']!, _odometerMeta),
      );
    } else if (isInserting) {
      context.missing(_odometerMeta);
    }
    if (data.containsKey('workshop_name')) {
      context.handle(
        _workshopNameMeta,
        workshopName.isAcceptableOrUnknown(
          data['workshop_name']!,
          _workshopNameMeta,
        ),
      );
    }
    if (data.containsKey('total_cost')) {
      context.handle(
        _totalCostMeta,
        totalCost.isAcceptableOrUnknown(data['total_cost']!, _totalCostMeta),
      );
    }
    if (data.containsKey('receipt_image_url')) {
      context.handle(
        _receiptImageUrlMeta,
        receiptImageUrl.isAcceptableOrUnknown(
          data['receipt_image_url']!,
          _receiptImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaintenanceLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      serviceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_date'],
      )!,
      odometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer'],
      )!,
      workshopName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workshop_name'],
      ),
      totalCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_cost'],
      )!,
      receiptImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_image_url'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $MaintenanceLogsTable createAlias(String alias) {
    return $MaintenanceLogsTable(attachedDatabase, alias);
  }
}

class MaintenanceLogRow extends DataClass
    implements Insertable<MaintenanceLogRow> {
  final String id;
  final String vehicleId;
  final String serviceDate;
  final int odometer;
  final String? workshopName;
  final double totalCost;
  final String? receiptImageUrl;
  final String? notes;
  final DateTime? createdAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const MaintenanceLogRow({
    required this.id,
    required this.vehicleId,
    required this.serviceDate,
    required this.odometer,
    this.workshopName,
    required this.totalCost,
    this.receiptImageUrl,
    this.notes,
    this.createdAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['service_date'] = Variable<String>(serviceDate);
    map['odometer'] = Variable<int>(odometer);
    if (!nullToAbsent || workshopName != null) {
      map['workshop_name'] = Variable<String>(workshopName);
    }
    map['total_cost'] = Variable<double>(totalCost);
    if (!nullToAbsent || receiptImageUrl != null) {
      map['receipt_image_url'] = Variable<String>(receiptImageUrl);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  MaintenanceLogsCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceLogsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      serviceDate: Value(serviceDate),
      odometer: Value(odometer),
      workshopName: workshopName == null && nullToAbsent
          ? const Value.absent()
          : Value(workshopName),
      totalCost: Value(totalCost),
      receiptImageUrl: receiptImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptImageUrl),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory MaintenanceLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceLogRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      serviceDate: serializer.fromJson<String>(json['serviceDate']),
      odometer: serializer.fromJson<int>(json['odometer']),
      workshopName: serializer.fromJson<String?>(json['workshopName']),
      totalCost: serializer.fromJson<double>(json['totalCost']),
      receiptImageUrl: serializer.fromJson<String?>(json['receiptImageUrl']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'serviceDate': serializer.toJson<String>(serviceDate),
      'odometer': serializer.toJson<int>(odometer),
      'workshopName': serializer.toJson<String?>(workshopName),
      'totalCost': serializer.toJson<double>(totalCost),
      'receiptImageUrl': serializer.toJson<String?>(receiptImageUrl),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  MaintenanceLogRow copyWith({
    String? id,
    String? vehicleId,
    String? serviceDate,
    int? odometer,
    Value<String?> workshopName = const Value.absent(),
    double? totalCost,
    Value<String?> receiptImageUrl = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => MaintenanceLogRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    serviceDate: serviceDate ?? this.serviceDate,
    odometer: odometer ?? this.odometer,
    workshopName: workshopName.present ? workshopName.value : this.workshopName,
    totalCost: totalCost ?? this.totalCost,
    receiptImageUrl: receiptImageUrl.present
        ? receiptImageUrl.value
        : this.receiptImageUrl,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  MaintenanceLogRow copyWithCompanion(MaintenanceLogsCompanion data) {
    return MaintenanceLogRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      serviceDate: data.serviceDate.present
          ? data.serviceDate.value
          : this.serviceDate,
      odometer: data.odometer.present ? data.odometer.value : this.odometer,
      workshopName: data.workshopName.present
          ? data.workshopName.value
          : this.workshopName,
      totalCost: data.totalCost.present ? data.totalCost.value : this.totalCost,
      receiptImageUrl: data.receiptImageUrl.present
          ? data.receiptImageUrl.value
          : this.receiptImageUrl,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceLogRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('odometer: $odometer, ')
          ..write('workshopName: $workshopName, ')
          ..write('totalCost: $totalCost, ')
          ..write('receiptImageUrl: $receiptImageUrl, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    serviceDate,
    odometer,
    workshopName,
    totalCost,
    receiptImageUrl,
    notes,
    createdAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceLogRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.serviceDate == this.serviceDate &&
          other.odometer == this.odometer &&
          other.workshopName == this.workshopName &&
          other.totalCost == this.totalCost &&
          other.receiptImageUrl == this.receiptImageUrl &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class MaintenanceLogsCompanion extends UpdateCompanion<MaintenanceLogRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> serviceDate;
  final Value<int> odometer;
  final Value<String?> workshopName;
  final Value<double> totalCost;
  final Value<String?> receiptImageUrl;
  final Value<String?> notes;
  final Value<DateTime?> createdAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const MaintenanceLogsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.serviceDate = const Value.absent(),
    this.odometer = const Value.absent(),
    this.workshopName = const Value.absent(),
    this.totalCost = const Value.absent(),
    this.receiptImageUrl = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MaintenanceLogsCompanion.insert({
    required String id,
    required String vehicleId,
    required String serviceDate,
    required int odometer,
    this.workshopName = const Value.absent(),
    this.totalCost = const Value.absent(),
    this.receiptImageUrl = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       serviceDate = Value(serviceDate),
       odometer = Value(odometer);
  static Insertable<MaintenanceLogRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? serviceDate,
    Expression<int>? odometer,
    Expression<String>? workshopName,
    Expression<double>? totalCost,
    Expression<String>? receiptImageUrl,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (serviceDate != null) 'service_date': serviceDate,
      if (odometer != null) 'odometer': odometer,
      if (workshopName != null) 'workshop_name': workshopName,
      if (totalCost != null) 'total_cost': totalCost,
      if (receiptImageUrl != null) 'receipt_image_url': receiptImageUrl,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MaintenanceLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? serviceDate,
    Value<int>? odometer,
    Value<String?>? workshopName,
    Value<double>? totalCost,
    Value<String?>? receiptImageUrl,
    Value<String?>? notes,
    Value<DateTime?>? createdAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return MaintenanceLogsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      serviceDate: serviceDate ?? this.serviceDate,
      odometer: odometer ?? this.odometer,
      workshopName: workshopName ?? this.workshopName,
      totalCost: totalCost ?? this.totalCost,
      receiptImageUrl: receiptImageUrl ?? this.receiptImageUrl,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (serviceDate.present) {
      map['service_date'] = Variable<String>(serviceDate.value);
    }
    if (odometer.present) {
      map['odometer'] = Variable<int>(odometer.value);
    }
    if (workshopName.present) {
      map['workshop_name'] = Variable<String>(workshopName.value);
    }
    if (totalCost.present) {
      map['total_cost'] = Variable<double>(totalCost.value);
    }
    if (receiptImageUrl.present) {
      map['receipt_image_url'] = Variable<String>(receiptImageUrl.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceLogsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('odometer: $odometer, ')
          ..write('workshopName: $workshopName, ')
          ..write('totalCost: $totalCost, ')
          ..write('receiptImageUrl: $receiptImageUrl, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MaintenanceLogItemsTable extends MaintenanceLogItems
    with TableInfo<$MaintenanceLogItemsTable, MaintenanceLogItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaintenanceLogItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logIdMeta = const VerificationMeta('logId');
  @override
  late final GeneratedColumn<String> logId = GeneratedColumn<String>(
    'log_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES maintenance_logs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ruleIdMeta = const VerificationMeta('ruleId');
  @override
  late final GeneratedColumn<String> ruleId = GeneratedColumn<String>(
    'rule_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES maintenance_rules (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemTypeMeta = const VerificationMeta(
    'itemType',
  );
  @override
  late final GeneratedColumn<String> itemType = GeneratedColumn<String>(
    'item_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('part'),
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    logId,
    ruleId,
    itemName,
    itemType,
    cost,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_log_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaintenanceLogItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('log_id')) {
      context.handle(
        _logIdMeta,
        logId.isAcceptableOrUnknown(data['log_id']!, _logIdMeta),
      );
    } else if (isInserting) {
      context.missing(_logIdMeta);
    }
    if (data.containsKey('rule_id')) {
      context.handle(
        _ruleIdMeta,
        ruleId.isAcceptableOrUnknown(data['rule_id']!, _ruleIdMeta),
      );
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('item_type')) {
      context.handle(
        _itemTypeMeta,
        itemType.isAcceptableOrUnknown(data['item_type']!, _itemTypeMeta),
      );
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaintenanceLogItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceLogItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      logId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_id'],
      )!,
      ruleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_id'],
      ),
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      itemType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_type'],
      )!,
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      )!,
    );
  }

  @override
  $MaintenanceLogItemsTable createAlias(String alias) {
    return $MaintenanceLogItemsTable(attachedDatabase, alias);
  }
}

class MaintenanceLogItemRow extends DataClass
    implements Insertable<MaintenanceLogItemRow> {
  final String id;
  final String logId;
  final String? ruleId;
  final String itemName;
  final String itemType;
  final double cost;
  const MaintenanceLogItemRow({
    required this.id,
    required this.logId,
    this.ruleId,
    required this.itemName,
    required this.itemType,
    required this.cost,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['log_id'] = Variable<String>(logId);
    if (!nullToAbsent || ruleId != null) {
      map['rule_id'] = Variable<String>(ruleId);
    }
    map['item_name'] = Variable<String>(itemName);
    map['item_type'] = Variable<String>(itemType);
    map['cost'] = Variable<double>(cost);
    return map;
  }

  MaintenanceLogItemsCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceLogItemsCompanion(
      id: Value(id),
      logId: Value(logId),
      ruleId: ruleId == null && nullToAbsent
          ? const Value.absent()
          : Value(ruleId),
      itemName: Value(itemName),
      itemType: Value(itemType),
      cost: Value(cost),
    );
  }

  factory MaintenanceLogItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceLogItemRow(
      id: serializer.fromJson<String>(json['id']),
      logId: serializer.fromJson<String>(json['logId']),
      ruleId: serializer.fromJson<String?>(json['ruleId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      itemType: serializer.fromJson<String>(json['itemType']),
      cost: serializer.fromJson<double>(json['cost']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'logId': serializer.toJson<String>(logId),
      'ruleId': serializer.toJson<String?>(ruleId),
      'itemName': serializer.toJson<String>(itemName),
      'itemType': serializer.toJson<String>(itemType),
      'cost': serializer.toJson<double>(cost),
    };
  }

  MaintenanceLogItemRow copyWith({
    String? id,
    String? logId,
    Value<String?> ruleId = const Value.absent(),
    String? itemName,
    String? itemType,
    double? cost,
  }) => MaintenanceLogItemRow(
    id: id ?? this.id,
    logId: logId ?? this.logId,
    ruleId: ruleId.present ? ruleId.value : this.ruleId,
    itemName: itemName ?? this.itemName,
    itemType: itemType ?? this.itemType,
    cost: cost ?? this.cost,
  );
  MaintenanceLogItemRow copyWithCompanion(MaintenanceLogItemsCompanion data) {
    return MaintenanceLogItemRow(
      id: data.id.present ? data.id.value : this.id,
      logId: data.logId.present ? data.logId.value : this.logId,
      ruleId: data.ruleId.present ? data.ruleId.value : this.ruleId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      itemType: data.itemType.present ? data.itemType.value : this.itemType,
      cost: data.cost.present ? data.cost.value : this.cost,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceLogItemRow(')
          ..write('id: $id, ')
          ..write('logId: $logId, ')
          ..write('ruleId: $ruleId, ')
          ..write('itemName: $itemName, ')
          ..write('itemType: $itemType, ')
          ..write('cost: $cost')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, logId, ruleId, itemName, itemType, cost);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceLogItemRow &&
          other.id == this.id &&
          other.logId == this.logId &&
          other.ruleId == this.ruleId &&
          other.itemName == this.itemName &&
          other.itemType == this.itemType &&
          other.cost == this.cost);
}

class MaintenanceLogItemsCompanion
    extends UpdateCompanion<MaintenanceLogItemRow> {
  final Value<String> id;
  final Value<String> logId;
  final Value<String?> ruleId;
  final Value<String> itemName;
  final Value<String> itemType;
  final Value<double> cost;
  final Value<int> rowid;
  const MaintenanceLogItemsCompanion({
    this.id = const Value.absent(),
    this.logId = const Value.absent(),
    this.ruleId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.itemType = const Value.absent(),
    this.cost = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MaintenanceLogItemsCompanion.insert({
    required String id,
    required String logId,
    this.ruleId = const Value.absent(),
    required String itemName,
    this.itemType = const Value.absent(),
    this.cost = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       logId = Value(logId),
       itemName = Value(itemName);
  static Insertable<MaintenanceLogItemRow> custom({
    Expression<String>? id,
    Expression<String>? logId,
    Expression<String>? ruleId,
    Expression<String>? itemName,
    Expression<String>? itemType,
    Expression<double>? cost,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (logId != null) 'log_id': logId,
      if (ruleId != null) 'rule_id': ruleId,
      if (itemName != null) 'item_name': itemName,
      if (itemType != null) 'item_type': itemType,
      if (cost != null) 'cost': cost,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MaintenanceLogItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? logId,
    Value<String?>? ruleId,
    Value<String>? itemName,
    Value<String>? itemType,
    Value<double>? cost,
    Value<int>? rowid,
  }) {
    return MaintenanceLogItemsCompanion(
      id: id ?? this.id,
      logId: logId ?? this.logId,
      ruleId: ruleId ?? this.ruleId,
      itemName: itemName ?? this.itemName,
      itemType: itemType ?? this.itemType,
      cost: cost ?? this.cost,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (logId.present) {
      map['log_id'] = Variable<String>(logId.value);
    }
    if (ruleId.present) {
      map['rule_id'] = Variable<String>(ruleId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (itemType.present) {
      map['item_type'] = Variable<String>(itemType.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceLogItemsCompanion(')
          ..write('id: $id, ')
          ..write('logId: $logId, ')
          ..write('ruleId: $ruleId, ')
          ..write('itemName: $itemName, ')
          ..write('itemType: $itemType, ')
          ..write('cost: $cost, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FuelLogsTable extends FuelLogs
    with TableInfo<$FuelLogsTable, FuelLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FuelLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _logDateMeta = const VerificationMeta(
    'logDate',
  );
  @override
  late final GeneratedColumn<String> logDate = GeneratedColumn<String>(
    'log_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerMeta = const VerificationMeta(
    'odometer',
  );
  @override
  late final GeneratedColumn<int> odometer = GeneratedColumn<int>(
    'odometer',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _litersMeta = const VerificationMeta('liters');
  @override
  late final GeneratedColumn<double> liters = GeneratedColumn<double>(
    'liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pricePerLiterMeta = const VerificationMeta(
    'pricePerLiter',
  );
  @override
  late final GeneratedColumn<double> pricePerLiter = GeneratedColumn<double>(
    'price_per_liter',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCostMeta = const VerificationMeta(
    'totalCost',
  );
  @override
  late final GeneratedColumn<double> totalCost = GeneratedColumn<double>(
    'total_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFullTankMeta = const VerificationMeta(
    'isFullTank',
  );
  @override
  late final GeneratedColumn<bool> isFullTank = GeneratedColumn<bool>(
    'is_full_tank',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_full_tank" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _fuelTypeMeta = const VerificationMeta(
    'fuelType',
  );
  @override
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
    'fuel_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    logDate,
    odometer,
    liters,
    pricePerLiter,
    totalCost,
    isFullTank,
    fuelType,
    notes,
    createdAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fuel_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FuelLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('log_date')) {
      context.handle(
        _logDateMeta,
        logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta),
      );
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('odometer')) {
      context.handle(
        _odometerMeta,
        odometer.isAcceptableOrUnknown(data['odometer']!, _odometerMeta),
      );
    } else if (isInserting) {
      context.missing(_odometerMeta);
    }
    if (data.containsKey('liters')) {
      context.handle(
        _litersMeta,
        liters.isAcceptableOrUnknown(data['liters']!, _litersMeta),
      );
    } else if (isInserting) {
      context.missing(_litersMeta);
    }
    if (data.containsKey('price_per_liter')) {
      context.handle(
        _pricePerLiterMeta,
        pricePerLiter.isAcceptableOrUnknown(
          data['price_per_liter']!,
          _pricePerLiterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pricePerLiterMeta);
    }
    if (data.containsKey('total_cost')) {
      context.handle(
        _totalCostMeta,
        totalCost.isAcceptableOrUnknown(data['total_cost']!, _totalCostMeta),
      );
    } else if (isInserting) {
      context.missing(_totalCostMeta);
    }
    if (data.containsKey('is_full_tank')) {
      context.handle(
        _isFullTankMeta,
        isFullTank.isAcceptableOrUnknown(
          data['is_full_tank']!,
          _isFullTankMeta,
        ),
      );
    }
    if (data.containsKey('fuel_type')) {
      context.handle(
        _fuelTypeMeta,
        fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FuelLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FuelLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      ),
      logDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_date'],
      )!,
      odometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer'],
      )!,
      liters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}liters'],
      )!,
      pricePerLiter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price_per_liter'],
      )!,
      totalCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_cost'],
      )!,
      isFullTank: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_full_tank'],
      )!,
      fuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_type'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $FuelLogsTable createAlias(String alias) {
    return $FuelLogsTable(attachedDatabase, alias);
  }
}

class FuelLogRow extends DataClass implements Insertable<FuelLogRow> {
  final String id;
  final String? vehicleId;
  final String logDate;
  final int odometer;
  final double liters;
  final double pricePerLiter;
  final double totalCost;
  final bool isFullTank;
  final String? fuelType;
  final String? notes;
  final DateTime? createdAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const FuelLogRow({
    required this.id,
    this.vehicleId,
    required this.logDate,
    required this.odometer,
    required this.liters,
    required this.pricePerLiter,
    required this.totalCost,
    required this.isFullTank,
    this.fuelType,
    this.notes,
    this.createdAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<String>(vehicleId);
    }
    map['log_date'] = Variable<String>(logDate);
    map['odometer'] = Variable<int>(odometer);
    map['liters'] = Variable<double>(liters);
    map['price_per_liter'] = Variable<double>(pricePerLiter);
    map['total_cost'] = Variable<double>(totalCost);
    map['is_full_tank'] = Variable<bool>(isFullTank);
    if (!nullToAbsent || fuelType != null) {
      map['fuel_type'] = Variable<String>(fuelType);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  FuelLogsCompanion toCompanion(bool nullToAbsent) {
    return FuelLogsCompanion(
      id: Value(id),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      logDate: Value(logDate),
      odometer: Value(odometer),
      liters: Value(liters),
      pricePerLiter: Value(pricePerLiter),
      totalCost: Value(totalCost),
      isFullTank: Value(isFullTank),
      fuelType: fuelType == null && nullToAbsent
          ? const Value.absent()
          : Value(fuelType),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory FuelLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FuelLogRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String?>(json['vehicleId']),
      logDate: serializer.fromJson<String>(json['logDate']),
      odometer: serializer.fromJson<int>(json['odometer']),
      liters: serializer.fromJson<double>(json['liters']),
      pricePerLiter: serializer.fromJson<double>(json['pricePerLiter']),
      totalCost: serializer.fromJson<double>(json['totalCost']),
      isFullTank: serializer.fromJson<bool>(json['isFullTank']),
      fuelType: serializer.fromJson<String?>(json['fuelType']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String?>(vehicleId),
      'logDate': serializer.toJson<String>(logDate),
      'odometer': serializer.toJson<int>(odometer),
      'liters': serializer.toJson<double>(liters),
      'pricePerLiter': serializer.toJson<double>(pricePerLiter),
      'totalCost': serializer.toJson<double>(totalCost),
      'isFullTank': serializer.toJson<bool>(isFullTank),
      'fuelType': serializer.toJson<String?>(fuelType),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  FuelLogRow copyWith({
    String? id,
    Value<String?> vehicleId = const Value.absent(),
    String? logDate,
    int? odometer,
    double? liters,
    double? pricePerLiter,
    double? totalCost,
    bool? isFullTank,
    Value<String?> fuelType = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => FuelLogRow(
    id: id ?? this.id,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    logDate: logDate ?? this.logDate,
    odometer: odometer ?? this.odometer,
    liters: liters ?? this.liters,
    pricePerLiter: pricePerLiter ?? this.pricePerLiter,
    totalCost: totalCost ?? this.totalCost,
    isFullTank: isFullTank ?? this.isFullTank,
    fuelType: fuelType.present ? fuelType.value : this.fuelType,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  FuelLogRow copyWithCompanion(FuelLogsCompanion data) {
    return FuelLogRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      odometer: data.odometer.present ? data.odometer.value : this.odometer,
      liters: data.liters.present ? data.liters.value : this.liters,
      pricePerLiter: data.pricePerLiter.present
          ? data.pricePerLiter.value
          : this.pricePerLiter,
      totalCost: data.totalCost.present ? data.totalCost.value : this.totalCost,
      isFullTank: data.isFullTank.present
          ? data.isFullTank.value
          : this.isFullTank,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FuelLogRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('logDate: $logDate, ')
          ..write('odometer: $odometer, ')
          ..write('liters: $liters, ')
          ..write('pricePerLiter: $pricePerLiter, ')
          ..write('totalCost: $totalCost, ')
          ..write('isFullTank: $isFullTank, ')
          ..write('fuelType: $fuelType, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    logDate,
    odometer,
    liters,
    pricePerLiter,
    totalCost,
    isFullTank,
    fuelType,
    notes,
    createdAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FuelLogRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.logDate == this.logDate &&
          other.odometer == this.odometer &&
          other.liters == this.liters &&
          other.pricePerLiter == this.pricePerLiter &&
          other.totalCost == this.totalCost &&
          other.isFullTank == this.isFullTank &&
          other.fuelType == this.fuelType &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class FuelLogsCompanion extends UpdateCompanion<FuelLogRow> {
  final Value<String> id;
  final Value<String?> vehicleId;
  final Value<String> logDate;
  final Value<int> odometer;
  final Value<double> liters;
  final Value<double> pricePerLiter;
  final Value<double> totalCost;
  final Value<bool> isFullTank;
  final Value<String?> fuelType;
  final Value<String?> notes;
  final Value<DateTime?> createdAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const FuelLogsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.logDate = const Value.absent(),
    this.odometer = const Value.absent(),
    this.liters = const Value.absent(),
    this.pricePerLiter = const Value.absent(),
    this.totalCost = const Value.absent(),
    this.isFullTank = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FuelLogsCompanion.insert({
    required String id,
    this.vehicleId = const Value.absent(),
    required String logDate,
    required int odometer,
    required double liters,
    required double pricePerLiter,
    required double totalCost,
    this.isFullTank = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       logDate = Value(logDate),
       odometer = Value(odometer),
       liters = Value(liters),
       pricePerLiter = Value(pricePerLiter),
       totalCost = Value(totalCost);
  static Insertable<FuelLogRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? logDate,
    Expression<int>? odometer,
    Expression<double>? liters,
    Expression<double>? pricePerLiter,
    Expression<double>? totalCost,
    Expression<bool>? isFullTank,
    Expression<String>? fuelType,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (logDate != null) 'log_date': logDate,
      if (odometer != null) 'odometer': odometer,
      if (liters != null) 'liters': liters,
      if (pricePerLiter != null) 'price_per_liter': pricePerLiter,
      if (totalCost != null) 'total_cost': totalCost,
      if (isFullTank != null) 'is_full_tank': isFullTank,
      if (fuelType != null) 'fuel_type': fuelType,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FuelLogsCompanion copyWith({
    Value<String>? id,
    Value<String?>? vehicleId,
    Value<String>? logDate,
    Value<int>? odometer,
    Value<double>? liters,
    Value<double>? pricePerLiter,
    Value<double>? totalCost,
    Value<bool>? isFullTank,
    Value<String?>? fuelType,
    Value<String?>? notes,
    Value<DateTime?>? createdAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return FuelLogsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      logDate: logDate ?? this.logDate,
      odometer: odometer ?? this.odometer,
      liters: liters ?? this.liters,
      pricePerLiter: pricePerLiter ?? this.pricePerLiter,
      totalCost: totalCost ?? this.totalCost,
      isFullTank: isFullTank ?? this.isFullTank,
      fuelType: fuelType ?? this.fuelType,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (logDate.present) {
      map['log_date'] = Variable<String>(logDate.value);
    }
    if (odometer.present) {
      map['odometer'] = Variable<int>(odometer.value);
    }
    if (liters.present) {
      map['liters'] = Variable<double>(liters.value);
    }
    if (pricePerLiter.present) {
      map['price_per_liter'] = Variable<double>(pricePerLiter.value);
    }
    if (totalCost.present) {
      map['total_cost'] = Variable<double>(totalCost.value);
    }
    if (isFullTank.present) {
      map['is_full_tank'] = Variable<bool>(isFullTank.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FuelLogsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('logDate: $logDate, ')
          ..write('odometer: $odometer, ')
          ..write('liters: $liters, ')
          ..write('pricePerLiter: $pricePerLiter, ')
          ..write('totalCost: $totalCost, ')
          ..write('isFullTank: $isFullTank, ')
          ..write('fuelType: $fuelType, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RideSessionsTable extends RideSessions
    with TableInfo<$RideSessionsTable, RideSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RideSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  @override
  late final GeneratedColumn<double> distanceM = GeneratedColumn<double>(
    'distance_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationSMeta = const VerificationMeta(
    'durationS',
  );
  @override
  late final GeneratedColumn<int> durationS = GeneratedColumn<int>(
    'duration_s',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _avgSpeedKmhMeta = const VerificationMeta(
    'avgSpeedKmh',
  );
  @override
  late final GeneratedColumn<double> avgSpeedKmh = GeneratedColumn<double>(
    'avg_speed_kmh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxSpeedKmhMeta = const VerificationMeta(
    'maxSpeedKmh',
  );
  @override
  late final GeneratedColumn<double> maxSpeedKmh = GeneratedColumn<double>(
    'max_speed_kmh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    startedAt,
    endedAt,
    distanceM,
    durationS,
    avgSpeedKmh,
    maxSpeedKmh,
    createdAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ride_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RideSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('duration_s')) {
      context.handle(
        _durationSMeta,
        durationS.isAcceptableOrUnknown(data['duration_s']!, _durationSMeta),
      );
    }
    if (data.containsKey('avg_speed_kmh')) {
      context.handle(
        _avgSpeedKmhMeta,
        avgSpeedKmh.isAcceptableOrUnknown(
          data['avg_speed_kmh']!,
          _avgSpeedKmhMeta,
        ),
      );
    }
    if (data.containsKey('max_speed_kmh')) {
      context.handle(
        _maxSpeedKmhMeta,
        maxSpeedKmh.isAcceptableOrUnknown(
          data['max_speed_kmh']!,
          _maxSpeedKmhMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RideSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RideSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_m'],
      )!,
      durationS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_s'],
      )!,
      avgSpeedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_speed_kmh'],
      )!,
      maxSpeedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_speed_kmh'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $RideSessionsTable createAlias(String alias) {
    return $RideSessionsTable(attachedDatabase, alias);
  }
}

class RideSessionRow extends DataClass implements Insertable<RideSessionRow> {
  final String id;
  final String vehicleId;
  final DateTime startedAt;
  final DateTime endedAt;
  final double distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final DateTime? createdAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const RideSessionRow({
    required this.id,
    required this.vehicleId,
    required this.startedAt,
    required this.endedAt,
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    this.createdAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    map['distance_m'] = Variable<double>(distanceM);
    map['duration_s'] = Variable<int>(durationS);
    map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh);
    map['max_speed_kmh'] = Variable<double>(maxSpeedKmh);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  RideSessionsCompanion toCompanion(bool nullToAbsent) {
    return RideSessionsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      distanceM: Value(distanceM),
      durationS: Value(durationS),
      avgSpeedKmh: Value(avgSpeedKmh),
      maxSpeedKmh: Value(maxSpeedKmh),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory RideSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RideSessionRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      distanceM: serializer.fromJson<double>(json['distanceM']),
      durationS: serializer.fromJson<int>(json['durationS']),
      avgSpeedKmh: serializer.fromJson<double>(json['avgSpeedKmh']),
      maxSpeedKmh: serializer.fromJson<double>(json['maxSpeedKmh']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'distanceM': serializer.toJson<double>(distanceM),
      'durationS': serializer.toJson<int>(durationS),
      'avgSpeedKmh': serializer.toJson<double>(avgSpeedKmh),
      'maxSpeedKmh': serializer.toJson<double>(maxSpeedKmh),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  RideSessionRow copyWith({
    String? id,
    String? vehicleId,
    DateTime? startedAt,
    DateTime? endedAt,
    double? distanceM,
    int? durationS,
    double? avgSpeedKmh,
    double? maxSpeedKmh,
    Value<DateTime?> createdAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => RideSessionRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    distanceM: distanceM ?? this.distanceM,
    durationS: durationS ?? this.durationS,
    avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
    maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  RideSessionRow copyWithCompanion(RideSessionsCompanion data) {
    return RideSessionRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      durationS: data.durationS.present ? data.durationS.value : this.durationS,
      avgSpeedKmh: data.avgSpeedKmh.present
          ? data.avgSpeedKmh.value
          : this.avgSpeedKmh,
      maxSpeedKmh: data.maxSpeedKmh.present
          ? data.maxSpeedKmh.value
          : this.maxSpeedKmh,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RideSessionRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('distanceM: $distanceM, ')
          ..write('durationS: $durationS, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    startedAt,
    endedAt,
    distanceM,
    durationS,
    avgSpeedKmh,
    maxSpeedKmh,
    createdAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RideSessionRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.distanceM == this.distanceM &&
          other.durationS == this.durationS &&
          other.avgSpeedKmh == this.avgSpeedKmh &&
          other.maxSpeedKmh == this.maxSpeedKmh &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class RideSessionsCompanion extends UpdateCompanion<RideSessionRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<double> distanceM;
  final Value<int> durationS;
  final Value<double> avgSpeedKmh;
  final Value<double> maxSpeedKmh;
  final Value<DateTime?> createdAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const RideSessionsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.durationS = const Value.absent(),
    this.avgSpeedKmh = const Value.absent(),
    this.maxSpeedKmh = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RideSessionsCompanion.insert({
    required String id,
    required String vehicleId,
    required DateTime startedAt,
    required DateTime endedAt,
    this.distanceM = const Value.absent(),
    this.durationS = const Value.absent(),
    this.avgSpeedKmh = const Value.absent(),
    this.maxSpeedKmh = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt);
  static Insertable<RideSessionRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<double>? distanceM,
    Expression<int>? durationS,
    Expression<double>? avgSpeedKmh,
    Expression<double>? maxSpeedKmh,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (distanceM != null) 'distance_m': distanceM,
      if (durationS != null) 'duration_s': durationS,
      if (avgSpeedKmh != null) 'avg_speed_kmh': avgSpeedKmh,
      if (maxSpeedKmh != null) 'max_speed_kmh': maxSpeedKmh,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RideSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<double>? distanceM,
    Value<int>? durationS,
    Value<double>? avgSpeedKmh,
    Value<double>? maxSpeedKmh,
    Value<DateTime?>? createdAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return RideSessionsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      distanceM: distanceM ?? this.distanceM,
      durationS: durationS ?? this.durationS,
      avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
      maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<double>(distanceM.value);
    }
    if (durationS.present) {
      map['duration_s'] = Variable<int>(durationS.value);
    }
    if (avgSpeedKmh.present) {
      map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh.value);
    }
    if (maxSpeedKmh.present) {
      map['max_speed_kmh'] = Variable<double>(maxSpeedKmh.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RideSessionsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('distanceM: $distanceM, ')
          ..write('durationS: $durationS, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RidePointsTable extends RidePoints
    with TableInfo<$RidePointsTable, RidePointRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RidePointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ride_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _speedMeta = const VerificationMeta('speed');
  @override
  late final GeneratedColumn<double> speed = GeneratedColumn<double>(
    'speed',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timestampMsMeta = const VerificationMeta(
    'timestampMs',
  );
  @override
  late final GeneratedColumn<int> timestampMs = GeneratedColumn<int>(
    'timestamp_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    sequence,
    lat,
    lng,
    accuracy,
    speed,
    timestampMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ride_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<RidePointRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    } else if (isInserting) {
      context.missing(_lngMeta);
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    }
    if (data.containsKey('speed')) {
      context.handle(
        _speedMeta,
        speed.isAcceptableOrUnknown(data['speed']!, _speedMeta),
      );
    }
    if (data.containsKey('timestamp_ms')) {
      context.handle(
        _timestampMsMeta,
        timestampMs.isAcceptableOrUnknown(
          data['timestamp_ms']!,
          _timestampMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RidePointRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RidePointRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      ),
      speed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed'],
      ),
      timestampMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_ms'],
      )!,
    );
  }

  @override
  $RidePointsTable createAlias(String alias) {
    return $RidePointsTable(attachedDatabase, alias);
  }
}

class RidePointRow extends DataClass implements Insertable<RidePointRow> {
  final int id;
  final String sessionId;
  final int sequence;
  final double lat;
  final double lng;
  final double? accuracy;
  final double? speed;
  final int timestampMs;
  const RidePointRow({
    required this.id,
    required this.sessionId,
    required this.sequence,
    required this.lat,
    required this.lng,
    this.accuracy,
    this.speed,
    required this.timestampMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['sequence'] = Variable<int>(sequence);
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    if (!nullToAbsent || accuracy != null) {
      map['accuracy'] = Variable<double>(accuracy);
    }
    if (!nullToAbsent || speed != null) {
      map['speed'] = Variable<double>(speed);
    }
    map['timestamp_ms'] = Variable<int>(timestampMs);
    return map;
  }

  RidePointsCompanion toCompanion(bool nullToAbsent) {
    return RidePointsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      sequence: Value(sequence),
      lat: Value(lat),
      lng: Value(lng),
      accuracy: accuracy == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracy),
      speed: speed == null && nullToAbsent
          ? const Value.absent()
          : Value(speed),
      timestampMs: Value(timestampMs),
    );
  }

  factory RidePointRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RidePointRow(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      sequence: serializer.fromJson<int>(json['sequence']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      accuracy: serializer.fromJson<double?>(json['accuracy']),
      speed: serializer.fromJson<double?>(json['speed']),
      timestampMs: serializer.fromJson<int>(json['timestampMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'sequence': serializer.toJson<int>(sequence),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'accuracy': serializer.toJson<double?>(accuracy),
      'speed': serializer.toJson<double?>(speed),
      'timestampMs': serializer.toJson<int>(timestampMs),
    };
  }

  RidePointRow copyWith({
    int? id,
    String? sessionId,
    int? sequence,
    double? lat,
    double? lng,
    Value<double?> accuracy = const Value.absent(),
    Value<double?> speed = const Value.absent(),
    int? timestampMs,
  }) => RidePointRow(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    sequence: sequence ?? this.sequence,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    accuracy: accuracy.present ? accuracy.value : this.accuracy,
    speed: speed.present ? speed.value : this.speed,
    timestampMs: timestampMs ?? this.timestampMs,
  );
  RidePointRow copyWithCompanion(RidePointsCompanion data) {
    return RidePointRow(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      speed: data.speed.present ? data.speed.value : this.speed,
      timestampMs: data.timestampMs.present
          ? data.timestampMs.value
          : this.timestampMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RidePointRow(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('sequence: $sequence, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('accuracy: $accuracy, ')
          ..write('speed: $speed, ')
          ..write('timestampMs: $timestampMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    sequence,
    lat,
    lng,
    accuracy,
    speed,
    timestampMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RidePointRow &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.sequence == this.sequence &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.accuracy == this.accuracy &&
          other.speed == this.speed &&
          other.timestampMs == this.timestampMs);
}

class RidePointsCompanion extends UpdateCompanion<RidePointRow> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<int> sequence;
  final Value<double> lat;
  final Value<double> lng;
  final Value<double?> accuracy;
  final Value<double?> speed;
  final Value<int> timestampMs;
  const RidePointsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.sequence = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.speed = const Value.absent(),
    this.timestampMs = const Value.absent(),
  });
  RidePointsCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required int sequence,
    required double lat,
    required double lng,
    this.accuracy = const Value.absent(),
    this.speed = const Value.absent(),
    required int timestampMs,
  }) : sessionId = Value(sessionId),
       sequence = Value(sequence),
       lat = Value(lat),
       lng = Value(lng),
       timestampMs = Value(timestampMs);
  static Insertable<RidePointRow> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<int>? sequence,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<double>? accuracy,
    Expression<double>? speed,
    Expression<int>? timestampMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (sequence != null) 'sequence': sequence,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (accuracy != null) 'accuracy': accuracy,
      if (speed != null) 'speed': speed,
      if (timestampMs != null) 'timestamp_ms': timestampMs,
    });
  }

  RidePointsCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionId,
    Value<int>? sequence,
    Value<double>? lat,
    Value<double>? lng,
    Value<double?>? accuracy,
    Value<double?>? speed,
    Value<int>? timestampMs,
  }) {
    return RidePointsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      sequence: sequence ?? this.sequence,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      accuracy: accuracy ?? this.accuracy,
      speed: speed ?? this.speed,
      timestampMs: timestampMs ?? this.timestampMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (speed.present) {
      map['speed'] = Variable<double>(speed.value);
    }
    if (timestampMs.present) {
      map['timestamp_ms'] = Variable<int>(timestampMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RidePointsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('sequence: $sequence, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('accuracy: $accuracy, ')
          ..write('speed: $speed, ')
          ..write('timestampMs: $timestampMs')
          ..write(')'))
        .toString();
  }
}

class $RideSharesTable extends RideShares
    with TableInfo<$RideSharesTable, RideShareRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RideSharesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  @override
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPublicMeta = const VerificationMeta(
    'isPublic',
  );
  @override
  late final GeneratedColumn<bool> isPublic = GeneratedColumn<bool>(
    'is_public',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_public" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hideEndpointsMeta = const VerificationMeta(
    'hideEndpoints',
  );
  @override
  late final GeneratedColumn<bool> hideEndpoints = GeneratedColumn<bool>(
    'hide_endpoints',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hide_endpoints" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _revokedAtMeta = const VerificationMeta(
    'revokedAt',
  );
  @override
  late final GeneratedColumn<DateTime> revokedAt = GeneratedColumn<DateTime>(
    'revoked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routePointsJsonMeta = const VerificationMeta(
    'routePointsJson',
  );
  @override
  late final GeneratedColumn<String> routePointsJson = GeneratedColumn<String>(
    'route_points_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  @override
  late final GeneratedColumn<double> distanceM = GeneratedColumn<double>(
    'distance_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationSMeta = const VerificationMeta(
    'durationS',
  );
  @override
  late final GeneratedColumn<int> durationS = GeneratedColumn<int>(
    'duration_s',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _avgSpeedKmhMeta = const VerificationMeta(
    'avgSpeedKmh',
  );
  @override
  late final GeneratedColumn<double> avgSpeedKmh = GeneratedColumn<double>(
    'avg_speed_kmh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxSpeedKmhMeta = const VerificationMeta(
    'maxSpeedKmh',
  );
  @override
  late final GeneratedColumn<double> maxSpeedKmh = GeneratedColumn<double>(
    'max_speed_kmh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<String> startedAt = GeneratedColumn<String>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<String> endedAt = GeneratedColumn<String>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    token,
    title,
    isPublic,
    hideEndpoints,
    expiresAt,
    revokedAt,
    routePointsJson,
    distanceM,
    durationS,
    avgSpeedKmh,
    maxSpeedKmh,
    startedAt,
    endedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ride_shares';
  @override
  VerificationContext validateIntegrity(
    Insertable<RideShareRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('is_public')) {
      context.handle(
        _isPublicMeta,
        isPublic.isAcceptableOrUnknown(data['is_public']!, _isPublicMeta),
      );
    }
    if (data.containsKey('hide_endpoints')) {
      context.handle(
        _hideEndpointsMeta,
        hideEndpoints.isAcceptableOrUnknown(
          data['hide_endpoints']!,
          _hideEndpointsMeta,
        ),
      );
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    if (data.containsKey('revoked_at')) {
      context.handle(
        _revokedAtMeta,
        revokedAt.isAcceptableOrUnknown(data['revoked_at']!, _revokedAtMeta),
      );
    }
    if (data.containsKey('route_points_json')) {
      context.handle(
        _routePointsJsonMeta,
        routePointsJson.isAcceptableOrUnknown(
          data['route_points_json']!,
          _routePointsJsonMeta,
        ),
      );
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('duration_s')) {
      context.handle(
        _durationSMeta,
        durationS.isAcceptableOrUnknown(data['duration_s']!, _durationSMeta),
      );
    }
    if (data.containsKey('avg_speed_kmh')) {
      context.handle(
        _avgSpeedKmhMeta,
        avgSpeedKmh.isAcceptableOrUnknown(
          data['avg_speed_kmh']!,
          _avgSpeedKmhMeta,
        ),
      );
    }
    if (data.containsKey('max_speed_kmh')) {
      context.handle(
        _maxSpeedKmhMeta,
        maxSpeedKmh.isAcceptableOrUnknown(
          data['max_speed_kmh']!,
          _maxSpeedKmhMeta,
        ),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RideShareRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RideShareRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      isPublic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_public'],
      )!,
      hideEndpoints: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hide_endpoints'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      ),
      revokedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}revoked_at'],
      ),
      routePointsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route_points_json'],
      )!,
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_m'],
      )!,
      durationS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_s'],
      )!,
      avgSpeedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_speed_kmh'],
      )!,
      maxSpeedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_speed_kmh'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ended_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $RideSharesTable createAlias(String alias) {
    return $RideSharesTable(attachedDatabase, alias);
  }
}

class RideShareRow extends DataClass implements Insertable<RideShareRow> {
  final String id;
  final String tripId;
  final String token;
  final String title;
  final bool isPublic;
  final bool hideEndpoints;
  final DateTime? expiresAt;
  final DateTime? revokedAt;
  final String routePointsJson;
  final double distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final String startedAt;
  final String endedAt;
  final DateTime? createdAt;
  const RideShareRow({
    required this.id,
    required this.tripId,
    required this.token,
    required this.title,
    required this.isPublic,
    required this.hideEndpoints,
    this.expiresAt,
    this.revokedAt,
    required this.routePointsJson,
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.startedAt,
    required this.endedAt,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['token'] = Variable<String>(token);
    map['title'] = Variable<String>(title);
    map['is_public'] = Variable<bool>(isPublic);
    map['hide_endpoints'] = Variable<bool>(hideEndpoints);
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    if (!nullToAbsent || revokedAt != null) {
      map['revoked_at'] = Variable<DateTime>(revokedAt);
    }
    map['route_points_json'] = Variable<String>(routePointsJson);
    map['distance_m'] = Variable<double>(distanceM);
    map['duration_s'] = Variable<int>(durationS);
    map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh);
    map['max_speed_kmh'] = Variable<double>(maxSpeedKmh);
    map['started_at'] = Variable<String>(startedAt);
    map['ended_at'] = Variable<String>(endedAt);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    return map;
  }

  RideSharesCompanion toCompanion(bool nullToAbsent) {
    return RideSharesCompanion(
      id: Value(id),
      tripId: Value(tripId),
      token: Value(token),
      title: Value(title),
      isPublic: Value(isPublic),
      hideEndpoints: Value(hideEndpoints),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
      revokedAt: revokedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(revokedAt),
      routePointsJson: Value(routePointsJson),
      distanceM: Value(distanceM),
      durationS: Value(durationS),
      avgSpeedKmh: Value(avgSpeedKmh),
      maxSpeedKmh: Value(maxSpeedKmh),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory RideShareRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RideShareRow(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      token: serializer.fromJson<String>(json['token']),
      title: serializer.fromJson<String>(json['title']),
      isPublic: serializer.fromJson<bool>(json['isPublic']),
      hideEndpoints: serializer.fromJson<bool>(json['hideEndpoints']),
      expiresAt: serializer.fromJson<DateTime?>(json['expiresAt']),
      revokedAt: serializer.fromJson<DateTime?>(json['revokedAt']),
      routePointsJson: serializer.fromJson<String>(json['routePointsJson']),
      distanceM: serializer.fromJson<double>(json['distanceM']),
      durationS: serializer.fromJson<int>(json['durationS']),
      avgSpeedKmh: serializer.fromJson<double>(json['avgSpeedKmh']),
      maxSpeedKmh: serializer.fromJson<double>(json['maxSpeedKmh']),
      startedAt: serializer.fromJson<String>(json['startedAt']),
      endedAt: serializer.fromJson<String>(json['endedAt']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tripId': serializer.toJson<String>(tripId),
      'token': serializer.toJson<String>(token),
      'title': serializer.toJson<String>(title),
      'isPublic': serializer.toJson<bool>(isPublic),
      'hideEndpoints': serializer.toJson<bool>(hideEndpoints),
      'expiresAt': serializer.toJson<DateTime?>(expiresAt),
      'revokedAt': serializer.toJson<DateTime?>(revokedAt),
      'routePointsJson': serializer.toJson<String>(routePointsJson),
      'distanceM': serializer.toJson<double>(distanceM),
      'durationS': serializer.toJson<int>(durationS),
      'avgSpeedKmh': serializer.toJson<double>(avgSpeedKmh),
      'maxSpeedKmh': serializer.toJson<double>(maxSpeedKmh),
      'startedAt': serializer.toJson<String>(startedAt),
      'endedAt': serializer.toJson<String>(endedAt),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
    };
  }

  RideShareRow copyWith({
    String? id,
    String? tripId,
    String? token,
    String? title,
    bool? isPublic,
    bool? hideEndpoints,
    Value<DateTime?> expiresAt = const Value.absent(),
    Value<DateTime?> revokedAt = const Value.absent(),
    String? routePointsJson,
    double? distanceM,
    int? durationS,
    double? avgSpeedKmh,
    double? maxSpeedKmh,
    String? startedAt,
    String? endedAt,
    Value<DateTime?> createdAt = const Value.absent(),
  }) => RideShareRow(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    token: token ?? this.token,
    title: title ?? this.title,
    isPublic: isPublic ?? this.isPublic,
    hideEndpoints: hideEndpoints ?? this.hideEndpoints,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
    revokedAt: revokedAt.present ? revokedAt.value : this.revokedAt,
    routePointsJson: routePointsJson ?? this.routePointsJson,
    distanceM: distanceM ?? this.distanceM,
    durationS: durationS ?? this.durationS,
    avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
    maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  RideShareRow copyWithCompanion(RideSharesCompanion data) {
    return RideShareRow(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      token: data.token.present ? data.token.value : this.token,
      title: data.title.present ? data.title.value : this.title,
      isPublic: data.isPublic.present ? data.isPublic.value : this.isPublic,
      hideEndpoints: data.hideEndpoints.present
          ? data.hideEndpoints.value
          : this.hideEndpoints,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      revokedAt: data.revokedAt.present ? data.revokedAt.value : this.revokedAt,
      routePointsJson: data.routePointsJson.present
          ? data.routePointsJson.value
          : this.routePointsJson,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      durationS: data.durationS.present ? data.durationS.value : this.durationS,
      avgSpeedKmh: data.avgSpeedKmh.present
          ? data.avgSpeedKmh.value
          : this.avgSpeedKmh,
      maxSpeedKmh: data.maxSpeedKmh.present
          ? data.maxSpeedKmh.value
          : this.maxSpeedKmh,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RideShareRow(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('token: $token, ')
          ..write('title: $title, ')
          ..write('isPublic: $isPublic, ')
          ..write('hideEndpoints: $hideEndpoints, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('revokedAt: $revokedAt, ')
          ..write('routePointsJson: $routePointsJson, ')
          ..write('distanceM: $distanceM, ')
          ..write('durationS: $durationS, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    token,
    title,
    isPublic,
    hideEndpoints,
    expiresAt,
    revokedAt,
    routePointsJson,
    distanceM,
    durationS,
    avgSpeedKmh,
    maxSpeedKmh,
    startedAt,
    endedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RideShareRow &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.token == this.token &&
          other.title == this.title &&
          other.isPublic == this.isPublic &&
          other.hideEndpoints == this.hideEndpoints &&
          other.expiresAt == this.expiresAt &&
          other.revokedAt == this.revokedAt &&
          other.routePointsJson == this.routePointsJson &&
          other.distanceM == this.distanceM &&
          other.durationS == this.durationS &&
          other.avgSpeedKmh == this.avgSpeedKmh &&
          other.maxSpeedKmh == this.maxSpeedKmh &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.createdAt == this.createdAt);
}

class RideSharesCompanion extends UpdateCompanion<RideShareRow> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String> token;
  final Value<String> title;
  final Value<bool> isPublic;
  final Value<bool> hideEndpoints;
  final Value<DateTime?> expiresAt;
  final Value<DateTime?> revokedAt;
  final Value<String> routePointsJson;
  final Value<double> distanceM;
  final Value<int> durationS;
  final Value<double> avgSpeedKmh;
  final Value<double> maxSpeedKmh;
  final Value<String> startedAt;
  final Value<String> endedAt;
  final Value<DateTime?> createdAt;
  final Value<int> rowid;
  const RideSharesCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.token = const Value.absent(),
    this.title = const Value.absent(),
    this.isPublic = const Value.absent(),
    this.hideEndpoints = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.revokedAt = const Value.absent(),
    this.routePointsJson = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.durationS = const Value.absent(),
    this.avgSpeedKmh = const Value.absent(),
    this.maxSpeedKmh = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RideSharesCompanion.insert({
    required String id,
    required String tripId,
    required String token,
    required String title,
    this.isPublic = const Value.absent(),
    this.hideEndpoints = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.revokedAt = const Value.absent(),
    this.routePointsJson = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.durationS = const Value.absent(),
    this.avgSpeedKmh = const Value.absent(),
    this.maxSpeedKmh = const Value.absent(),
    required String startedAt,
    required String endedAt,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId),
       token = Value(token),
       title = Value(title),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt);
  static Insertable<RideShareRow> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? token,
    Expression<String>? title,
    Expression<bool>? isPublic,
    Expression<bool>? hideEndpoints,
    Expression<DateTime>? expiresAt,
    Expression<DateTime>? revokedAt,
    Expression<String>? routePointsJson,
    Expression<double>? distanceM,
    Expression<int>? durationS,
    Expression<double>? avgSpeedKmh,
    Expression<double>? maxSpeedKmh,
    Expression<String>? startedAt,
    Expression<String>? endedAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (token != null) 'token': token,
      if (title != null) 'title': title,
      if (isPublic != null) 'is_public': isPublic,
      if (hideEndpoints != null) 'hide_endpoints': hideEndpoints,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (revokedAt != null) 'revoked_at': revokedAt,
      if (routePointsJson != null) 'route_points_json': routePointsJson,
      if (distanceM != null) 'distance_m': distanceM,
      if (durationS != null) 'duration_s': durationS,
      if (avgSpeedKmh != null) 'avg_speed_kmh': avgSpeedKmh,
      if (maxSpeedKmh != null) 'max_speed_kmh': maxSpeedKmh,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RideSharesCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String>? token,
    Value<String>? title,
    Value<bool>? isPublic,
    Value<bool>? hideEndpoints,
    Value<DateTime?>? expiresAt,
    Value<DateTime?>? revokedAt,
    Value<String>? routePointsJson,
    Value<double>? distanceM,
    Value<int>? durationS,
    Value<double>? avgSpeedKmh,
    Value<double>? maxSpeedKmh,
    Value<String>? startedAt,
    Value<String>? endedAt,
    Value<DateTime?>? createdAt,
    Value<int>? rowid,
  }) {
    return RideSharesCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      token: token ?? this.token,
      title: title ?? this.title,
      isPublic: isPublic ?? this.isPublic,
      hideEndpoints: hideEndpoints ?? this.hideEndpoints,
      expiresAt: expiresAt ?? this.expiresAt,
      revokedAt: revokedAt ?? this.revokedAt,
      routePointsJson: routePointsJson ?? this.routePointsJson,
      distanceM: distanceM ?? this.distanceM,
      durationS: durationS ?? this.durationS,
      avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
      maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (isPublic.present) {
      map['is_public'] = Variable<bool>(isPublic.value);
    }
    if (hideEndpoints.present) {
      map['hide_endpoints'] = Variable<bool>(hideEndpoints.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (revokedAt.present) {
      map['revoked_at'] = Variable<DateTime>(revokedAt.value);
    }
    if (routePointsJson.present) {
      map['route_points_json'] = Variable<String>(routePointsJson.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<double>(distanceM.value);
    }
    if (durationS.present) {
      map['duration_s'] = Variable<int>(durationS.value);
    }
    if (avgSpeedKmh.present) {
      map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh.value);
    }
    if (maxSpeedKmh.present) {
      map['max_speed_kmh'] = Variable<double>(maxSpeedKmh.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<String>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<String>(endedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RideSharesCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('token: $token, ')
          ..write('title: $title, ')
          ..write('isPublic: $isPublic, ')
          ..write('hideEndpoints: $hideEndpoints, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('revokedAt: $revokedAt, ')
          ..write('routePointsJson: $routePointsJson, ')
          ..write('distanceM: $distanceM, ')
          ..write('durationS: $durationS, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TripMediaItemsTable extends TripMediaItems
    with TableInfo<$TripMediaItemsTable, TripMediaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripMediaItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ride_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  @override
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMsMeta = const VerificationMeta(
    'createdAtMs',
  );
  @override
  late final GeneratedColumn<int> createdAtMs = GeneratedColumn<int>(
    'created_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    mediaType,
    path,
    createdAtMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip_media_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripMediaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('created_at_ms')) {
      context.handle(
        _createdAtMsMeta,
        createdAtMs.isAcceptableOrUnknown(
          data['created_at_ms']!,
          _createdAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripMediaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripMediaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      createdAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_ms'],
      )!,
    );
  }

  @override
  $TripMediaItemsTable createAlias(String alias) {
    return $TripMediaItemsTable(attachedDatabase, alias);
  }
}

class TripMediaRow extends DataClass implements Insertable<TripMediaRow> {
  final String id;
  final String tripId;
  final String mediaType;
  final String path;
  final int createdAtMs;
  const TripMediaRow({
    required this.id,
    required this.tripId,
    required this.mediaType,
    required this.path,
    required this.createdAtMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['media_type'] = Variable<String>(mediaType);
    map['path'] = Variable<String>(path);
    map['created_at_ms'] = Variable<int>(createdAtMs);
    return map;
  }

  TripMediaItemsCompanion toCompanion(bool nullToAbsent) {
    return TripMediaItemsCompanion(
      id: Value(id),
      tripId: Value(tripId),
      mediaType: Value(mediaType),
      path: Value(path),
      createdAtMs: Value(createdAtMs),
    );
  }

  factory TripMediaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripMediaRow(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      mediaType: serializer.fromJson<String>(json['mediaType']),
      path: serializer.fromJson<String>(json['path']),
      createdAtMs: serializer.fromJson<int>(json['createdAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tripId': serializer.toJson<String>(tripId),
      'mediaType': serializer.toJson<String>(mediaType),
      'path': serializer.toJson<String>(path),
      'createdAtMs': serializer.toJson<int>(createdAtMs),
    };
  }

  TripMediaRow copyWith({
    String? id,
    String? tripId,
    String? mediaType,
    String? path,
    int? createdAtMs,
  }) => TripMediaRow(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    mediaType: mediaType ?? this.mediaType,
    path: path ?? this.path,
    createdAtMs: createdAtMs ?? this.createdAtMs,
  );
  TripMediaRow copyWithCompanion(TripMediaItemsCompanion data) {
    return TripMediaRow(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      path: data.path.present ? data.path.value : this.path,
      createdAtMs: data.createdAtMs.present
          ? data.createdAtMs.value
          : this.createdAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripMediaRow(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('mediaType: $mediaType, ')
          ..write('path: $path, ')
          ..write('createdAtMs: $createdAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tripId, mediaType, path, createdAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripMediaRow &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.mediaType == this.mediaType &&
          other.path == this.path &&
          other.createdAtMs == this.createdAtMs);
}

class TripMediaItemsCompanion extends UpdateCompanion<TripMediaRow> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String> mediaType;
  final Value<String> path;
  final Value<int> createdAtMs;
  final Value<int> rowid;
  const TripMediaItemsCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.path = const Value.absent(),
    this.createdAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripMediaItemsCompanion.insert({
    required String id,
    required String tripId,
    required String mediaType,
    required String path,
    required int createdAtMs,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId),
       mediaType = Value(mediaType),
       path = Value(path),
       createdAtMs = Value(createdAtMs);
  static Insertable<TripMediaRow> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? mediaType,
    Expression<String>? path,
    Expression<int>? createdAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (mediaType != null) 'media_type': mediaType,
      if (path != null) 'path': path,
      if (createdAtMs != null) 'created_at_ms': createdAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripMediaItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String>? mediaType,
    Value<String>? path,
    Value<int>? createdAtMs,
    Value<int>? rowid,
  }) {
    return TripMediaItemsCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      mediaType: mediaType ?? this.mediaType,
      path: path ?? this.path,
      createdAtMs: createdAtMs ?? this.createdAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (createdAtMs.present) {
      map['created_at_ms'] = Variable<int>(createdAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripMediaItemsCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('mediaType: $mediaType, ')
          ..write('path: $path, ')
          ..write('createdAtMs: $createdAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentTypesTable extends DocumentTypes
    with TableInfo<$DocumentTypesTable, DocumentTypeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('document'),
  );
  static const VerificationMeta _isBuiltInMeta = const VerificationMeta(
    'isBuiltIn',
  );
  @override
  late final GeneratedColumn<bool> isBuiltIn = GeneratedColumn<bool>(
    'is_built_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_built_in" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allowsExpirationMeta = const VerificationMeta(
    'allowsExpiration',
  );
  @override
  late final GeneratedColumn<bool> allowsExpiration = GeneratedColumn<bool>(
    'allows_expiration',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allows_expiration" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _fieldsJsonMeta = const VerificationMeta(
    'fieldsJson',
  );
  @override
  late final GeneratedColumn<String> fieldsJson = GeneratedColumn<String>(
    'fields_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _defaultLeadMonthsMeta = const VerificationMeta(
    'defaultLeadMonths',
  );
  @override
  late final GeneratedColumn<int> defaultLeadMonths = GeneratedColumn<int>(
    'default_lead_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _defaultRepeatMonthsMeta =
      const VerificationMeta('defaultRepeatMonths');
  @override
  late final GeneratedColumn<int> defaultRepeatMonths = GeneratedColumn<int>(
    'default_repeat_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    iconKey,
    isBuiltIn,
    allowsExpiration,
    fieldsJson,
    defaultLeadMonths,
    defaultRepeatMonths,
    sortOrder,
    isActive,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentTypeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    }
    if (data.containsKey('is_built_in')) {
      context.handle(
        _isBuiltInMeta,
        isBuiltIn.isAcceptableOrUnknown(data['is_built_in']!, _isBuiltInMeta),
      );
    }
    if (data.containsKey('allows_expiration')) {
      context.handle(
        _allowsExpirationMeta,
        allowsExpiration.isAcceptableOrUnknown(
          data['allows_expiration']!,
          _allowsExpirationMeta,
        ),
      );
    }
    if (data.containsKey('fields_json')) {
      context.handle(
        _fieldsJsonMeta,
        fieldsJson.isAcceptableOrUnknown(data['fields_json']!, _fieldsJsonMeta),
      );
    }
    if (data.containsKey('default_lead_months')) {
      context.handle(
        _defaultLeadMonthsMeta,
        defaultLeadMonths.isAcceptableOrUnknown(
          data['default_lead_months']!,
          _defaultLeadMonthsMeta,
        ),
      );
    }
    if (data.containsKey('default_repeat_months')) {
      context.handle(
        _defaultRepeatMonthsMeta,
        defaultRepeatMonths.isAcceptableOrUnknown(
          data['default_repeat_months']!,
          _defaultRepeatMonthsMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentTypeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentTypeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      isBuiltIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_built_in'],
      )!,
      allowsExpiration: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allows_expiration'],
      )!,
      fieldsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fields_json'],
      )!,
      defaultLeadMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_lead_months'],
      )!,
      defaultRepeatMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_repeat_months'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $DocumentTypesTable createAlias(String alias) {
    return $DocumentTypesTable(attachedDatabase, alias);
  }
}

class DocumentTypeRow extends DataClass implements Insertable<DocumentTypeRow> {
  final String id;
  final String name;
  final String iconKey;
  final bool isBuiltIn;
  final bool allowsExpiration;
  final String fieldsJson;
  final int defaultLeadMonths;
  final int defaultRepeatMonths;
  final int sortOrder;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const DocumentTypeRow({
    required this.id,
    required this.name,
    required this.iconKey,
    required this.isBuiltIn,
    required this.allowsExpiration,
    required this.fieldsJson,
    required this.defaultLeadMonths,
    required this.defaultRepeatMonths,
    required this.sortOrder,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['icon_key'] = Variable<String>(iconKey);
    map['is_built_in'] = Variable<bool>(isBuiltIn);
    map['allows_expiration'] = Variable<bool>(allowsExpiration);
    map['fields_json'] = Variable<String>(fieldsJson);
    map['default_lead_months'] = Variable<int>(defaultLeadMonths);
    map['default_repeat_months'] = Variable<int>(defaultRepeatMonths);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  DocumentTypesCompanion toCompanion(bool nullToAbsent) {
    return DocumentTypesCompanion(
      id: Value(id),
      name: Value(name),
      iconKey: Value(iconKey),
      isBuiltIn: Value(isBuiltIn),
      allowsExpiration: Value(allowsExpiration),
      fieldsJson: Value(fieldsJson),
      defaultLeadMonths: Value(defaultLeadMonths),
      defaultRepeatMonths: Value(defaultRepeatMonths),
      sortOrder: Value(sortOrder),
      isActive: Value(isActive),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory DocumentTypeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentTypeRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      isBuiltIn: serializer.fromJson<bool>(json['isBuiltIn']),
      allowsExpiration: serializer.fromJson<bool>(json['allowsExpiration']),
      fieldsJson: serializer.fromJson<String>(json['fieldsJson']),
      defaultLeadMonths: serializer.fromJson<int>(json['defaultLeadMonths']),
      defaultRepeatMonths: serializer.fromJson<int>(
        json['defaultRepeatMonths'],
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'iconKey': serializer.toJson<String>(iconKey),
      'isBuiltIn': serializer.toJson<bool>(isBuiltIn),
      'allowsExpiration': serializer.toJson<bool>(allowsExpiration),
      'fieldsJson': serializer.toJson<String>(fieldsJson),
      'defaultLeadMonths': serializer.toJson<int>(defaultLeadMonths),
      'defaultRepeatMonths': serializer.toJson<int>(defaultRepeatMonths),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  DocumentTypeRow copyWith({
    String? id,
    String? name,
    String? iconKey,
    bool? isBuiltIn,
    bool? allowsExpiration,
    String? fieldsJson,
    int? defaultLeadMonths,
    int? defaultRepeatMonths,
    int? sortOrder,
    bool? isActive,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => DocumentTypeRow(
    id: id ?? this.id,
    name: name ?? this.name,
    iconKey: iconKey ?? this.iconKey,
    isBuiltIn: isBuiltIn ?? this.isBuiltIn,
    allowsExpiration: allowsExpiration ?? this.allowsExpiration,
    fieldsJson: fieldsJson ?? this.fieldsJson,
    defaultLeadMonths: defaultLeadMonths ?? this.defaultLeadMonths,
    defaultRepeatMonths: defaultRepeatMonths ?? this.defaultRepeatMonths,
    sortOrder: sortOrder ?? this.sortOrder,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  DocumentTypeRow copyWithCompanion(DocumentTypesCompanion data) {
    return DocumentTypeRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      isBuiltIn: data.isBuiltIn.present ? data.isBuiltIn.value : this.isBuiltIn,
      allowsExpiration: data.allowsExpiration.present
          ? data.allowsExpiration.value
          : this.allowsExpiration,
      fieldsJson: data.fieldsJson.present
          ? data.fieldsJson.value
          : this.fieldsJson,
      defaultLeadMonths: data.defaultLeadMonths.present
          ? data.defaultLeadMonths.value
          : this.defaultLeadMonths,
      defaultRepeatMonths: data.defaultRepeatMonths.present
          ? data.defaultRepeatMonths.value
          : this.defaultRepeatMonths,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentTypeRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('isBuiltIn: $isBuiltIn, ')
          ..write('allowsExpiration: $allowsExpiration, ')
          ..write('fieldsJson: $fieldsJson, ')
          ..write('defaultLeadMonths: $defaultLeadMonths, ')
          ..write('defaultRepeatMonths: $defaultRepeatMonths, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    iconKey,
    isBuiltIn,
    allowsExpiration,
    fieldsJson,
    defaultLeadMonths,
    defaultRepeatMonths,
    sortOrder,
    isActive,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentTypeRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.iconKey == this.iconKey &&
          other.isBuiltIn == this.isBuiltIn &&
          other.allowsExpiration == this.allowsExpiration &&
          other.fieldsJson == this.fieldsJson &&
          other.defaultLeadMonths == this.defaultLeadMonths &&
          other.defaultRepeatMonths == this.defaultRepeatMonths &&
          other.sortOrder == this.sortOrder &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class DocumentTypesCompanion extends UpdateCompanion<DocumentTypeRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> iconKey;
  final Value<bool> isBuiltIn;
  final Value<bool> allowsExpiration;
  final Value<String> fieldsJson;
  final Value<int> defaultLeadMonths;
  final Value<int> defaultRepeatMonths;
  final Value<int> sortOrder;
  final Value<bool> isActive;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const DocumentTypesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.isBuiltIn = const Value.absent(),
    this.allowsExpiration = const Value.absent(),
    this.fieldsJson = const Value.absent(),
    this.defaultLeadMonths = const Value.absent(),
    this.defaultRepeatMonths = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentTypesCompanion.insert({
    required String id,
    required String name,
    this.iconKey = const Value.absent(),
    this.isBuiltIn = const Value.absent(),
    this.allowsExpiration = const Value.absent(),
    this.fieldsJson = const Value.absent(),
    this.defaultLeadMonths = const Value.absent(),
    this.defaultRepeatMonths = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<DocumentTypeRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? iconKey,
    Expression<bool>? isBuiltIn,
    Expression<bool>? allowsExpiration,
    Expression<String>? fieldsJson,
    Expression<int>? defaultLeadMonths,
    Expression<int>? defaultRepeatMonths,
    Expression<int>? sortOrder,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (iconKey != null) 'icon_key': iconKey,
      if (isBuiltIn != null) 'is_built_in': isBuiltIn,
      if (allowsExpiration != null) 'allows_expiration': allowsExpiration,
      if (fieldsJson != null) 'fields_json': fieldsJson,
      if (defaultLeadMonths != null) 'default_lead_months': defaultLeadMonths,
      if (defaultRepeatMonths != null)
        'default_repeat_months': defaultRepeatMonths,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentTypesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? iconKey,
    Value<bool>? isBuiltIn,
    Value<bool>? allowsExpiration,
    Value<String>? fieldsJson,
    Value<int>? defaultLeadMonths,
    Value<int>? defaultRepeatMonths,
    Value<int>? sortOrder,
    Value<bool>? isActive,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return DocumentTypesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      iconKey: iconKey ?? this.iconKey,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
      allowsExpiration: allowsExpiration ?? this.allowsExpiration,
      fieldsJson: fieldsJson ?? this.fieldsJson,
      defaultLeadMonths: defaultLeadMonths ?? this.defaultLeadMonths,
      defaultRepeatMonths: defaultRepeatMonths ?? this.defaultRepeatMonths,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (isBuiltIn.present) {
      map['is_built_in'] = Variable<bool>(isBuiltIn.value);
    }
    if (allowsExpiration.present) {
      map['allows_expiration'] = Variable<bool>(allowsExpiration.value);
    }
    if (fieldsJson.present) {
      map['fields_json'] = Variable<String>(fieldsJson.value);
    }
    if (defaultLeadMonths.present) {
      map['default_lead_months'] = Variable<int>(defaultLeadMonths.value);
    }
    if (defaultRepeatMonths.present) {
      map['default_repeat_months'] = Variable<int>(defaultRepeatMonths.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentTypesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('isBuiltIn: $isBuiltIn, ')
          ..write('allowsExpiration: $allowsExpiration, ')
          ..write('fieldsJson: $fieldsJson, ')
          ..write('defaultLeadMonths: $defaultLeadMonths, ')
          ..write('defaultRepeatMonths: $defaultRepeatMonths, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleDocumentRecordsTable extends VehicleDocumentRecords
    with TableInfo<$VehicleDocumentRecordsTable, VehicleDocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleDocumentRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _typeIdMeta = const VerificationMeta('typeId');
  @override
  late final GeneratedColumn<String> typeId = GeneratedColumn<String>(
    'type_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES document_types (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentNumberMeta = const VerificationMeta(
    'documentNumber',
  );
  @override
  late final GeneratedColumn<String> documentNumber = GeneratedColumn<String>(
    'document_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _issueDateMeta = const VerificationMeta(
    'issueDate',
  );
  @override
  late final GeneratedColumn<String> issueDate = GeneratedColumn<String>(
    'issue_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _validFromMeta = const VerificationMeta(
    'validFrom',
  );
  @override
  late final GeneratedColumn<String> validFrom = GeneratedColumn<String>(
    'valid_from',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expirationDateMeta = const VerificationMeta(
    'expirationDate',
  );
  @override
  late final GeneratedColumn<String> expirationDate = GeneratedColumn<String>(
    'expiration_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastRenewalDateMeta = const VerificationMeta(
    'lastRenewalDate',
  );
  @override
  late final GeneratedColumn<String> lastRenewalDate = GeneratedColumn<String>(
    'last_renewal_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _reminderLeadMonthsMeta =
      const VerificationMeta('reminderLeadMonths');
  @override
  late final GeneratedColumn<int> reminderLeadMonths = GeneratedColumn<int>(
    'reminder_lead_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _reminderRepeatMonthsMeta =
      const VerificationMeta('reminderRepeatMonths');
  @override
  late final GeneratedColumn<int> reminderRepeatMonths = GeneratedColumn<int>(
    'reminder_repeat_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _additionalReminderDaysJsonMeta =
      const VerificationMeta('additionalReminderDaysJson');
  @override
  late final GeneratedColumn<String> additionalReminderDaysJson =
      GeneratedColumn<String>(
        'additional_reminder_days_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[7,1]'),
      );
  static const VerificationMeta _afterExpirationDaysJsonMeta =
      const VerificationMeta('afterExpirationDaysJson');
  @override
  late final GeneratedColumn<String> afterExpirationDaysJson =
      GeneratedColumn<String>(
        'after_expiration_days_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('09:00'),
  );
  static const VerificationMeta _nextReminderOverrideMeta =
      const VerificationMeta('nextReminderOverride');
  @override
  late final GeneratedColumn<String> nextReminderOverride =
      GeneratedColumn<String>(
        'next_reminder_override',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customFieldsJsonMeta = const VerificationMeta(
    'customFieldsJson',
  );
  @override
  late final GeneratedColumn<String> customFieldsJson = GeneratedColumn<String>(
    'custom_fields_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _attachmentsJsonMeta = const VerificationMeta(
    'attachmentsJson',
  );
  @override
  late final GeneratedColumn<String> attachmentsJson = GeneratedColumn<String>(
    'attachments_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    typeId,
    name,
    documentNumber,
    issueDate,
    validFrom,
    expirationDate,
    lastRenewalDate,
    reminderEnabled,
    reminderLeadMonths,
    reminderRepeatMonths,
    additionalReminderDaysJson,
    afterExpirationDaysJson,
    reminderTime,
    nextReminderOverride,
    notes,
    customFieldsJson,
    attachmentsJson,
    isActive,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_document_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleDocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('type_id')) {
      context.handle(
        _typeIdMeta,
        typeId.isAcceptableOrUnknown(data['type_id']!, _typeIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('document_number')) {
      context.handle(
        _documentNumberMeta,
        documentNumber.isAcceptableOrUnknown(
          data['document_number']!,
          _documentNumberMeta,
        ),
      );
    }
    if (data.containsKey('issue_date')) {
      context.handle(
        _issueDateMeta,
        issueDate.isAcceptableOrUnknown(data['issue_date']!, _issueDateMeta),
      );
    }
    if (data.containsKey('valid_from')) {
      context.handle(
        _validFromMeta,
        validFrom.isAcceptableOrUnknown(data['valid_from']!, _validFromMeta),
      );
    }
    if (data.containsKey('expiration_date')) {
      context.handle(
        _expirationDateMeta,
        expirationDate.isAcceptableOrUnknown(
          data['expiration_date']!,
          _expirationDateMeta,
        ),
      );
    }
    if (data.containsKey('last_renewal_date')) {
      context.handle(
        _lastRenewalDateMeta,
        lastRenewalDate.isAcceptableOrUnknown(
          data['last_renewal_date']!,
          _lastRenewalDateMeta,
        ),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reminder_lead_months')) {
      context.handle(
        _reminderLeadMonthsMeta,
        reminderLeadMonths.isAcceptableOrUnknown(
          data['reminder_lead_months']!,
          _reminderLeadMonthsMeta,
        ),
      );
    }
    if (data.containsKey('reminder_repeat_months')) {
      context.handle(
        _reminderRepeatMonthsMeta,
        reminderRepeatMonths.isAcceptableOrUnknown(
          data['reminder_repeat_months']!,
          _reminderRepeatMonthsMeta,
        ),
      );
    }
    if (data.containsKey('additional_reminder_days_json')) {
      context.handle(
        _additionalReminderDaysJsonMeta,
        additionalReminderDaysJson.isAcceptableOrUnknown(
          data['additional_reminder_days_json']!,
          _additionalReminderDaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('after_expiration_days_json')) {
      context.handle(
        _afterExpirationDaysJsonMeta,
        afterExpirationDaysJson.isAcceptableOrUnknown(
          data['after_expiration_days_json']!,
          _afterExpirationDaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    }
    if (data.containsKey('next_reminder_override')) {
      context.handle(
        _nextReminderOverrideMeta,
        nextReminderOverride.isAcceptableOrUnknown(
          data['next_reminder_override']!,
          _nextReminderOverrideMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('custom_fields_json')) {
      context.handle(
        _customFieldsJsonMeta,
        customFieldsJson.isAcceptableOrUnknown(
          data['custom_fields_json']!,
          _customFieldsJsonMeta,
        ),
      );
    }
    if (data.containsKey('attachments_json')) {
      context.handle(
        _attachmentsJsonMeta,
        attachmentsJson.isAcceptableOrUnknown(
          data['attachments_json']!,
          _attachmentsJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleDocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleDocumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      typeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      documentNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_number'],
      ),
      issueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issue_date'],
      ),
      validFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valid_from'],
      ),
      expirationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expiration_date'],
      ),
      lastRenewalDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_renewal_date'],
      ),
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
      reminderLeadMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_lead_months'],
      )!,
      reminderRepeatMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_repeat_months'],
      )!,
      additionalReminderDaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}additional_reminder_days_json'],
      )!,
      afterExpirationDaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}after_expiration_days_json'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      )!,
      nextReminderOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_reminder_override'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      customFieldsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_fields_json'],
      )!,
      attachmentsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachments_json'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $VehicleDocumentRecordsTable createAlias(String alias) {
    return $VehicleDocumentRecordsTable(attachedDatabase, alias);
  }
}

class VehicleDocumentRow extends DataClass
    implements Insertable<VehicleDocumentRow> {
  final String id;
  final String vehicleId;
  final String? typeId;
  final String name;
  final String? documentNumber;
  final String? issueDate;
  final String? validFrom;
  final String? expirationDate;
  final String? lastRenewalDate;
  final bool reminderEnabled;
  final int reminderLeadMonths;
  final int reminderRepeatMonths;
  final String additionalReminderDaysJson;
  final String afterExpirationDaysJson;
  final String reminderTime;
  final String? nextReminderOverride;
  final String? notes;
  final String customFieldsJson;
  final String attachmentsJson;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const VehicleDocumentRow({
    required this.id,
    required this.vehicleId,
    this.typeId,
    required this.name,
    this.documentNumber,
    this.issueDate,
    this.validFrom,
    this.expirationDate,
    this.lastRenewalDate,
    required this.reminderEnabled,
    required this.reminderLeadMonths,
    required this.reminderRepeatMonths,
    required this.additionalReminderDaysJson,
    required this.afterExpirationDaysJson,
    required this.reminderTime,
    this.nextReminderOverride,
    this.notes,
    required this.customFieldsJson,
    required this.attachmentsJson,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    if (!nullToAbsent || typeId != null) {
      map['type_id'] = Variable<String>(typeId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || documentNumber != null) {
      map['document_number'] = Variable<String>(documentNumber);
    }
    if (!nullToAbsent || issueDate != null) {
      map['issue_date'] = Variable<String>(issueDate);
    }
    if (!nullToAbsent || validFrom != null) {
      map['valid_from'] = Variable<String>(validFrom);
    }
    if (!nullToAbsent || expirationDate != null) {
      map['expiration_date'] = Variable<String>(expirationDate);
    }
    if (!nullToAbsent || lastRenewalDate != null) {
      map['last_renewal_date'] = Variable<String>(lastRenewalDate);
    }
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    map['reminder_lead_months'] = Variable<int>(reminderLeadMonths);
    map['reminder_repeat_months'] = Variable<int>(reminderRepeatMonths);
    map['additional_reminder_days_json'] = Variable<String>(
      additionalReminderDaysJson,
    );
    map['after_expiration_days_json'] = Variable<String>(
      afterExpirationDaysJson,
    );
    map['reminder_time'] = Variable<String>(reminderTime);
    if (!nullToAbsent || nextReminderOverride != null) {
      map['next_reminder_override'] = Variable<String>(nextReminderOverride);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['custom_fields_json'] = Variable<String>(customFieldsJson);
    map['attachments_json'] = Variable<String>(attachmentsJson);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  VehicleDocumentRecordsCompanion toCompanion(bool nullToAbsent) {
    return VehicleDocumentRecordsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      typeId: typeId == null && nullToAbsent
          ? const Value.absent()
          : Value(typeId),
      name: Value(name),
      documentNumber: documentNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(documentNumber),
      issueDate: issueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(issueDate),
      validFrom: validFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(validFrom),
      expirationDate: expirationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expirationDate),
      lastRenewalDate: lastRenewalDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastRenewalDate),
      reminderEnabled: Value(reminderEnabled),
      reminderLeadMonths: Value(reminderLeadMonths),
      reminderRepeatMonths: Value(reminderRepeatMonths),
      additionalReminderDaysJson: Value(additionalReminderDaysJson),
      afterExpirationDaysJson: Value(afterExpirationDaysJson),
      reminderTime: Value(reminderTime),
      nextReminderOverride: nextReminderOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReminderOverride),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      customFieldsJson: Value(customFieldsJson),
      attachmentsJson: Value(attachmentsJson),
      isActive: Value(isActive),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory VehicleDocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleDocumentRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      typeId: serializer.fromJson<String?>(json['typeId']),
      name: serializer.fromJson<String>(json['name']),
      documentNumber: serializer.fromJson<String?>(json['documentNumber']),
      issueDate: serializer.fromJson<String?>(json['issueDate']),
      validFrom: serializer.fromJson<String?>(json['validFrom']),
      expirationDate: serializer.fromJson<String?>(json['expirationDate']),
      lastRenewalDate: serializer.fromJson<String?>(json['lastRenewalDate']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
      reminderLeadMonths: serializer.fromJson<int>(json['reminderLeadMonths']),
      reminderRepeatMonths: serializer.fromJson<int>(
        json['reminderRepeatMonths'],
      ),
      additionalReminderDaysJson: serializer.fromJson<String>(
        json['additionalReminderDaysJson'],
      ),
      afterExpirationDaysJson: serializer.fromJson<String>(
        json['afterExpirationDaysJson'],
      ),
      reminderTime: serializer.fromJson<String>(json['reminderTime']),
      nextReminderOverride: serializer.fromJson<String?>(
        json['nextReminderOverride'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      customFieldsJson: serializer.fromJson<String>(json['customFieldsJson']),
      attachmentsJson: serializer.fromJson<String>(json['attachmentsJson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'typeId': serializer.toJson<String?>(typeId),
      'name': serializer.toJson<String>(name),
      'documentNumber': serializer.toJson<String?>(documentNumber),
      'issueDate': serializer.toJson<String?>(issueDate),
      'validFrom': serializer.toJson<String?>(validFrom),
      'expirationDate': serializer.toJson<String?>(expirationDate),
      'lastRenewalDate': serializer.toJson<String?>(lastRenewalDate),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
      'reminderLeadMonths': serializer.toJson<int>(reminderLeadMonths),
      'reminderRepeatMonths': serializer.toJson<int>(reminderRepeatMonths),
      'additionalReminderDaysJson': serializer.toJson<String>(
        additionalReminderDaysJson,
      ),
      'afterExpirationDaysJson': serializer.toJson<String>(
        afterExpirationDaysJson,
      ),
      'reminderTime': serializer.toJson<String>(reminderTime),
      'nextReminderOverride': serializer.toJson<String?>(nextReminderOverride),
      'notes': serializer.toJson<String?>(notes),
      'customFieldsJson': serializer.toJson<String>(customFieldsJson),
      'attachmentsJson': serializer.toJson<String>(attachmentsJson),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  VehicleDocumentRow copyWith({
    String? id,
    String? vehicleId,
    Value<String?> typeId = const Value.absent(),
    String? name,
    Value<String?> documentNumber = const Value.absent(),
    Value<String?> issueDate = const Value.absent(),
    Value<String?> validFrom = const Value.absent(),
    Value<String?> expirationDate = const Value.absent(),
    Value<String?> lastRenewalDate = const Value.absent(),
    bool? reminderEnabled,
    int? reminderLeadMonths,
    int? reminderRepeatMonths,
    String? additionalReminderDaysJson,
    String? afterExpirationDaysJson,
    String? reminderTime,
    Value<String?> nextReminderOverride = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    String? customFieldsJson,
    String? attachmentsJson,
    bool? isActive,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => VehicleDocumentRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    typeId: typeId.present ? typeId.value : this.typeId,
    name: name ?? this.name,
    documentNumber: documentNumber.present
        ? documentNumber.value
        : this.documentNumber,
    issueDate: issueDate.present ? issueDate.value : this.issueDate,
    validFrom: validFrom.present ? validFrom.value : this.validFrom,
    expirationDate: expirationDate.present
        ? expirationDate.value
        : this.expirationDate,
    lastRenewalDate: lastRenewalDate.present
        ? lastRenewalDate.value
        : this.lastRenewalDate,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    reminderLeadMonths: reminderLeadMonths ?? this.reminderLeadMonths,
    reminderRepeatMonths: reminderRepeatMonths ?? this.reminderRepeatMonths,
    additionalReminderDaysJson:
        additionalReminderDaysJson ?? this.additionalReminderDaysJson,
    afterExpirationDaysJson:
        afterExpirationDaysJson ?? this.afterExpirationDaysJson,
    reminderTime: reminderTime ?? this.reminderTime,
    nextReminderOverride: nextReminderOverride.present
        ? nextReminderOverride.value
        : this.nextReminderOverride,
    notes: notes.present ? notes.value : this.notes,
    customFieldsJson: customFieldsJson ?? this.customFieldsJson,
    attachmentsJson: attachmentsJson ?? this.attachmentsJson,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  VehicleDocumentRow copyWithCompanion(VehicleDocumentRecordsCompanion data) {
    return VehicleDocumentRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      typeId: data.typeId.present ? data.typeId.value : this.typeId,
      name: data.name.present ? data.name.value : this.name,
      documentNumber: data.documentNumber.present
          ? data.documentNumber.value
          : this.documentNumber,
      issueDate: data.issueDate.present ? data.issueDate.value : this.issueDate,
      validFrom: data.validFrom.present ? data.validFrom.value : this.validFrom,
      expirationDate: data.expirationDate.present
          ? data.expirationDate.value
          : this.expirationDate,
      lastRenewalDate: data.lastRenewalDate.present
          ? data.lastRenewalDate.value
          : this.lastRenewalDate,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
      reminderLeadMonths: data.reminderLeadMonths.present
          ? data.reminderLeadMonths.value
          : this.reminderLeadMonths,
      reminderRepeatMonths: data.reminderRepeatMonths.present
          ? data.reminderRepeatMonths.value
          : this.reminderRepeatMonths,
      additionalReminderDaysJson: data.additionalReminderDaysJson.present
          ? data.additionalReminderDaysJson.value
          : this.additionalReminderDaysJson,
      afterExpirationDaysJson: data.afterExpirationDaysJson.present
          ? data.afterExpirationDaysJson.value
          : this.afterExpirationDaysJson,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      nextReminderOverride: data.nextReminderOverride.present
          ? data.nextReminderOverride.value
          : this.nextReminderOverride,
      notes: data.notes.present ? data.notes.value : this.notes,
      customFieldsJson: data.customFieldsJson.present
          ? data.customFieldsJson.value
          : this.customFieldsJson,
      attachmentsJson: data.attachmentsJson.present
          ? data.attachmentsJson.value
          : this.attachmentsJson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleDocumentRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('typeId: $typeId, ')
          ..write('name: $name, ')
          ..write('documentNumber: $documentNumber, ')
          ..write('issueDate: $issueDate, ')
          ..write('validFrom: $validFrom, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('lastRenewalDate: $lastRenewalDate, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('reminderLeadMonths: $reminderLeadMonths, ')
          ..write('reminderRepeatMonths: $reminderRepeatMonths, ')
          ..write('additionalReminderDaysJson: $additionalReminderDaysJson, ')
          ..write('afterExpirationDaysJson: $afterExpirationDaysJson, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('nextReminderOverride: $nextReminderOverride, ')
          ..write('notes: $notes, ')
          ..write('customFieldsJson: $customFieldsJson, ')
          ..write('attachmentsJson: $attachmentsJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    vehicleId,
    typeId,
    name,
    documentNumber,
    issueDate,
    validFrom,
    expirationDate,
    lastRenewalDate,
    reminderEnabled,
    reminderLeadMonths,
    reminderRepeatMonths,
    additionalReminderDaysJson,
    afterExpirationDaysJson,
    reminderTime,
    nextReminderOverride,
    notes,
    customFieldsJson,
    attachmentsJson,
    isActive,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleDocumentRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.typeId == this.typeId &&
          other.name == this.name &&
          other.documentNumber == this.documentNumber &&
          other.issueDate == this.issueDate &&
          other.validFrom == this.validFrom &&
          other.expirationDate == this.expirationDate &&
          other.lastRenewalDate == this.lastRenewalDate &&
          other.reminderEnabled == this.reminderEnabled &&
          other.reminderLeadMonths == this.reminderLeadMonths &&
          other.reminderRepeatMonths == this.reminderRepeatMonths &&
          other.additionalReminderDaysJson == this.additionalReminderDaysJson &&
          other.afterExpirationDaysJson == this.afterExpirationDaysJson &&
          other.reminderTime == this.reminderTime &&
          other.nextReminderOverride == this.nextReminderOverride &&
          other.notes == this.notes &&
          other.customFieldsJson == this.customFieldsJson &&
          other.attachmentsJson == this.attachmentsJson &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class VehicleDocumentRecordsCompanion
    extends UpdateCompanion<VehicleDocumentRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String?> typeId;
  final Value<String> name;
  final Value<String?> documentNumber;
  final Value<String?> issueDate;
  final Value<String?> validFrom;
  final Value<String?> expirationDate;
  final Value<String?> lastRenewalDate;
  final Value<bool> reminderEnabled;
  final Value<int> reminderLeadMonths;
  final Value<int> reminderRepeatMonths;
  final Value<String> additionalReminderDaysJson;
  final Value<String> afterExpirationDaysJson;
  final Value<String> reminderTime;
  final Value<String?> nextReminderOverride;
  final Value<String?> notes;
  final Value<String> customFieldsJson;
  final Value<String> attachmentsJson;
  final Value<bool> isActive;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const VehicleDocumentRecordsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.typeId = const Value.absent(),
    this.name = const Value.absent(),
    this.documentNumber = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.validFrom = const Value.absent(),
    this.expirationDate = const Value.absent(),
    this.lastRenewalDate = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.reminderLeadMonths = const Value.absent(),
    this.reminderRepeatMonths = const Value.absent(),
    this.additionalReminderDaysJson = const Value.absent(),
    this.afterExpirationDaysJson = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.nextReminderOverride = const Value.absent(),
    this.notes = const Value.absent(),
    this.customFieldsJson = const Value.absent(),
    this.attachmentsJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleDocumentRecordsCompanion.insert({
    required String id,
    required String vehicleId,
    this.typeId = const Value.absent(),
    required String name,
    this.documentNumber = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.validFrom = const Value.absent(),
    this.expirationDate = const Value.absent(),
    this.lastRenewalDate = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.reminderLeadMonths = const Value.absent(),
    this.reminderRepeatMonths = const Value.absent(),
    this.additionalReminderDaysJson = const Value.absent(),
    this.afterExpirationDaysJson = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.nextReminderOverride = const Value.absent(),
    this.notes = const Value.absent(),
    this.customFieldsJson = const Value.absent(),
    this.attachmentsJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       name = Value(name);
  static Insertable<VehicleDocumentRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? typeId,
    Expression<String>? name,
    Expression<String>? documentNumber,
    Expression<String>? issueDate,
    Expression<String>? validFrom,
    Expression<String>? expirationDate,
    Expression<String>? lastRenewalDate,
    Expression<bool>? reminderEnabled,
    Expression<int>? reminderLeadMonths,
    Expression<int>? reminderRepeatMonths,
    Expression<String>? additionalReminderDaysJson,
    Expression<String>? afterExpirationDaysJson,
    Expression<String>? reminderTime,
    Expression<String>? nextReminderOverride,
    Expression<String>? notes,
    Expression<String>? customFieldsJson,
    Expression<String>? attachmentsJson,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (typeId != null) 'type_id': typeId,
      if (name != null) 'name': name,
      if (documentNumber != null) 'document_number': documentNumber,
      if (issueDate != null) 'issue_date': issueDate,
      if (validFrom != null) 'valid_from': validFrom,
      if (expirationDate != null) 'expiration_date': expirationDate,
      if (lastRenewalDate != null) 'last_renewal_date': lastRenewalDate,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (reminderLeadMonths != null)
        'reminder_lead_months': reminderLeadMonths,
      if (reminderRepeatMonths != null)
        'reminder_repeat_months': reminderRepeatMonths,
      if (additionalReminderDaysJson != null)
        'additional_reminder_days_json': additionalReminderDaysJson,
      if (afterExpirationDaysJson != null)
        'after_expiration_days_json': afterExpirationDaysJson,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (nextReminderOverride != null)
        'next_reminder_override': nextReminderOverride,
      if (notes != null) 'notes': notes,
      if (customFieldsJson != null) 'custom_fields_json': customFieldsJson,
      if (attachmentsJson != null) 'attachments_json': attachmentsJson,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleDocumentRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String?>? typeId,
    Value<String>? name,
    Value<String?>? documentNumber,
    Value<String?>? issueDate,
    Value<String?>? validFrom,
    Value<String?>? expirationDate,
    Value<String?>? lastRenewalDate,
    Value<bool>? reminderEnabled,
    Value<int>? reminderLeadMonths,
    Value<int>? reminderRepeatMonths,
    Value<String>? additionalReminderDaysJson,
    Value<String>? afterExpirationDaysJson,
    Value<String>? reminderTime,
    Value<String?>? nextReminderOverride,
    Value<String?>? notes,
    Value<String>? customFieldsJson,
    Value<String>? attachmentsJson,
    Value<bool>? isActive,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return VehicleDocumentRecordsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      typeId: typeId ?? this.typeId,
      name: name ?? this.name,
      documentNumber: documentNumber ?? this.documentNumber,
      issueDate: issueDate ?? this.issueDate,
      validFrom: validFrom ?? this.validFrom,
      expirationDate: expirationDate ?? this.expirationDate,
      lastRenewalDate: lastRenewalDate ?? this.lastRenewalDate,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderLeadMonths: reminderLeadMonths ?? this.reminderLeadMonths,
      reminderRepeatMonths: reminderRepeatMonths ?? this.reminderRepeatMonths,
      additionalReminderDaysJson:
          additionalReminderDaysJson ?? this.additionalReminderDaysJson,
      afterExpirationDaysJson:
          afterExpirationDaysJson ?? this.afterExpirationDaysJson,
      reminderTime: reminderTime ?? this.reminderTime,
      nextReminderOverride: nextReminderOverride ?? this.nextReminderOverride,
      notes: notes ?? this.notes,
      customFieldsJson: customFieldsJson ?? this.customFieldsJson,
      attachmentsJson: attachmentsJson ?? this.attachmentsJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (typeId.present) {
      map['type_id'] = Variable<String>(typeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (documentNumber.present) {
      map['document_number'] = Variable<String>(documentNumber.value);
    }
    if (issueDate.present) {
      map['issue_date'] = Variable<String>(issueDate.value);
    }
    if (validFrom.present) {
      map['valid_from'] = Variable<String>(validFrom.value);
    }
    if (expirationDate.present) {
      map['expiration_date'] = Variable<String>(expirationDate.value);
    }
    if (lastRenewalDate.present) {
      map['last_renewal_date'] = Variable<String>(lastRenewalDate.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (reminderLeadMonths.present) {
      map['reminder_lead_months'] = Variable<int>(reminderLeadMonths.value);
    }
    if (reminderRepeatMonths.present) {
      map['reminder_repeat_months'] = Variable<int>(reminderRepeatMonths.value);
    }
    if (additionalReminderDaysJson.present) {
      map['additional_reminder_days_json'] = Variable<String>(
        additionalReminderDaysJson.value,
      );
    }
    if (afterExpirationDaysJson.present) {
      map['after_expiration_days_json'] = Variable<String>(
        afterExpirationDaysJson.value,
      );
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (nextReminderOverride.present) {
      map['next_reminder_override'] = Variable<String>(
        nextReminderOverride.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (customFieldsJson.present) {
      map['custom_fields_json'] = Variable<String>(customFieldsJson.value);
    }
    if (attachmentsJson.present) {
      map['attachments_json'] = Variable<String>(attachmentsJson.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleDocumentRecordsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('typeId: $typeId, ')
          ..write('name: $name, ')
          ..write('documentNumber: $documentNumber, ')
          ..write('issueDate: $issueDate, ')
          ..write('validFrom: $validFrom, ')
          ..write('expirationDate: $expirationDate, ')
          ..write('lastRenewalDate: $lastRenewalDate, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('reminderLeadMonths: $reminderLeadMonths, ')
          ..write('reminderRepeatMonths: $reminderRepeatMonths, ')
          ..write('additionalReminderDaysJson: $additionalReminderDaysJson, ')
          ..write('afterExpirationDaysJson: $afterExpirationDaysJson, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('nextReminderOverride: $nextReminderOverride, ')
          ..write('notes: $notes, ')
          ..write('customFieldsJson: $customFieldsJson, ')
          ..write('attachmentsJson: $attachmentsJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentRenewalHistoryTable extends DocumentRenewalHistory
    with TableInfo<$DocumentRenewalHistoryTable, DocumentRenewalHistoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentRenewalHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<String> documentId = GeneratedColumn<String>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicle_document_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _renewalDateMeta = const VerificationMeta(
    'renewalDate',
  );
  @override
  late final GeneratedColumn<String> renewalDate = GeneratedColumn<String>(
    'renewal_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousExpirationDateMeta =
      const VerificationMeta('previousExpirationDate');
  @override
  late final GeneratedColumn<String> previousExpirationDate =
      GeneratedColumn<String>(
        'previous_expiration_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _newExpirationDateMeta = const VerificationMeta(
    'newExpirationDate',
  );
  @override
  late final GeneratedColumn<String> newExpirationDate =
      GeneratedColumn<String>(
        'new_expiration_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    documentId,
    renewalDate,
    previousExpirationDate,
    newExpirationDate,
    note,
    createdAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_renewal_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentRenewalHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('renewal_date')) {
      context.handle(
        _renewalDateMeta,
        renewalDate.isAcceptableOrUnknown(
          data['renewal_date']!,
          _renewalDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_renewalDateMeta);
    }
    if (data.containsKey('previous_expiration_date')) {
      context.handle(
        _previousExpirationDateMeta,
        previousExpirationDate.isAcceptableOrUnknown(
          data['previous_expiration_date']!,
          _previousExpirationDateMeta,
        ),
      );
    }
    if (data.containsKey('new_expiration_date')) {
      context.handle(
        _newExpirationDateMeta,
        newExpirationDate.isAcceptableOrUnknown(
          data['new_expiration_date']!,
          _newExpirationDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_newExpirationDateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentRenewalHistoryRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentRenewalHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_id'],
      )!,
      renewalDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}renewal_date'],
      )!,
      previousExpirationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_expiration_date'],
      ),
      newExpirationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_expiration_date'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
    );
  }

  @override
  $DocumentRenewalHistoryTable createAlias(String alias) {
    return $DocumentRenewalHistoryTable(attachedDatabase, alias);
  }
}

class DocumentRenewalHistoryRow extends DataClass
    implements Insertable<DocumentRenewalHistoryRow> {
  final String id;
  final String documentId;
  final String renewalDate;
  final String? previousExpirationDate;
  final String newExpirationDate;
  final String? note;
  final DateTime? createdAt;
  final String syncStatus;
  const DocumentRenewalHistoryRow({
    required this.id,
    required this.documentId,
    required this.renewalDate,
    this.previousExpirationDate,
    required this.newExpirationDate,
    this.note,
    this.createdAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['document_id'] = Variable<String>(documentId);
    map['renewal_date'] = Variable<String>(renewalDate);
    if (!nullToAbsent || previousExpirationDate != null) {
      map['previous_expiration_date'] = Variable<String>(
        previousExpirationDate,
      );
    }
    map['new_expiration_date'] = Variable<String>(newExpirationDate);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  DocumentRenewalHistoryCompanion toCompanion(bool nullToAbsent) {
    return DocumentRenewalHistoryCompanion(
      id: Value(id),
      documentId: Value(documentId),
      renewalDate: Value(renewalDate),
      previousExpirationDate: previousExpirationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(previousExpirationDate),
      newExpirationDate: Value(newExpirationDate),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory DocumentRenewalHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentRenewalHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      documentId: serializer.fromJson<String>(json['documentId']),
      renewalDate: serializer.fromJson<String>(json['renewalDate']),
      previousExpirationDate: serializer.fromJson<String?>(
        json['previousExpirationDate'],
      ),
      newExpirationDate: serializer.fromJson<String>(json['newExpirationDate']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'documentId': serializer.toJson<String>(documentId),
      'renewalDate': serializer.toJson<String>(renewalDate),
      'previousExpirationDate': serializer.toJson<String?>(
        previousExpirationDate,
      ),
      'newExpirationDate': serializer.toJson<String>(newExpirationDate),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  DocumentRenewalHistoryRow copyWith({
    String? id,
    String? documentId,
    String? renewalDate,
    Value<String?> previousExpirationDate = const Value.absent(),
    String? newExpirationDate,
    Value<String?> note = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    String? syncStatus,
  }) => DocumentRenewalHistoryRow(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    renewalDate: renewalDate ?? this.renewalDate,
    previousExpirationDate: previousExpirationDate.present
        ? previousExpirationDate.value
        : this.previousExpirationDate,
    newExpirationDate: newExpirationDate ?? this.newExpirationDate,
    note: note.present ? note.value : this.note,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  DocumentRenewalHistoryRow copyWithCompanion(
    DocumentRenewalHistoryCompanion data,
  ) {
    return DocumentRenewalHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      renewalDate: data.renewalDate.present
          ? data.renewalDate.value
          : this.renewalDate,
      previousExpirationDate: data.previousExpirationDate.present
          ? data.previousExpirationDate.value
          : this.previousExpirationDate,
      newExpirationDate: data.newExpirationDate.present
          ? data.newExpirationDate.value
          : this.newExpirationDate,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentRenewalHistoryRow(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('renewalDate: $renewalDate, ')
          ..write('previousExpirationDate: $previousExpirationDate, ')
          ..write('newExpirationDate: $newExpirationDate, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    renewalDate,
    previousExpirationDate,
    newExpirationDate,
    note,
    createdAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentRenewalHistoryRow &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.renewalDate == this.renewalDate &&
          other.previousExpirationDate == this.previousExpirationDate &&
          other.newExpirationDate == this.newExpirationDate &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus);
}

class DocumentRenewalHistoryCompanion
    extends UpdateCompanion<DocumentRenewalHistoryRow> {
  final Value<String> id;
  final Value<String> documentId;
  final Value<String> renewalDate;
  final Value<String?> previousExpirationDate;
  final Value<String> newExpirationDate;
  final Value<String?> note;
  final Value<DateTime?> createdAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const DocumentRenewalHistoryCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.renewalDate = const Value.absent(),
    this.previousExpirationDate = const Value.absent(),
    this.newExpirationDate = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentRenewalHistoryCompanion.insert({
    required String id,
    required String documentId,
    required String renewalDate,
    this.previousExpirationDate = const Value.absent(),
    required String newExpirationDate,
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       documentId = Value(documentId),
       renewalDate = Value(renewalDate),
       newExpirationDate = Value(newExpirationDate);
  static Insertable<DocumentRenewalHistoryRow> custom({
    Expression<String>? id,
    Expression<String>? documentId,
    Expression<String>? renewalDate,
    Expression<String>? previousExpirationDate,
    Expression<String>? newExpirationDate,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (renewalDate != null) 'renewal_date': renewalDate,
      if (previousExpirationDate != null)
        'previous_expiration_date': previousExpirationDate,
      if (newExpirationDate != null) 'new_expiration_date': newExpirationDate,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentRenewalHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? documentId,
    Value<String>? renewalDate,
    Value<String?>? previousExpirationDate,
    Value<String>? newExpirationDate,
    Value<String?>? note,
    Value<DateTime?>? createdAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return DocumentRenewalHistoryCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      renewalDate: renewalDate ?? this.renewalDate,
      previousExpirationDate:
          previousExpirationDate ?? this.previousExpirationDate,
      newExpirationDate: newExpirationDate ?? this.newExpirationDate,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<String>(documentId.value);
    }
    if (renewalDate.present) {
      map['renewal_date'] = Variable<String>(renewalDate.value);
    }
    if (previousExpirationDate.present) {
      map['previous_expiration_date'] = Variable<String>(
        previousExpirationDate.value,
      );
    }
    if (newExpirationDate.present) {
      map['new_expiration_date'] = Variable<String>(newExpirationDate.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentRenewalHistoryCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('renewalDate: $renewalDate, ')
          ..write('previousExpirationDate: $previousExpirationDate, ')
          ..write('newExpirationDate: $newExpirationDate, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentRemindersTable extends DocumentReminders
    with TableInfo<$DocumentRemindersTable, DocumentReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  @override
  late final GeneratedColumn<String> documentId = GeneratedColumn<String>(
    'document_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicle_document_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationIdMeta = const VerificationMeta(
    'notificationId',
  );
  @override
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
    'notification_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    documentId,
    dueDate,
    kind,
    notificationId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_documentIdMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('notification_id')) {
      context.handle(
        _notificationIdMeta,
        notificationId.isAcceptableOrUnknown(
          data['notification_id']!,
          _notificationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_id'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      notificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $DocumentRemindersTable createAlias(String alias) {
    return $DocumentRemindersTable(attachedDatabase, alias);
  }
}

class DocumentReminderRow extends DataClass
    implements Insertable<DocumentReminderRow> {
  final String id;
  final String documentId;
  final String dueDate;
  final String kind;
  final int notificationId;
  final DateTime? createdAt;
  const DocumentReminderRow({
    required this.id,
    required this.documentId,
    required this.dueDate,
    required this.kind,
    required this.notificationId,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['document_id'] = Variable<String>(documentId);
    map['due_date'] = Variable<String>(dueDate);
    map['kind'] = Variable<String>(kind);
    map['notification_id'] = Variable<int>(notificationId);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    return map;
  }

  DocumentRemindersCompanion toCompanion(bool nullToAbsent) {
    return DocumentRemindersCompanion(
      id: Value(id),
      documentId: Value(documentId),
      dueDate: Value(dueDate),
      kind: Value(kind),
      notificationId: Value(notificationId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory DocumentReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentReminderRow(
      id: serializer.fromJson<String>(json['id']),
      documentId: serializer.fromJson<String>(json['documentId']),
      dueDate: serializer.fromJson<String>(json['dueDate']),
      kind: serializer.fromJson<String>(json['kind']),
      notificationId: serializer.fromJson<int>(json['notificationId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'documentId': serializer.toJson<String>(documentId),
      'dueDate': serializer.toJson<String>(dueDate),
      'kind': serializer.toJson<String>(kind),
      'notificationId': serializer.toJson<int>(notificationId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
    };
  }

  DocumentReminderRow copyWith({
    String? id,
    String? documentId,
    String? dueDate,
    String? kind,
    int? notificationId,
    Value<DateTime?> createdAt = const Value.absent(),
  }) => DocumentReminderRow(
    id: id ?? this.id,
    documentId: documentId ?? this.documentId,
    dueDate: dueDate ?? this.dueDate,
    kind: kind ?? this.kind,
    notificationId: notificationId ?? this.notificationId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  DocumentReminderRow copyWithCompanion(DocumentRemindersCompanion data) {
    return DocumentReminderRow(
      id: data.id.present ? data.id.value : this.id,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      kind: data.kind.present ? data.kind.value : this.kind,
      notificationId: data.notificationId.present
          ? data.notificationId.value
          : this.notificationId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentReminderRow(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('dueDate: $dueDate, ')
          ..write('kind: $kind, ')
          ..write('notificationId: $notificationId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, documentId, dueDate, kind, notificationId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentReminderRow &&
          other.id == this.id &&
          other.documentId == this.documentId &&
          other.dueDate == this.dueDate &&
          other.kind == this.kind &&
          other.notificationId == this.notificationId &&
          other.createdAt == this.createdAt);
}

class DocumentRemindersCompanion extends UpdateCompanion<DocumentReminderRow> {
  final Value<String> id;
  final Value<String> documentId;
  final Value<String> dueDate;
  final Value<String> kind;
  final Value<int> notificationId;
  final Value<DateTime?> createdAt;
  final Value<int> rowid;
  const DocumentRemindersCompanion({
    this.id = const Value.absent(),
    this.documentId = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.kind = const Value.absent(),
    this.notificationId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentRemindersCompanion.insert({
    required String id,
    required String documentId,
    required String dueDate,
    required String kind,
    required int notificationId,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       documentId = Value(documentId),
       dueDate = Value(dueDate),
       kind = Value(kind),
       notificationId = Value(notificationId);
  static Insertable<DocumentReminderRow> custom({
    Expression<String>? id,
    Expression<String>? documentId,
    Expression<String>? dueDate,
    Expression<String>? kind,
    Expression<int>? notificationId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (documentId != null) 'document_id': documentId,
      if (dueDate != null) 'due_date': dueDate,
      if (kind != null) 'kind': kind,
      if (notificationId != null) 'notification_id': notificationId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentRemindersCompanion copyWith({
    Value<String>? id,
    Value<String>? documentId,
    Value<String>? dueDate,
    Value<String>? kind,
    Value<int>? notificationId,
    Value<DateTime?>? createdAt,
    Value<int>? rowid,
  }) {
    return DocumentRemindersCompanion(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      dueDate: dueDate ?? this.dueDate,
      kind: kind ?? this.kind,
      notificationId: notificationId ?? this.notificationId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<String>(documentId.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentRemindersCompanion(')
          ..write('id: $id, ')
          ..write('documentId: $documentId, ')
          ..write('dueDate: $dueDate, ')
          ..write('kind: $kind, ')
          ..write('notificationId: $notificationId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComponentCatalogTable extends ComponentCatalog
    with TableInfo<$ComponentCatalogTable, ComponentCatalogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComponentCatalogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('part'),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultIntervalKmMeta = const VerificationMeta(
    'defaultIntervalKm',
  );
  @override
  late final GeneratedColumn<int> defaultIntervalKm = GeneratedColumn<int>(
    'default_interval_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultIntervalMonthsMeta =
      const VerificationMeta('defaultIntervalMonths');
  @override
  late final GeneratedColumn<int> defaultIntervalMonths = GeneratedColumn<int>(
    'default_interval_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _ownerVehicleIdMeta = const VerificationMeta(
    'ownerVehicleId',
  );
  @override
  late final GeneratedColumn<String> ownerVehicleId = GeneratedColumn<String>(
    'owner_vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    description,
    iconKey,
    imagePath,
    defaultIntervalKm,
    defaultIntervalMonths,
    isCustom,
    isActive,
    ownerVehicleId,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'component_catalog';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComponentCatalogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('default_interval_km')) {
      context.handle(
        _defaultIntervalKmMeta,
        defaultIntervalKm.isAcceptableOrUnknown(
          data['default_interval_km']!,
          _defaultIntervalKmMeta,
        ),
      );
    }
    if (data.containsKey('default_interval_months')) {
      context.handle(
        _defaultIntervalMonthsMeta,
        defaultIntervalMonths.isAcceptableOrUnknown(
          data['default_interval_months']!,
          _defaultIntervalMonthsMeta,
        ),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('owner_vehicle_id')) {
      context.handle(
        _ownerVehicleIdMeta,
        ownerVehicleId.isAcceptableOrUnknown(
          data['owner_vehicle_id']!,
          _ownerVehicleIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComponentCatalogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComponentCatalogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      defaultIntervalKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_interval_km'],
      ),
      defaultIntervalMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_interval_months'],
      ),
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      ownerVehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_vehicle_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ComponentCatalogTable createAlias(String alias) {
    return $ComponentCatalogTable(attachedDatabase, alias);
  }
}

class ComponentCatalogRow extends DataClass
    implements Insertable<ComponentCatalogRow> {
  final String id;
  final String name;
  final String category;
  final String? description;
  final String iconKey;
  final String? imagePath;
  final int? defaultIntervalKm;
  final int? defaultIntervalMonths;
  final bool isCustom;
  final bool isActive;
  final String? ownerVehicleId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const ComponentCatalogRow({
    required this.id,
    required this.name,
    required this.category,
    this.description,
    required this.iconKey,
    this.imagePath,
    this.defaultIntervalKm,
    this.defaultIntervalMonths,
    required this.isCustom,
    required this.isActive,
    this.ownerVehicleId,
    this.createdAt,
    this.updatedAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['icon_key'] = Variable<String>(iconKey);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    if (!nullToAbsent || defaultIntervalKm != null) {
      map['default_interval_km'] = Variable<int>(defaultIntervalKm);
    }
    if (!nullToAbsent || defaultIntervalMonths != null) {
      map['default_interval_months'] = Variable<int>(defaultIntervalMonths);
    }
    map['is_custom'] = Variable<bool>(isCustom);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || ownerVehicleId != null) {
      map['owner_vehicle_id'] = Variable<String>(ownerVehicleId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ComponentCatalogCompanion toCompanion(bool nullToAbsent) {
    return ComponentCatalogCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      iconKey: Value(iconKey),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      defaultIntervalKm: defaultIntervalKm == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultIntervalKm),
      defaultIntervalMonths: defaultIntervalMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultIntervalMonths),
      isCustom: Value(isCustom),
      isActive: Value(isActive),
      ownerVehicleId: ownerVehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerVehicleId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ComponentCatalogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComponentCatalogRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      description: serializer.fromJson<String?>(json['description']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      defaultIntervalKm: serializer.fromJson<int?>(json['defaultIntervalKm']),
      defaultIntervalMonths: serializer.fromJson<int?>(
        json['defaultIntervalMonths'],
      ),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      ownerVehicleId: serializer.fromJson<String?>(json['ownerVehicleId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'description': serializer.toJson<String?>(description),
      'iconKey': serializer.toJson<String>(iconKey),
      'imagePath': serializer.toJson<String?>(imagePath),
      'defaultIntervalKm': serializer.toJson<int?>(defaultIntervalKm),
      'defaultIntervalMonths': serializer.toJson<int?>(defaultIntervalMonths),
      'isCustom': serializer.toJson<bool>(isCustom),
      'isActive': serializer.toJson<bool>(isActive),
      'ownerVehicleId': serializer.toJson<String?>(ownerVehicleId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ComponentCatalogRow copyWith({
    String? id,
    String? name,
    String? category,
    Value<String?> description = const Value.absent(),
    String? iconKey,
    Value<String?> imagePath = const Value.absent(),
    Value<int?> defaultIntervalKm = const Value.absent(),
    Value<int?> defaultIntervalMonths = const Value.absent(),
    bool? isCustom,
    bool? isActive,
    Value<String?> ownerVehicleId = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ComponentCatalogRow(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    description: description.present ? description.value : this.description,
    iconKey: iconKey ?? this.iconKey,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    defaultIntervalKm: defaultIntervalKm.present
        ? defaultIntervalKm.value
        : this.defaultIntervalKm,
    defaultIntervalMonths: defaultIntervalMonths.present
        ? defaultIntervalMonths.value
        : this.defaultIntervalMonths,
    isCustom: isCustom ?? this.isCustom,
    isActive: isActive ?? this.isActive,
    ownerVehicleId: ownerVehicleId.present
        ? ownerVehicleId.value
        : this.ownerVehicleId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ComponentCatalogRow copyWithCompanion(ComponentCatalogCompanion data) {
    return ComponentCatalogRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      description: data.description.present
          ? data.description.value
          : this.description,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      defaultIntervalKm: data.defaultIntervalKm.present
          ? data.defaultIntervalKm.value
          : this.defaultIntervalKm,
      defaultIntervalMonths: data.defaultIntervalMonths.present
          ? data.defaultIntervalMonths.value
          : this.defaultIntervalMonths,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      ownerVehicleId: data.ownerVehicleId.present
          ? data.ownerVehicleId.value
          : this.ownerVehicleId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComponentCatalogRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('iconKey: $iconKey, ')
          ..write('imagePath: $imagePath, ')
          ..write('defaultIntervalKm: $defaultIntervalKm, ')
          ..write('defaultIntervalMonths: $defaultIntervalMonths, ')
          ..write('isCustom: $isCustom, ')
          ..write('isActive: $isActive, ')
          ..write('ownerVehicleId: $ownerVehicleId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    description,
    iconKey,
    imagePath,
    defaultIntervalKm,
    defaultIntervalMonths,
    isCustom,
    isActive,
    ownerVehicleId,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComponentCatalogRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.description == this.description &&
          other.iconKey == this.iconKey &&
          other.imagePath == this.imagePath &&
          other.defaultIntervalKm == this.defaultIntervalKm &&
          other.defaultIntervalMonths == this.defaultIntervalMonths &&
          other.isCustom == this.isCustom &&
          other.isActive == this.isActive &&
          other.ownerVehicleId == this.ownerVehicleId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class ComponentCatalogCompanion extends UpdateCompanion<ComponentCatalogRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> category;
  final Value<String?> description;
  final Value<String> iconKey;
  final Value<String?> imagePath;
  final Value<int?> defaultIntervalKm;
  final Value<int?> defaultIntervalMonths;
  final Value<bool> isCustom;
  final Value<bool> isActive;
  final Value<String?> ownerVehicleId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ComponentCatalogCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.defaultIntervalKm = const Value.absent(),
    this.defaultIntervalMonths = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isActive = const Value.absent(),
    this.ownerVehicleId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComponentCatalogCompanion.insert({
    required String id,
    required String name,
    required String category,
    this.description = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.defaultIntervalKm = const Value.absent(),
    this.defaultIntervalMonths = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isActive = const Value.absent(),
    this.ownerVehicleId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       category = Value(category);
  static Insertable<ComponentCatalogRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? description,
    Expression<String>? iconKey,
    Expression<String>? imagePath,
    Expression<int>? defaultIntervalKm,
    Expression<int>? defaultIntervalMonths,
    Expression<bool>? isCustom,
    Expression<bool>? isActive,
    Expression<String>? ownerVehicleId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (iconKey != null) 'icon_key': iconKey,
      if (imagePath != null) 'image_path': imagePath,
      if (defaultIntervalKm != null) 'default_interval_km': defaultIntervalKm,
      if (defaultIntervalMonths != null)
        'default_interval_months': defaultIntervalMonths,
      if (isCustom != null) 'is_custom': isCustom,
      if (isActive != null) 'is_active': isActive,
      if (ownerVehicleId != null) 'owner_vehicle_id': ownerVehicleId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComponentCatalogCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? category,
    Value<String?>? description,
    Value<String>? iconKey,
    Value<String?>? imagePath,
    Value<int?>? defaultIntervalKm,
    Value<int?>? defaultIntervalMonths,
    Value<bool>? isCustom,
    Value<bool>? isActive,
    Value<String?>? ownerVehicleId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ComponentCatalogCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      iconKey: iconKey ?? this.iconKey,
      imagePath: imagePath ?? this.imagePath,
      defaultIntervalKm: defaultIntervalKm ?? this.defaultIntervalKm,
      defaultIntervalMonths:
          defaultIntervalMonths ?? this.defaultIntervalMonths,
      isCustom: isCustom ?? this.isCustom,
      isActive: isActive ?? this.isActive,
      ownerVehicleId: ownerVehicleId ?? this.ownerVehicleId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (defaultIntervalKm.present) {
      map['default_interval_km'] = Variable<int>(defaultIntervalKm.value);
    }
    if (defaultIntervalMonths.present) {
      map['default_interval_months'] = Variable<int>(
        defaultIntervalMonths.value,
      );
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (ownerVehicleId.present) {
      map['owner_vehicle_id'] = Variable<String>(ownerVehicleId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComponentCatalogCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('iconKey: $iconKey, ')
          ..write('imagePath: $imagePath, ')
          ..write('defaultIntervalKm: $defaultIntervalKm, ')
          ..write('defaultIntervalMonths: $defaultIntervalMonths, ')
          ..write('isCustom: $isCustom, ')
          ..write('isActive: $isActive, ')
          ..write('ownerVehicleId: $ownerVehicleId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComponentCompatibilitiesTable extends ComponentCompatibilities
    with TableInfo<$ComponentCompatibilitiesTable, ComponentCompatibilityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComponentCompatibilitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _componentIdMeta = const VerificationMeta(
    'componentId',
  );
  @override
  late final GeneratedColumn<String> componentId = GeneratedColumn<String>(
    'component_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES component_catalog (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _vehicleTypesJsonMeta = const VerificationMeta(
    'vehicleTypesJson',
  );
  @override
  late final GeneratedColumn<String> vehicleTypesJson = GeneratedColumn<String>(
    'vehicle_types_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _transmissionTypesJsonMeta =
      const VerificationMeta('transmissionTypesJson');
  @override
  late final GeneratedColumn<String> transmissionTypesJson =
      GeneratedColumn<String>(
        'transmission_types_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _modelKeywordsJsonMeta = const VerificationMeta(
    'modelKeywordsJson',
  );
  @override
  late final GeneratedColumn<String> modelKeywordsJson =
      GeneratedColumn<String>(
        'model_keywords_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _excludeModelKeywordsJsonMeta =
      const VerificationMeta('excludeModelKeywordsJson');
  @override
  late final GeneratedColumn<String> excludeModelKeywordsJson =
      GeneratedColumn<String>(
        'exclude_model_keywords_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _requiresLiquidCoolingMeta =
      const VerificationMeta('requiresLiquidCooling');
  @override
  late final GeneratedColumn<bool> requiresLiquidCooling =
      GeneratedColumn<bool>(
        'requires_liquid_cooling',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("requires_liquid_cooling" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    componentId,
    vehicleTypesJson,
    transmissionTypesJson,
    modelKeywordsJson,
    excludeModelKeywordsJson,
    requiresLiquidCooling,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'component_compatibilities';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComponentCompatibilityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('component_id')) {
      context.handle(
        _componentIdMeta,
        componentId.isAcceptableOrUnknown(
          data['component_id']!,
          _componentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_componentIdMeta);
    }
    if (data.containsKey('vehicle_types_json')) {
      context.handle(
        _vehicleTypesJsonMeta,
        vehicleTypesJson.isAcceptableOrUnknown(
          data['vehicle_types_json']!,
          _vehicleTypesJsonMeta,
        ),
      );
    }
    if (data.containsKey('transmission_types_json')) {
      context.handle(
        _transmissionTypesJsonMeta,
        transmissionTypesJson.isAcceptableOrUnknown(
          data['transmission_types_json']!,
          _transmissionTypesJsonMeta,
        ),
      );
    }
    if (data.containsKey('model_keywords_json')) {
      context.handle(
        _modelKeywordsJsonMeta,
        modelKeywordsJson.isAcceptableOrUnknown(
          data['model_keywords_json']!,
          _modelKeywordsJsonMeta,
        ),
      );
    }
    if (data.containsKey('exclude_model_keywords_json')) {
      context.handle(
        _excludeModelKeywordsJsonMeta,
        excludeModelKeywordsJson.isAcceptableOrUnknown(
          data['exclude_model_keywords_json']!,
          _excludeModelKeywordsJsonMeta,
        ),
      );
    }
    if (data.containsKey('requires_liquid_cooling')) {
      context.handle(
        _requiresLiquidCoolingMeta,
        requiresLiquidCooling.isAcceptableOrUnknown(
          data['requires_liquid_cooling']!,
          _requiresLiquidCoolingMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComponentCompatibilityRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComponentCompatibilityRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      componentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}component_id'],
      )!,
      vehicleTypesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_types_json'],
      )!,
      transmissionTypesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transmission_types_json'],
      )!,
      modelKeywordsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_keywords_json'],
      )!,
      excludeModelKeywordsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exclude_model_keywords_json'],
      )!,
      requiresLiquidCooling: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requires_liquid_cooling'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $ComponentCompatibilitiesTable createAlias(String alias) {
    return $ComponentCompatibilitiesTable(attachedDatabase, alias);
  }
}

class ComponentCompatibilityRow extends DataClass
    implements Insertable<ComponentCompatibilityRow> {
  final String id;
  final String componentId;
  final String vehicleTypesJson;
  final String transmissionTypesJson;
  final String modelKeywordsJson;
  final String excludeModelKeywordsJson;
  final bool requiresLiquidCooling;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  const ComponentCompatibilityRow({
    required this.id,
    required this.componentId,
    required this.vehicleTypesJson,
    required this.transmissionTypesJson,
    required this.modelKeywordsJson,
    required this.excludeModelKeywordsJson,
    required this.requiresLiquidCooling,
    this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['component_id'] = Variable<String>(componentId);
    map['vehicle_types_json'] = Variable<String>(vehicleTypesJson);
    map['transmission_types_json'] = Variable<String>(transmissionTypesJson);
    map['model_keywords_json'] = Variable<String>(modelKeywordsJson);
    map['exclude_model_keywords_json'] = Variable<String>(
      excludeModelKeywordsJson,
    );
    map['requires_liquid_cooling'] = Variable<bool>(requiresLiquidCooling);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  ComponentCompatibilitiesCompanion toCompanion(bool nullToAbsent) {
    return ComponentCompatibilitiesCompanion(
      id: Value(id),
      componentId: Value(componentId),
      vehicleTypesJson: Value(vehicleTypesJson),
      transmissionTypesJson: Value(transmissionTypesJson),
      modelKeywordsJson: Value(modelKeywordsJson),
      excludeModelKeywordsJson: Value(excludeModelKeywordsJson),
      requiresLiquidCooling: Value(requiresLiquidCooling),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory ComponentCompatibilityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComponentCompatibilityRow(
      id: serializer.fromJson<String>(json['id']),
      componentId: serializer.fromJson<String>(json['componentId']),
      vehicleTypesJson: serializer.fromJson<String>(json['vehicleTypesJson']),
      transmissionTypesJson: serializer.fromJson<String>(
        json['transmissionTypesJson'],
      ),
      modelKeywordsJson: serializer.fromJson<String>(json['modelKeywordsJson']),
      excludeModelKeywordsJson: serializer.fromJson<String>(
        json['excludeModelKeywordsJson'],
      ),
      requiresLiquidCooling: serializer.fromJson<bool>(
        json['requiresLiquidCooling'],
      ),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'componentId': serializer.toJson<String>(componentId),
      'vehicleTypesJson': serializer.toJson<String>(vehicleTypesJson),
      'transmissionTypesJson': serializer.toJson<String>(transmissionTypesJson),
      'modelKeywordsJson': serializer.toJson<String>(modelKeywordsJson),
      'excludeModelKeywordsJson': serializer.toJson<String>(
        excludeModelKeywordsJson,
      ),
      'requiresLiquidCooling': serializer.toJson<bool>(requiresLiquidCooling),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  ComponentCompatibilityRow copyWith({
    String? id,
    String? componentId,
    String? vehicleTypesJson,
    String? transmissionTypesJson,
    String? modelKeywordsJson,
    String? excludeModelKeywordsJson,
    bool? requiresLiquidCooling,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => ComponentCompatibilityRow(
    id: id ?? this.id,
    componentId: componentId ?? this.componentId,
    vehicleTypesJson: vehicleTypesJson ?? this.vehicleTypesJson,
    transmissionTypesJson: transmissionTypesJson ?? this.transmissionTypesJson,
    modelKeywordsJson: modelKeywordsJson ?? this.modelKeywordsJson,
    excludeModelKeywordsJson:
        excludeModelKeywordsJson ?? this.excludeModelKeywordsJson,
    requiresLiquidCooling: requiresLiquidCooling ?? this.requiresLiquidCooling,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  ComponentCompatibilityRow copyWithCompanion(
    ComponentCompatibilitiesCompanion data,
  ) {
    return ComponentCompatibilityRow(
      id: data.id.present ? data.id.value : this.id,
      componentId: data.componentId.present
          ? data.componentId.value
          : this.componentId,
      vehicleTypesJson: data.vehicleTypesJson.present
          ? data.vehicleTypesJson.value
          : this.vehicleTypesJson,
      transmissionTypesJson: data.transmissionTypesJson.present
          ? data.transmissionTypesJson.value
          : this.transmissionTypesJson,
      modelKeywordsJson: data.modelKeywordsJson.present
          ? data.modelKeywordsJson.value
          : this.modelKeywordsJson,
      excludeModelKeywordsJson: data.excludeModelKeywordsJson.present
          ? data.excludeModelKeywordsJson.value
          : this.excludeModelKeywordsJson,
      requiresLiquidCooling: data.requiresLiquidCooling.present
          ? data.requiresLiquidCooling.value
          : this.requiresLiquidCooling,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComponentCompatibilityRow(')
          ..write('id: $id, ')
          ..write('componentId: $componentId, ')
          ..write('vehicleTypesJson: $vehicleTypesJson, ')
          ..write('transmissionTypesJson: $transmissionTypesJson, ')
          ..write('modelKeywordsJson: $modelKeywordsJson, ')
          ..write('excludeModelKeywordsJson: $excludeModelKeywordsJson, ')
          ..write('requiresLiquidCooling: $requiresLiquidCooling, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    componentId,
    vehicleTypesJson,
    transmissionTypesJson,
    modelKeywordsJson,
    excludeModelKeywordsJson,
    requiresLiquidCooling,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComponentCompatibilityRow &&
          other.id == this.id &&
          other.componentId == this.componentId &&
          other.vehicleTypesJson == this.vehicleTypesJson &&
          other.transmissionTypesJson == this.transmissionTypesJson &&
          other.modelKeywordsJson == this.modelKeywordsJson &&
          other.excludeModelKeywordsJson == this.excludeModelKeywordsJson &&
          other.requiresLiquidCooling == this.requiresLiquidCooling &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ComponentCompatibilitiesCompanion
    extends UpdateCompanion<ComponentCompatibilityRow> {
  final Value<String> id;
  final Value<String> componentId;
  final Value<String> vehicleTypesJson;
  final Value<String> transmissionTypesJson;
  final Value<String> modelKeywordsJson;
  final Value<String> excludeModelKeywordsJson;
  final Value<bool> requiresLiquidCooling;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int> rowid;
  const ComponentCompatibilitiesCompanion({
    this.id = const Value.absent(),
    this.componentId = const Value.absent(),
    this.vehicleTypesJson = const Value.absent(),
    this.transmissionTypesJson = const Value.absent(),
    this.modelKeywordsJson = const Value.absent(),
    this.excludeModelKeywordsJson = const Value.absent(),
    this.requiresLiquidCooling = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComponentCompatibilitiesCompanion.insert({
    required String id,
    required String componentId,
    this.vehicleTypesJson = const Value.absent(),
    this.transmissionTypesJson = const Value.absent(),
    this.modelKeywordsJson = const Value.absent(),
    this.excludeModelKeywordsJson = const Value.absent(),
    this.requiresLiquidCooling = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       componentId = Value(componentId);
  static Insertable<ComponentCompatibilityRow> custom({
    Expression<String>? id,
    Expression<String>? componentId,
    Expression<String>? vehicleTypesJson,
    Expression<String>? transmissionTypesJson,
    Expression<String>? modelKeywordsJson,
    Expression<String>? excludeModelKeywordsJson,
    Expression<bool>? requiresLiquidCooling,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (componentId != null) 'component_id': componentId,
      if (vehicleTypesJson != null) 'vehicle_types_json': vehicleTypesJson,
      if (transmissionTypesJson != null)
        'transmission_types_json': transmissionTypesJson,
      if (modelKeywordsJson != null) 'model_keywords_json': modelKeywordsJson,
      if (excludeModelKeywordsJson != null)
        'exclude_model_keywords_json': excludeModelKeywordsJson,
      if (requiresLiquidCooling != null)
        'requires_liquid_cooling': requiresLiquidCooling,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComponentCompatibilitiesCompanion copyWith({
    Value<String>? id,
    Value<String>? componentId,
    Value<String>? vehicleTypesJson,
    Value<String>? transmissionTypesJson,
    Value<String>? modelKeywordsJson,
    Value<String>? excludeModelKeywordsJson,
    Value<bool>? requiresLiquidCooling,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<int>? rowid,
  }) {
    return ComponentCompatibilitiesCompanion(
      id: id ?? this.id,
      componentId: componentId ?? this.componentId,
      vehicleTypesJson: vehicleTypesJson ?? this.vehicleTypesJson,
      transmissionTypesJson:
          transmissionTypesJson ?? this.transmissionTypesJson,
      modelKeywordsJson: modelKeywordsJson ?? this.modelKeywordsJson,
      excludeModelKeywordsJson:
          excludeModelKeywordsJson ?? this.excludeModelKeywordsJson,
      requiresLiquidCooling:
          requiresLiquidCooling ?? this.requiresLiquidCooling,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (componentId.present) {
      map['component_id'] = Variable<String>(componentId.value);
    }
    if (vehicleTypesJson.present) {
      map['vehicle_types_json'] = Variable<String>(vehicleTypesJson.value);
    }
    if (transmissionTypesJson.present) {
      map['transmission_types_json'] = Variable<String>(
        transmissionTypesJson.value,
      );
    }
    if (modelKeywordsJson.present) {
      map['model_keywords_json'] = Variable<String>(modelKeywordsJson.value);
    }
    if (excludeModelKeywordsJson.present) {
      map['exclude_model_keywords_json'] = Variable<String>(
        excludeModelKeywordsJson.value,
      );
    }
    if (requiresLiquidCooling.present) {
      map['requires_liquid_cooling'] = Variable<bool>(
        requiresLiquidCooling.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComponentCompatibilitiesCompanion(')
          ..write('id: $id, ')
          ..write('componentId: $componentId, ')
          ..write('vehicleTypesJson: $vehicleTypesJson, ')
          ..write('transmissionTypesJson: $transmissionTypesJson, ')
          ..write('modelKeywordsJson: $modelKeywordsJson, ')
          ..write('excludeModelKeywordsJson: $excludeModelKeywordsJson, ')
          ..write('requiresLiquidCooling: $requiresLiquidCooling, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleComponentsTable extends VehicleComponents
    with TableInfo<$VehicleComponentsTable, VehicleComponentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _catalogIdMeta = const VerificationMeta(
    'catalogId',
  );
  @override
  late final GeneratedColumn<String> catalogId = GeneratedColumn<String>(
    'catalog_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES component_catalog (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('part'),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partNumberMeta = const VerificationMeta(
    'partNumber',
  );
  @override
  late final GeneratedColumn<String> partNumber = GeneratedColumn<String>(
    'part_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _installationDateMeta = const VerificationMeta(
    'installationDate',
  );
  @override
  late final GeneratedColumn<String> installationDate = GeneratedColumn<String>(
    'installation_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _installationOdometerMeta =
      const VerificationMeta('installationOdometer');
  @override
  late final GeneratedColumn<int> installationOdometer = GeneratedColumn<int>(
    'installation_odometer',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('good'),
  );
  static const VerificationMeta _replacementIntervalKmMeta =
      const VerificationMeta('replacementIntervalKm');
  @override
  late final GeneratedColumn<int> replacementIntervalKm = GeneratedColumn<int>(
    'replacement_interval_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _replacementIntervalMonthsMeta =
      const VerificationMeta('replacementIntervalMonths');
  @override
  late final GeneratedColumn<int> replacementIntervalMonths =
      GeneratedColumn<int>(
        'replacement_interval_months',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _purchasePriceMeta = const VerificationMeta(
    'purchasePrice',
  );
  @override
  late final GeneratedColumn<double> purchasePrice = GeneratedColumn<double>(
    'purchase_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supplierMeta = const VerificationMeta(
    'supplier',
  );
  @override
  late final GeneratedColumn<String> supplier = GeneratedColumn<String>(
    'supplier',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    catalogId,
    name,
    category,
    iconKey,
    imagePath,
    brand,
    model,
    partNumber,
    installationDate,
    installationOdometer,
    condition,
    replacementIntervalKm,
    replacementIntervalMonths,
    purchasePrice,
    supplier,
    notes,
    isActive,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleComponentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('catalog_id')) {
      context.handle(
        _catalogIdMeta,
        catalogId.isAcceptableOrUnknown(data['catalog_id']!, _catalogIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('part_number')) {
      context.handle(
        _partNumberMeta,
        partNumber.isAcceptableOrUnknown(data['part_number']!, _partNumberMeta),
      );
    }
    if (data.containsKey('installation_date')) {
      context.handle(
        _installationDateMeta,
        installationDate.isAcceptableOrUnknown(
          data['installation_date']!,
          _installationDateMeta,
        ),
      );
    }
    if (data.containsKey('installation_odometer')) {
      context.handle(
        _installationOdometerMeta,
        installationOdometer.isAcceptableOrUnknown(
          data['installation_odometer']!,
          _installationOdometerMeta,
        ),
      );
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('replacement_interval_km')) {
      context.handle(
        _replacementIntervalKmMeta,
        replacementIntervalKm.isAcceptableOrUnknown(
          data['replacement_interval_km']!,
          _replacementIntervalKmMeta,
        ),
      );
    }
    if (data.containsKey('replacement_interval_months')) {
      context.handle(
        _replacementIntervalMonthsMeta,
        replacementIntervalMonths.isAcceptableOrUnknown(
          data['replacement_interval_months']!,
          _replacementIntervalMonthsMeta,
        ),
      );
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
        _purchasePriceMeta,
        purchasePrice.isAcceptableOrUnknown(
          data['purchase_price']!,
          _purchasePriceMeta,
        ),
      );
    }
    if (data.containsKey('supplier')) {
      context.handle(
        _supplierMeta,
        supplier.isAcceptableOrUnknown(data['supplier']!, _supplierMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleComponentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleComponentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      catalogId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catalog_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      partNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_number'],
      ),
      installationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}installation_date'],
      ),
      installationOdometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installation_odometer'],
      ),
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      replacementIntervalKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}replacement_interval_km'],
      ),
      replacementIntervalMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}replacement_interval_months'],
      ),
      purchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_price'],
      ),
      supplier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $VehicleComponentsTable createAlias(String alias) {
    return $VehicleComponentsTable(attachedDatabase, alias);
  }
}

class VehicleComponentRow extends DataClass
    implements Insertable<VehicleComponentRow> {
  final String id;
  final String vehicleId;
  final String? catalogId;
  final String name;
  final String category;
  final String iconKey;
  final String? imagePath;
  final String? brand;
  final String? model;
  final String? partNumber;
  final String? installationDate;
  final int? installationOdometer;
  final String condition;
  final int? replacementIntervalKm;
  final int? replacementIntervalMonths;
  final double? purchasePrice;
  final String? supplier;
  final String? notes;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String syncStatus;
  final DateTime? deletedAt;
  const VehicleComponentRow({
    required this.id,
    required this.vehicleId,
    this.catalogId,
    required this.name,
    required this.category,
    required this.iconKey,
    this.imagePath,
    this.brand,
    this.model,
    this.partNumber,
    this.installationDate,
    this.installationOdometer,
    required this.condition,
    this.replacementIntervalKm,
    this.replacementIntervalMonths,
    this.purchasePrice,
    this.supplier,
    this.notes,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
    required this.syncStatus,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    if (!nullToAbsent || catalogId != null) {
      map['catalog_id'] = Variable<String>(catalogId);
    }
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['icon_key'] = Variable<String>(iconKey);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || partNumber != null) {
      map['part_number'] = Variable<String>(partNumber);
    }
    if (!nullToAbsent || installationDate != null) {
      map['installation_date'] = Variable<String>(installationDate);
    }
    if (!nullToAbsent || installationOdometer != null) {
      map['installation_odometer'] = Variable<int>(installationOdometer);
    }
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || replacementIntervalKm != null) {
      map['replacement_interval_km'] = Variable<int>(replacementIntervalKm);
    }
    if (!nullToAbsent || replacementIntervalMonths != null) {
      map['replacement_interval_months'] = Variable<int>(
        replacementIntervalMonths,
      );
    }
    if (!nullToAbsent || purchasePrice != null) {
      map['purchase_price'] = Variable<double>(purchasePrice);
    }
    if (!nullToAbsent || supplier != null) {
      map['supplier'] = Variable<String>(supplier);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  VehicleComponentsCompanion toCompanion(bool nullToAbsent) {
    return VehicleComponentsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      catalogId: catalogId == null && nullToAbsent
          ? const Value.absent()
          : Value(catalogId),
      name: Value(name),
      category: Value(category),
      iconKey: Value(iconKey),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      partNumber: partNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(partNumber),
      installationDate: installationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(installationDate),
      installationOdometer: installationOdometer == null && nullToAbsent
          ? const Value.absent()
          : Value(installationOdometer),
      condition: Value(condition),
      replacementIntervalKm: replacementIntervalKm == null && nullToAbsent
          ? const Value.absent()
          : Value(replacementIntervalKm),
      replacementIntervalMonths:
          replacementIntervalMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(replacementIntervalMonths),
      purchasePrice: purchasePrice == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePrice),
      supplier: supplier == null && nullToAbsent
          ? const Value.absent()
          : Value(supplier),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isActive: Value(isActive),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncStatus: Value(syncStatus),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory VehicleComponentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleComponentRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      catalogId: serializer.fromJson<String?>(json['catalogId']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      brand: serializer.fromJson<String?>(json['brand']),
      model: serializer.fromJson<String?>(json['model']),
      partNumber: serializer.fromJson<String?>(json['partNumber']),
      installationDate: serializer.fromJson<String?>(json['installationDate']),
      installationOdometer: serializer.fromJson<int?>(
        json['installationOdometer'],
      ),
      condition: serializer.fromJson<String>(json['condition']),
      replacementIntervalKm: serializer.fromJson<int?>(
        json['replacementIntervalKm'],
      ),
      replacementIntervalMonths: serializer.fromJson<int?>(
        json['replacementIntervalMonths'],
      ),
      purchasePrice: serializer.fromJson<double?>(json['purchasePrice']),
      supplier: serializer.fromJson<String?>(json['supplier']),
      notes: serializer.fromJson<String?>(json['notes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'catalogId': serializer.toJson<String?>(catalogId),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'iconKey': serializer.toJson<String>(iconKey),
      'imagePath': serializer.toJson<String?>(imagePath),
      'brand': serializer.toJson<String?>(brand),
      'model': serializer.toJson<String?>(model),
      'partNumber': serializer.toJson<String?>(partNumber),
      'installationDate': serializer.toJson<String?>(installationDate),
      'installationOdometer': serializer.toJson<int?>(installationOdometer),
      'condition': serializer.toJson<String>(condition),
      'replacementIntervalKm': serializer.toJson<int?>(replacementIntervalKm),
      'replacementIntervalMonths': serializer.toJson<int?>(
        replacementIntervalMonths,
      ),
      'purchasePrice': serializer.toJson<double?>(purchasePrice),
      'supplier': serializer.toJson<String?>(supplier),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  VehicleComponentRow copyWith({
    String? id,
    String? vehicleId,
    Value<String?> catalogId = const Value.absent(),
    String? name,
    String? category,
    String? iconKey,
    Value<String?> imagePath = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    Value<String?> model = const Value.absent(),
    Value<String?> partNumber = const Value.absent(),
    Value<String?> installationDate = const Value.absent(),
    Value<int?> installationOdometer = const Value.absent(),
    String? condition,
    Value<int?> replacementIntervalKm = const Value.absent(),
    Value<int?> replacementIntervalMonths = const Value.absent(),
    Value<double?> purchasePrice = const Value.absent(),
    Value<String?> supplier = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isActive,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    String? syncStatus,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => VehicleComponentRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    catalogId: catalogId.present ? catalogId.value : this.catalogId,
    name: name ?? this.name,
    category: category ?? this.category,
    iconKey: iconKey ?? this.iconKey,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    brand: brand.present ? brand.value : this.brand,
    model: model.present ? model.value : this.model,
    partNumber: partNumber.present ? partNumber.value : this.partNumber,
    installationDate: installationDate.present
        ? installationDate.value
        : this.installationDate,
    installationOdometer: installationOdometer.present
        ? installationOdometer.value
        : this.installationOdometer,
    condition: condition ?? this.condition,
    replacementIntervalKm: replacementIntervalKm.present
        ? replacementIntervalKm.value
        : this.replacementIntervalKm,
    replacementIntervalMonths: replacementIntervalMonths.present
        ? replacementIntervalMonths.value
        : this.replacementIntervalMonths,
    purchasePrice: purchasePrice.present
        ? purchasePrice.value
        : this.purchasePrice,
    supplier: supplier.present ? supplier.value : this.supplier,
    notes: notes.present ? notes.value : this.notes,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  VehicleComponentRow copyWithCompanion(VehicleComponentsCompanion data) {
    return VehicleComponentRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      catalogId: data.catalogId.present ? data.catalogId.value : this.catalogId,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      partNumber: data.partNumber.present
          ? data.partNumber.value
          : this.partNumber,
      installationDate: data.installationDate.present
          ? data.installationDate.value
          : this.installationDate,
      installationOdometer: data.installationOdometer.present
          ? data.installationOdometer.value
          : this.installationOdometer,
      condition: data.condition.present ? data.condition.value : this.condition,
      replacementIntervalKm: data.replacementIntervalKm.present
          ? data.replacementIntervalKm.value
          : this.replacementIntervalKm,
      replacementIntervalMonths: data.replacementIntervalMonths.present
          ? data.replacementIntervalMonths.value
          : this.replacementIntervalMonths,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      supplier: data.supplier.present ? data.supplier.value : this.supplier,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleComponentRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('catalogId: $catalogId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('iconKey: $iconKey, ')
          ..write('imagePath: $imagePath, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('partNumber: $partNumber, ')
          ..write('installationDate: $installationDate, ')
          ..write('installationOdometer: $installationOdometer, ')
          ..write('condition: $condition, ')
          ..write('replacementIntervalKm: $replacementIntervalKm, ')
          ..write('replacementIntervalMonths: $replacementIntervalMonths, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('supplier: $supplier, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    vehicleId,
    catalogId,
    name,
    category,
    iconKey,
    imagePath,
    brand,
    model,
    partNumber,
    installationDate,
    installationOdometer,
    condition,
    replacementIntervalKm,
    replacementIntervalMonths,
    purchasePrice,
    supplier,
    notes,
    isActive,
    createdAt,
    updatedAt,
    syncStatus,
    deletedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleComponentRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.catalogId == this.catalogId &&
          other.name == this.name &&
          other.category == this.category &&
          other.iconKey == this.iconKey &&
          other.imagePath == this.imagePath &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.partNumber == this.partNumber &&
          other.installationDate == this.installationDate &&
          other.installationOdometer == this.installationOdometer &&
          other.condition == this.condition &&
          other.replacementIntervalKm == this.replacementIntervalKm &&
          other.replacementIntervalMonths == this.replacementIntervalMonths &&
          other.purchasePrice == this.purchasePrice &&
          other.supplier == this.supplier &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.deletedAt == this.deletedAt);
}

class VehicleComponentsCompanion extends UpdateCompanion<VehicleComponentRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String?> catalogId;
  final Value<String> name;
  final Value<String> category;
  final Value<String> iconKey;
  final Value<String?> imagePath;
  final Value<String?> brand;
  final Value<String?> model;
  final Value<String?> partNumber;
  final Value<String?> installationDate;
  final Value<int?> installationOdometer;
  final Value<String> condition;
  final Value<int?> replacementIntervalKm;
  final Value<int?> replacementIntervalMonths;
  final Value<double?> purchasePrice;
  final Value<String?> supplier;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String> syncStatus;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const VehicleComponentsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.catalogId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.partNumber = const Value.absent(),
    this.installationDate = const Value.absent(),
    this.installationOdometer = const Value.absent(),
    this.condition = const Value.absent(),
    this.replacementIntervalKm = const Value.absent(),
    this.replacementIntervalMonths = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.supplier = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleComponentsCompanion.insert({
    required String id,
    required String vehicleId,
    this.catalogId = const Value.absent(),
    required String name,
    required String category,
    this.iconKey = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.partNumber = const Value.absent(),
    this.installationDate = const Value.absent(),
    this.installationOdometer = const Value.absent(),
    this.condition = const Value.absent(),
    this.replacementIntervalKm = const Value.absent(),
    this.replacementIntervalMonths = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.supplier = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       name = Value(name),
       category = Value(category);
  static Insertable<VehicleComponentRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? catalogId,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? iconKey,
    Expression<String>? imagePath,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<String>? partNumber,
    Expression<String>? installationDate,
    Expression<int>? installationOdometer,
    Expression<String>? condition,
    Expression<int>? replacementIntervalKm,
    Expression<int>? replacementIntervalMonths,
    Expression<double>? purchasePrice,
    Expression<String>? supplier,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (catalogId != null) 'catalog_id': catalogId,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (iconKey != null) 'icon_key': iconKey,
      if (imagePath != null) 'image_path': imagePath,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (partNumber != null) 'part_number': partNumber,
      if (installationDate != null) 'installation_date': installationDate,
      if (installationOdometer != null)
        'installation_odometer': installationOdometer,
      if (condition != null) 'condition': condition,
      if (replacementIntervalKm != null)
        'replacement_interval_km': replacementIntervalKm,
      if (replacementIntervalMonths != null)
        'replacement_interval_months': replacementIntervalMonths,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (supplier != null) 'supplier': supplier,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleComponentsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String?>? catalogId,
    Value<String>? name,
    Value<String>? category,
    Value<String>? iconKey,
    Value<String?>? imagePath,
    Value<String?>? brand,
    Value<String?>? model,
    Value<String?>? partNumber,
    Value<String?>? installationDate,
    Value<int?>? installationOdometer,
    Value<String>? condition,
    Value<int?>? replacementIntervalKm,
    Value<int?>? replacementIntervalMonths,
    Value<double?>? purchasePrice,
    Value<String?>? supplier,
    Value<String?>? notes,
    Value<bool>? isActive,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String>? syncStatus,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return VehicleComponentsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      catalogId: catalogId ?? this.catalogId,
      name: name ?? this.name,
      category: category ?? this.category,
      iconKey: iconKey ?? this.iconKey,
      imagePath: imagePath ?? this.imagePath,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      partNumber: partNumber ?? this.partNumber,
      installationDate: installationDate ?? this.installationDate,
      installationOdometer: installationOdometer ?? this.installationOdometer,
      condition: condition ?? this.condition,
      replacementIntervalKm:
          replacementIntervalKm ?? this.replacementIntervalKm,
      replacementIntervalMonths:
          replacementIntervalMonths ?? this.replacementIntervalMonths,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      supplier: supplier ?? this.supplier,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (catalogId.present) {
      map['catalog_id'] = Variable<String>(catalogId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (partNumber.present) {
      map['part_number'] = Variable<String>(partNumber.value);
    }
    if (installationDate.present) {
      map['installation_date'] = Variable<String>(installationDate.value);
    }
    if (installationOdometer.present) {
      map['installation_odometer'] = Variable<int>(installationOdometer.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (replacementIntervalKm.present) {
      map['replacement_interval_km'] = Variable<int>(
        replacementIntervalKm.value,
      );
    }
    if (replacementIntervalMonths.present) {
      map['replacement_interval_months'] = Variable<int>(
        replacementIntervalMonths.value,
      );
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<double>(purchasePrice.value);
    }
    if (supplier.present) {
      map['supplier'] = Variable<String>(supplier.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleComponentsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('catalogId: $catalogId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('iconKey: $iconKey, ')
          ..write('imagePath: $imagePath, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('partNumber: $partNumber, ')
          ..write('installationDate: $installationDate, ')
          ..write('installationOdometer: $installationOdometer, ')
          ..write('condition: $condition, ')
          ..write('replacementIntervalKm: $replacementIntervalKm, ')
          ..write('replacementIntervalMonths: $replacementIntervalMonths, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('supplier: $supplier, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComponentReplacementHistoryTable extends ComponentReplacementHistory
    with
        TableInfo<
          $ComponentReplacementHistoryTable,
          ComponentReplacementHistoryRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComponentReplacementHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _componentIdMeta = const VerificationMeta(
    'componentId',
  );
  @override
  late final GeneratedColumn<String> componentId = GeneratedColumn<String>(
    'component_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicle_components (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _previousComponentMeta = const VerificationMeta(
    'previousComponent',
  );
  @override
  late final GeneratedColumn<String> previousComponent =
      GeneratedColumn<String>(
        'previous_component',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _replacementDateMeta = const VerificationMeta(
    'replacementDate',
  );
  @override
  late final GeneratedColumn<String> replacementDate = GeneratedColumn<String>(
    'replacement_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerAtReplacementMeta =
      const VerificationMeta('odometerAtReplacement');
  @override
  late final GeneratedColumn<int> odometerAtReplacement = GeneratedColumn<int>(
    'odometer_at_replacement',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partNumberMeta = const VerificationMeta(
    'partNumber',
  );
  @override
  late final GeneratedColumn<String> partNumber = GeneratedColumn<String>(
    'part_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supplierMeta = const VerificationMeta(
    'supplier',
  );
  @override
  late final GeneratedColumn<String> supplier = GeneratedColumn<String>(
    'supplier',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    componentId,
    previousComponent,
    replacementDate,
    odometerAtReplacement,
    cost,
    brand,
    model,
    partNumber,
    supplier,
    notes,
    createdAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'component_replacement_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComponentReplacementHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('component_id')) {
      context.handle(
        _componentIdMeta,
        componentId.isAcceptableOrUnknown(
          data['component_id']!,
          _componentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_componentIdMeta);
    }
    if (data.containsKey('previous_component')) {
      context.handle(
        _previousComponentMeta,
        previousComponent.isAcceptableOrUnknown(
          data['previous_component']!,
          _previousComponentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousComponentMeta);
    }
    if (data.containsKey('replacement_date')) {
      context.handle(
        _replacementDateMeta,
        replacementDate.isAcceptableOrUnknown(
          data['replacement_date']!,
          _replacementDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_replacementDateMeta);
    }
    if (data.containsKey('odometer_at_replacement')) {
      context.handle(
        _odometerAtReplacementMeta,
        odometerAtReplacement.isAcceptableOrUnknown(
          data['odometer_at_replacement']!,
          _odometerAtReplacementMeta,
        ),
      );
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('part_number')) {
      context.handle(
        _partNumberMeta,
        partNumber.isAcceptableOrUnknown(data['part_number']!, _partNumberMeta),
      );
    }
    if (data.containsKey('supplier')) {
      context.handle(
        _supplierMeta,
        supplier.isAcceptableOrUnknown(data['supplier']!, _supplierMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComponentReplacementHistoryRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComponentReplacementHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      componentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}component_id'],
      )!,
      previousComponent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_component'],
      )!,
      replacementDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}replacement_date'],
      )!,
      odometerAtReplacement: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_at_replacement'],
      ),
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      partNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_number'],
      ),
      supplier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
    );
  }

  @override
  $ComponentReplacementHistoryTable createAlias(String alias) {
    return $ComponentReplacementHistoryTable(attachedDatabase, alias);
  }
}

class ComponentReplacementHistoryRow extends DataClass
    implements Insertable<ComponentReplacementHistoryRow> {
  final String id;
  final String componentId;
  final String previousComponent;
  final String replacementDate;
  final int? odometerAtReplacement;
  final double? cost;
  final String? brand;
  final String? model;
  final String? partNumber;
  final String? supplier;
  final String? notes;
  final DateTime? createdAt;
  final String syncStatus;
  const ComponentReplacementHistoryRow({
    required this.id,
    required this.componentId,
    required this.previousComponent,
    required this.replacementDate,
    this.odometerAtReplacement,
    this.cost,
    this.brand,
    this.model,
    this.partNumber,
    this.supplier,
    this.notes,
    this.createdAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['component_id'] = Variable<String>(componentId);
    map['previous_component'] = Variable<String>(previousComponent);
    map['replacement_date'] = Variable<String>(replacementDate);
    if (!nullToAbsent || odometerAtReplacement != null) {
      map['odometer_at_replacement'] = Variable<int>(odometerAtReplacement);
    }
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || partNumber != null) {
      map['part_number'] = Variable<String>(partNumber);
    }
    if (!nullToAbsent || supplier != null) {
      map['supplier'] = Variable<String>(supplier);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  ComponentReplacementHistoryCompanion toCompanion(bool nullToAbsent) {
    return ComponentReplacementHistoryCompanion(
      id: Value(id),
      componentId: Value(componentId),
      previousComponent: Value(previousComponent),
      replacementDate: Value(replacementDate),
      odometerAtReplacement: odometerAtReplacement == null && nullToAbsent
          ? const Value.absent()
          : Value(odometerAtReplacement),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      partNumber: partNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(partNumber),
      supplier: supplier == null && nullToAbsent
          ? const Value.absent()
          : Value(supplier),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory ComponentReplacementHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComponentReplacementHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      componentId: serializer.fromJson<String>(json['componentId']),
      previousComponent: serializer.fromJson<String>(json['previousComponent']),
      replacementDate: serializer.fromJson<String>(json['replacementDate']),
      odometerAtReplacement: serializer.fromJson<int?>(
        json['odometerAtReplacement'],
      ),
      cost: serializer.fromJson<double?>(json['cost']),
      brand: serializer.fromJson<String?>(json['brand']),
      model: serializer.fromJson<String?>(json['model']),
      partNumber: serializer.fromJson<String?>(json['partNumber']),
      supplier: serializer.fromJson<String?>(json['supplier']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'componentId': serializer.toJson<String>(componentId),
      'previousComponent': serializer.toJson<String>(previousComponent),
      'replacementDate': serializer.toJson<String>(replacementDate),
      'odometerAtReplacement': serializer.toJson<int?>(odometerAtReplacement),
      'cost': serializer.toJson<double?>(cost),
      'brand': serializer.toJson<String?>(brand),
      'model': serializer.toJson<String?>(model),
      'partNumber': serializer.toJson<String?>(partNumber),
      'supplier': serializer.toJson<String?>(supplier),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  ComponentReplacementHistoryRow copyWith({
    String? id,
    String? componentId,
    String? previousComponent,
    String? replacementDate,
    Value<int?> odometerAtReplacement = const Value.absent(),
    Value<double?> cost = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    Value<String?> model = const Value.absent(),
    Value<String?> partNumber = const Value.absent(),
    Value<String?> supplier = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    String? syncStatus,
  }) => ComponentReplacementHistoryRow(
    id: id ?? this.id,
    componentId: componentId ?? this.componentId,
    previousComponent: previousComponent ?? this.previousComponent,
    replacementDate: replacementDate ?? this.replacementDate,
    odometerAtReplacement: odometerAtReplacement.present
        ? odometerAtReplacement.value
        : this.odometerAtReplacement,
    cost: cost.present ? cost.value : this.cost,
    brand: brand.present ? brand.value : this.brand,
    model: model.present ? model.value : this.model,
    partNumber: partNumber.present ? partNumber.value : this.partNumber,
    supplier: supplier.present ? supplier.value : this.supplier,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  ComponentReplacementHistoryRow copyWithCompanion(
    ComponentReplacementHistoryCompanion data,
  ) {
    return ComponentReplacementHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      componentId: data.componentId.present
          ? data.componentId.value
          : this.componentId,
      previousComponent: data.previousComponent.present
          ? data.previousComponent.value
          : this.previousComponent,
      replacementDate: data.replacementDate.present
          ? data.replacementDate.value
          : this.replacementDate,
      odometerAtReplacement: data.odometerAtReplacement.present
          ? data.odometerAtReplacement.value
          : this.odometerAtReplacement,
      cost: data.cost.present ? data.cost.value : this.cost,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      partNumber: data.partNumber.present
          ? data.partNumber.value
          : this.partNumber,
      supplier: data.supplier.present ? data.supplier.value : this.supplier,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComponentReplacementHistoryRow(')
          ..write('id: $id, ')
          ..write('componentId: $componentId, ')
          ..write('previousComponent: $previousComponent, ')
          ..write('replacementDate: $replacementDate, ')
          ..write('odometerAtReplacement: $odometerAtReplacement, ')
          ..write('cost: $cost, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('partNumber: $partNumber, ')
          ..write('supplier: $supplier, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    componentId,
    previousComponent,
    replacementDate,
    odometerAtReplacement,
    cost,
    brand,
    model,
    partNumber,
    supplier,
    notes,
    createdAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComponentReplacementHistoryRow &&
          other.id == this.id &&
          other.componentId == this.componentId &&
          other.previousComponent == this.previousComponent &&
          other.replacementDate == this.replacementDate &&
          other.odometerAtReplacement == this.odometerAtReplacement &&
          other.cost == this.cost &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.partNumber == this.partNumber &&
          other.supplier == this.supplier &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.syncStatus == this.syncStatus);
}

class ComponentReplacementHistoryCompanion
    extends UpdateCompanion<ComponentReplacementHistoryRow> {
  final Value<String> id;
  final Value<String> componentId;
  final Value<String> previousComponent;
  final Value<String> replacementDate;
  final Value<int?> odometerAtReplacement;
  final Value<double?> cost;
  final Value<String?> brand;
  final Value<String?> model;
  final Value<String?> partNumber;
  final Value<String?> supplier;
  final Value<String?> notes;
  final Value<DateTime?> createdAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const ComponentReplacementHistoryCompanion({
    this.id = const Value.absent(),
    this.componentId = const Value.absent(),
    this.previousComponent = const Value.absent(),
    this.replacementDate = const Value.absent(),
    this.odometerAtReplacement = const Value.absent(),
    this.cost = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.partNumber = const Value.absent(),
    this.supplier = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ComponentReplacementHistoryCompanion.insert({
    required String id,
    required String componentId,
    required String previousComponent,
    required String replacementDate,
    this.odometerAtReplacement = const Value.absent(),
    this.cost = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.partNumber = const Value.absent(),
    this.supplier = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       componentId = Value(componentId),
       previousComponent = Value(previousComponent),
       replacementDate = Value(replacementDate);
  static Insertable<ComponentReplacementHistoryRow> custom({
    Expression<String>? id,
    Expression<String>? componentId,
    Expression<String>? previousComponent,
    Expression<String>? replacementDate,
    Expression<int>? odometerAtReplacement,
    Expression<double>? cost,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<String>? partNumber,
    Expression<String>? supplier,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (componentId != null) 'component_id': componentId,
      if (previousComponent != null) 'previous_component': previousComponent,
      if (replacementDate != null) 'replacement_date': replacementDate,
      if (odometerAtReplacement != null)
        'odometer_at_replacement': odometerAtReplacement,
      if (cost != null) 'cost': cost,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (partNumber != null) 'part_number': partNumber,
      if (supplier != null) 'supplier': supplier,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ComponentReplacementHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? componentId,
    Value<String>? previousComponent,
    Value<String>? replacementDate,
    Value<int?>? odometerAtReplacement,
    Value<double?>? cost,
    Value<String?>? brand,
    Value<String?>? model,
    Value<String?>? partNumber,
    Value<String?>? supplier,
    Value<String?>? notes,
    Value<DateTime?>? createdAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return ComponentReplacementHistoryCompanion(
      id: id ?? this.id,
      componentId: componentId ?? this.componentId,
      previousComponent: previousComponent ?? this.previousComponent,
      replacementDate: replacementDate ?? this.replacementDate,
      odometerAtReplacement:
          odometerAtReplacement ?? this.odometerAtReplacement,
      cost: cost ?? this.cost,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      partNumber: partNumber ?? this.partNumber,
      supplier: supplier ?? this.supplier,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (componentId.present) {
      map['component_id'] = Variable<String>(componentId.value);
    }
    if (previousComponent.present) {
      map['previous_component'] = Variable<String>(previousComponent.value);
    }
    if (replacementDate.present) {
      map['replacement_date'] = Variable<String>(replacementDate.value);
    }
    if (odometerAtReplacement.present) {
      map['odometer_at_replacement'] = Variable<int>(
        odometerAtReplacement.value,
      );
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (partNumber.present) {
      map['part_number'] = Variable<String>(partNumber.value);
    }
    if (supplier.present) {
      map['supplier'] = Variable<String>(supplier.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComponentReplacementHistoryCompanion(')
          ..write('id: $id, ')
          ..write('componentId: $componentId, ')
          ..write('previousComponent: $previousComponent, ')
          ..write('replacementDate: $replacementDate, ')
          ..write('odometerAtReplacement: $odometerAtReplacement, ')
          ..write('cost: $cost, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('partNumber: $partNumber, ')
          ..write('supplier: $supplier, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityId,
    operation,
    payload,
    attempts,
    lastError,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      ),
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueRow extends DataClass implements Insertable<SyncQueueRow> {
  final int id;
  final String entityType;
  final String entityId;
  final String operation;
  final String? payload;
  final int attempts;
  final String? lastError;
  final String status;
  final DateTime createdAt;
  const SyncQueueRow({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.operation,
    this.payload,
    required this.attempts,
    this.lastError,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    if (!nullToAbsent || payload != null) {
      map['payload'] = Variable<String>(payload);
    }
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payload: payload == null && nullToAbsent
          ? const Value.absent()
          : Value(payload),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueRow(
      id: serializer.fromJson<int>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String?>(json['payload']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String?>(payload),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQueueRow copyWith({
    int? id,
    String? entityType,
    String? entityId,
    String? operation,
    Value<String?> payload = const Value.absent(),
    int? attempts,
    Value<String?> lastError = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => SyncQueueRow(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payload: payload.present ? payload.value : this.payload,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncQueueRow copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueRow(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueRow(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityId,
    operation,
    payload,
    attempts,
    lastError,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueRow &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueRow> {
  final Value<int> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String?> payload;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String entityType,
    required String entityId,
    required String operation,
    this.payload = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : entityType = Value(entityType),
       entityId = Value(entityId),
       operation = Value(operation);
  static Insertable<SyncQueueRow> custom({
    Expression<int>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String?>? payload,
    Value<int>? attempts,
    Value<String?>? lastError,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $VehicleSpecsTable vehicleSpecs = $VehicleSpecsTable(this);
  late final $TrustedWorkshopsTable trustedWorkshops = $TrustedWorkshopsTable(
    this,
  );
  late final $VehicleComplaintsTable vehicleComplaints =
      $VehicleComplaintsTable(this);
  late final $MaintenanceRulesTable maintenanceRules = $MaintenanceRulesTable(
    this,
  );
  late final $MaintenanceLogsTable maintenanceLogs = $MaintenanceLogsTable(
    this,
  );
  late final $MaintenanceLogItemsTable maintenanceLogItems =
      $MaintenanceLogItemsTable(this);
  late final $FuelLogsTable fuelLogs = $FuelLogsTable(this);
  late final $RideSessionsTable rideSessions = $RideSessionsTable(this);
  late final $RidePointsTable ridePoints = $RidePointsTable(this);
  late final $RideSharesTable rideShares = $RideSharesTable(this);
  late final $TripMediaItemsTable tripMediaItems = $TripMediaItemsTable(this);
  late final $DocumentTypesTable documentTypes = $DocumentTypesTable(this);
  late final $VehicleDocumentRecordsTable vehicleDocumentRecords =
      $VehicleDocumentRecordsTable(this);
  late final $DocumentRenewalHistoryTable documentRenewalHistory =
      $DocumentRenewalHistoryTable(this);
  late final $DocumentRemindersTable documentReminders =
      $DocumentRemindersTable(this);
  late final $ComponentCatalogTable componentCatalog = $ComponentCatalogTable(
    this,
  );
  late final $ComponentCompatibilitiesTable componentCompatibilities =
      $ComponentCompatibilitiesTable(this);
  late final $VehicleComponentsTable vehicleComponents =
      $VehicleComponentsTable(this);
  late final $ComponentReplacementHistoryTable componentReplacementHistory =
      $ComponentReplacementHistoryTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final Index idxDocumentTypesBuiltin = Index(
    'idx_document_types_builtin',
    'CREATE INDEX idx_document_types_builtin ON document_types (is_built_in)',
  );
  late final Index idxVehicleDocumentsVehicle = Index(
    'idx_vehicle_documents_vehicle',
    'CREATE INDEX idx_vehicle_documents_vehicle ON vehicle_document_records (vehicle_id)',
  );
  late final Index idxVehicleDocumentsExpiry = Index(
    'idx_vehicle_documents_expiry',
    'CREATE INDEX idx_vehicle_documents_expiry ON vehicle_document_records (expiration_date)',
  );
  late final Index idxDocumentRenewalHistoryDocument = Index(
    'idx_document_renewal_history_document',
    'CREATE INDEX idx_document_renewal_history_document ON document_renewal_history (document_id)',
  );
  late final Index idxDocumentRemindersDocument = Index(
    'idx_document_reminders_document',
    'CREATE INDEX idx_document_reminders_document ON document_reminders (document_id)',
  );
  late final Index idxComponentCatalogCategory = Index(
    'idx_component_catalog_category',
    'CREATE INDEX idx_component_catalog_category ON component_catalog (category)',
  );
  late final Index idxVehicleComponentsVehicle = Index(
    'idx_vehicle_components_vehicle',
    'CREATE INDEX idx_vehicle_components_vehicle ON vehicle_components (vehicle_id)',
  );
  late final Index idxComponentReplacementHistoryComponent = Index(
    'idx_component_replacement_history_component',
    'CREATE INDEX idx_component_replacement_history_component ON component_replacement_history (component_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    vehicles,
    vehicleSpecs,
    trustedWorkshops,
    vehicleComplaints,
    maintenanceRules,
    maintenanceLogs,
    maintenanceLogItems,
    fuelLogs,
    rideSessions,
    ridePoints,
    rideShares,
    tripMediaItems,
    documentTypes,
    vehicleDocumentRecords,
    documentRenewalHistory,
    documentReminders,
    componentCatalog,
    componentCompatibilities,
    vehicleComponents,
    componentReplacementHistory,
    syncQueue,
    idxDocumentTypesBuiltin,
    idxVehicleDocumentsVehicle,
    idxVehicleDocumentsExpiry,
    idxDocumentRenewalHistoryDocument,
    idxDocumentRemindersDocument,
    idxComponentCatalogCategory,
    idxVehicleComponentsVehicle,
    idxComponentReplacementHistoryComponent,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vehicle_specs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trusted_workshops', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vehicle_complaints', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('maintenance_rules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('maintenance_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'maintenance_logs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('maintenance_log_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'maintenance_rules',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('maintenance_log_items', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fuel_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ride_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ride_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ride_points', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ride_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trip_media_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('vehicle_document_records', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'document_types',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('vehicle_document_records', kind: UpdateKind.update),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicle_document_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('document_renewal_history', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicle_document_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('document_reminders', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('component_catalog', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'component_catalog',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('component_compatibilities', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vehicle_components', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'component_catalog',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vehicle_components', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicle_components',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('component_replacement_history', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$VehiclesTableCreateCompanionBuilder =
    VehiclesCompanion Function({
      required String id,
      required String name,
      required String licensePlate,
      Value<String> vehicleType,
      Value<String?> transmissionType,
      Value<int?> manufactureYear,
      Value<int> currentOdometer,
      Value<double?> estimatedOdometer,
      Value<String?> taxDueDate,
      Value<String?> plateDueDate,
      Value<String?> insuranceDueDate,
      Value<String?> emissionDueDate,
      Value<String?> simDueDate,
      Value<String?> lastServiceDate,
      Value<double> lastTotalCost,
      Value<int> logCount,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$VehiclesTableUpdateCompanionBuilder =
    VehiclesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> licensePlate,
      Value<String> vehicleType,
      Value<String?> transmissionType,
      Value<int?> manufactureYear,
      Value<int> currentOdometer,
      Value<double?> estimatedOdometer,
      Value<String?> taxDueDate,
      Value<String?> plateDueDate,
      Value<String?> insuranceDueDate,
      Value<String?> emissionDueDate,
      Value<String?> simDueDate,
      Value<String?> lastServiceDate,
      Value<double> lastTotalCost,
      Value<int> logCount,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$VehiclesTableReferences
    extends BaseReferences<_$AppDatabase, $VehiclesTable, VehicleRow> {
  $$VehiclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VehicleSpecsTable, List<VehicleSpecRow>>
  _vehicleSpecsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vehicleSpecs,
    aliasName: 'vehicles__id__vehicle_specs__vehicle_id',
  );

  $$VehicleSpecsTableProcessedTableManager get vehicleSpecsRefs {
    final manager = $$VehicleSpecsTableTableManager(
      $_db,
      $_db.vehicleSpecs,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_vehicleSpecsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TrustedWorkshopsTable, List<TrustedWorkshopRow>>
  _trustedWorkshopsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trustedWorkshops,
    aliasName: 'vehicles__id__trusted_workshops__vehicle_id',
  );

  $$TrustedWorkshopsTableProcessedTableManager get trustedWorkshopsRefs {
    final manager = $$TrustedWorkshopsTableTableManager(
      $_db,
      $_db.trustedWorkshops,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _trustedWorkshopsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VehicleComplaintsTable, List<VehicleComplaintRow>>
  _vehicleComplaintsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleComplaints,
        aliasName: 'vehicles__id__vehicle_complaints__vehicle_id',
      );

  $$VehicleComplaintsTableProcessedTableManager get vehicleComplaintsRefs {
    final manager = $$VehicleComplaintsTableTableManager(
      $_db,
      $_db.vehicleComplaints,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleComplaintsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MaintenanceRulesTable, List<MaintenanceRuleRow>>
  _maintenanceRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.maintenanceRules,
    aliasName: 'vehicles__id__maintenance_rules__vehicle_id',
  );

  $$MaintenanceRulesTableProcessedTableManager get maintenanceRulesRefs {
    final manager = $$MaintenanceRulesTableTableManager(
      $_db,
      $_db.maintenanceRules,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _maintenanceRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MaintenanceLogsTable, List<MaintenanceLogRow>>
  _maintenanceLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.maintenanceLogs,
    aliasName: 'vehicles__id__maintenance_logs__vehicle_id',
  );

  $$MaintenanceLogsTableProcessedTableManager get maintenanceLogsRefs {
    final manager = $$MaintenanceLogsTableTableManager(
      $_db,
      $_db.maintenanceLogs,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _maintenanceLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FuelLogsTable, List<FuelLogRow>>
  _fuelLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fuelLogs,
    aliasName: 'vehicles__id__fuel_logs__vehicle_id',
  );

  $$FuelLogsTableProcessedTableManager get fuelLogsRefs {
    final manager = $$FuelLogsTableTableManager(
      $_db,
      $_db.fuelLogs,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_fuelLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RideSessionsTable, List<RideSessionRow>>
  _rideSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.rideSessions,
    aliasName: 'vehicles__id__ride_sessions__vehicle_id',
  );

  $$RideSessionsTableProcessedTableManager get rideSessionsRefs {
    final manager = $$RideSessionsTableTableManager(
      $_db,
      $_db.rideSessions,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_rideSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $VehicleDocumentRecordsTable,
    List<VehicleDocumentRow>
  >
  _vehicleDocumentRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleDocumentRecords,
        aliasName: 'vehicles__id__vehicle_document_records__vehicle_id',
      );

  $$VehicleDocumentRecordsTableProcessedTableManager
  get vehicleDocumentRecordsRefs {
    final manager = $$VehicleDocumentRecordsTableTableManager(
      $_db,
      $_db.vehicleDocumentRecords,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleDocumentRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ComponentCatalogTable, List<ComponentCatalogRow>>
  _componentCatalogRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.componentCatalog,
    aliasName: 'vehicles__id__component_catalog__owner_vehicle_id',
  );

  $$ComponentCatalogTableProcessedTableManager get componentCatalogRefs {
    final manager = $$ComponentCatalogTableTableManager(
      $_db,
      $_db.componentCatalog,
    ).filter((f) => f.ownerVehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _componentCatalogRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VehicleComponentsTable, List<VehicleComponentRow>>
  _vehicleComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleComponents,
        aliasName: 'vehicles__id__vehicle_components__vehicle_id',
      );

  $$VehicleComponentsTableProcessedTableManager get vehicleComponentsRefs {
    final manager = $$VehicleComponentsTableTableManager(
      $_db,
      $_db.vehicleComponents,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licensePlate => $composableBuilder(
    column: $table.licensePlate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleType => $composableBuilder(
    column: $table.vehicleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transmissionType => $composableBuilder(
    column: $table.transmissionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get manufactureYear => $composableBuilder(
    column: $table.manufactureYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentOdometer => $composableBuilder(
    column: $table.currentOdometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedOdometer => $composableBuilder(
    column: $table.estimatedOdometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxDueDate => $composableBuilder(
    column: $table.taxDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plateDueDate => $composableBuilder(
    column: $table.plateDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get insuranceDueDate => $composableBuilder(
    column: $table.insuranceDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emissionDueDate => $composableBuilder(
    column: $table.emissionDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get simDueDate => $composableBuilder(
    column: $table.simDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastServiceDate => $composableBuilder(
    column: $table.lastServiceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lastTotalCost => $composableBuilder(
    column: $table.lastTotalCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get logCount => $composableBuilder(
    column: $table.logCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> vehicleSpecsRefs(
    Expression<bool> Function($$VehicleSpecsTableFilterComposer f) f,
  ) {
    final $$VehicleSpecsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleSpecs,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleSpecsTableFilterComposer(
            $db: $db,
            $table: $db.vehicleSpecs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> trustedWorkshopsRefs(
    Expression<bool> Function($$TrustedWorkshopsTableFilterComposer f) f,
  ) {
    final $$TrustedWorkshopsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trustedWorkshops,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrustedWorkshopsTableFilterComposer(
            $db: $db,
            $table: $db.trustedWorkshops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vehicleComplaintsRefs(
    Expression<bool> Function($$VehicleComplaintsTableFilterComposer f) f,
  ) {
    final $$VehicleComplaintsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleComplaints,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleComplaintsTableFilterComposer(
            $db: $db,
            $table: $db.vehicleComplaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> maintenanceRulesRefs(
    Expression<bool> Function($$MaintenanceRulesTableFilterComposer f) f,
  ) {
    final $$MaintenanceRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceRules,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceRulesTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> maintenanceLogsRefs(
    Expression<bool> Function($$MaintenanceLogsTableFilterComposer f) f,
  ) {
    final $$MaintenanceLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceLogs,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceLogsTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fuelLogsRefs(
    Expression<bool> Function($$FuelLogsTableFilterComposer f) f,
  ) {
    final $$FuelLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelLogs,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FuelLogsTableFilterComposer(
            $db: $db,
            $table: $db.fuelLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> rideSessionsRefs(
    Expression<bool> Function($$RideSessionsTableFilterComposer f) f,
  ) {
    final $$RideSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableFilterComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vehicleDocumentRecordsRefs(
    Expression<bool> Function($$VehicleDocumentRecordsTableFilterComposer f) f,
  ) {
    final $$VehicleDocumentRecordsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableFilterComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> componentCatalogRefs(
    Expression<bool> Function($$ComponentCatalogTableFilterComposer f) f,
  ) {
    final $$ComponentCatalogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.ownerVehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableFilterComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vehicleComponentsRefs(
    Expression<bool> Function($$VehicleComponentsTableFilterComposer f) f,
  ) {
    final $$VehicleComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleComponents,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleComponentsTableFilterComposer(
            $db: $db,
            $table: $db.vehicleComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licensePlate => $composableBuilder(
    column: $table.licensePlate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleType => $composableBuilder(
    column: $table.vehicleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transmissionType => $composableBuilder(
    column: $table.transmissionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get manufactureYear => $composableBuilder(
    column: $table.manufactureYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentOdometer => $composableBuilder(
    column: $table.currentOdometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedOdometer => $composableBuilder(
    column: $table.estimatedOdometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxDueDate => $composableBuilder(
    column: $table.taxDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plateDueDate => $composableBuilder(
    column: $table.plateDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insuranceDueDate => $composableBuilder(
    column: $table.insuranceDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emissionDueDate => $composableBuilder(
    column: $table.emissionDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get simDueDate => $composableBuilder(
    column: $table.simDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastServiceDate => $composableBuilder(
    column: $table.lastServiceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lastTotalCost => $composableBuilder(
    column: $table.lastTotalCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get logCount => $composableBuilder(
    column: $table.logCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get licensePlate => $composableBuilder(
    column: $table.licensePlate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vehicleType => $composableBuilder(
    column: $table.vehicleType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transmissionType => $composableBuilder(
    column: $table.transmissionType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get manufactureYear => $composableBuilder(
    column: $table.manufactureYear,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentOdometer => $composableBuilder(
    column: $table.currentOdometer,
    builder: (column) => column,
  );

  GeneratedColumn<double> get estimatedOdometer => $composableBuilder(
    column: $table.estimatedOdometer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taxDueDate => $composableBuilder(
    column: $table.taxDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get plateDueDate => $composableBuilder(
    column: $table.plateDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get insuranceDueDate => $composableBuilder(
    column: $table.insuranceDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emissionDueDate => $composableBuilder(
    column: $table.emissionDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get simDueDate => $composableBuilder(
    column: $table.simDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastServiceDate => $composableBuilder(
    column: $table.lastServiceDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lastTotalCost => $composableBuilder(
    column: $table.lastTotalCost,
    builder: (column) => column,
  );

  GeneratedColumn<int> get logCount =>
      $composableBuilder(column: $table.logCount, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> vehicleSpecsRefs<T extends Object>(
    Expression<T> Function($$VehicleSpecsTableAnnotationComposer a) f,
  ) {
    final $$VehicleSpecsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleSpecs,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleSpecsTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicleSpecs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> trustedWorkshopsRefs<T extends Object>(
    Expression<T> Function($$TrustedWorkshopsTableAnnotationComposer a) f,
  ) {
    final $$TrustedWorkshopsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trustedWorkshops,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrustedWorkshopsTableAnnotationComposer(
            $db: $db,
            $table: $db.trustedWorkshops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vehicleComplaintsRefs<T extends Object>(
    Expression<T> Function($$VehicleComplaintsTableAnnotationComposer a) f,
  ) {
    final $$VehicleComplaintsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleComplaints,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleComplaintsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleComplaints,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> maintenanceRulesRefs<T extends Object>(
    Expression<T> Function($$MaintenanceRulesTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceRules,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> maintenanceLogsRefs<T extends Object>(
    Expression<T> Function($$MaintenanceLogsTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceLogs,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fuelLogsRefs<T extends Object>(
    Expression<T> Function($$FuelLogsTableAnnotationComposer a) f,
  ) {
    final $$FuelLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelLogs,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FuelLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.fuelLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> rideSessionsRefs<T extends Object>(
    Expression<T> Function($$RideSessionsTableAnnotationComposer a) f,
  ) {
    final $$RideSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vehicleDocumentRecordsRefs<T extends Object>(
    Expression<T> Function($$VehicleDocumentRecordsTableAnnotationComposer a) f,
  ) {
    final $$VehicleDocumentRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> componentCatalogRefs<T extends Object>(
    Expression<T> Function($$ComponentCatalogTableAnnotationComposer a) f,
  ) {
    final $$ComponentCatalogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.ownerVehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableAnnotationComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vehicleComponentsRefs<T extends Object>(
    Expression<T> Function($$VehicleComponentsTableAnnotationComposer a) f,
  ) {
    final $$VehicleComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleComponents,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          VehicleRow,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (VehicleRow, $$VehiclesTableReferences),
          VehicleRow,
          PrefetchHooks Function({
            bool vehicleSpecsRefs,
            bool trustedWorkshopsRefs,
            bool vehicleComplaintsRefs,
            bool maintenanceRulesRefs,
            bool maintenanceLogsRefs,
            bool fuelLogsRefs,
            bool rideSessionsRefs,
            bool vehicleDocumentRecordsRefs,
            bool componentCatalogRefs,
            bool vehicleComponentsRefs,
          })
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> licensePlate = const Value.absent(),
                Value<String> vehicleType = const Value.absent(),
                Value<String?> transmissionType = const Value.absent(),
                Value<int?> manufactureYear = const Value.absent(),
                Value<int> currentOdometer = const Value.absent(),
                Value<double?> estimatedOdometer = const Value.absent(),
                Value<String?> taxDueDate = const Value.absent(),
                Value<String?> plateDueDate = const Value.absent(),
                Value<String?> insuranceDueDate = const Value.absent(),
                Value<String?> emissionDueDate = const Value.absent(),
                Value<String?> simDueDate = const Value.absent(),
                Value<String?> lastServiceDate = const Value.absent(),
                Value<double> lastTotalCost = const Value.absent(),
                Value<int> logCount = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                name: name,
                licensePlate: licensePlate,
                vehicleType: vehicleType,
                transmissionType: transmissionType,
                manufactureYear: manufactureYear,
                currentOdometer: currentOdometer,
                estimatedOdometer: estimatedOdometer,
                taxDueDate: taxDueDate,
                plateDueDate: plateDueDate,
                insuranceDueDate: insuranceDueDate,
                emissionDueDate: emissionDueDate,
                simDueDate: simDueDate,
                lastServiceDate: lastServiceDate,
                lastTotalCost: lastTotalCost,
                logCount: logCount,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String licensePlate,
                Value<String> vehicleType = const Value.absent(),
                Value<String?> transmissionType = const Value.absent(),
                Value<int?> manufactureYear = const Value.absent(),
                Value<int> currentOdometer = const Value.absent(),
                Value<double?> estimatedOdometer = const Value.absent(),
                Value<String?> taxDueDate = const Value.absent(),
                Value<String?> plateDueDate = const Value.absent(),
                Value<String?> insuranceDueDate = const Value.absent(),
                Value<String?> emissionDueDate = const Value.absent(),
                Value<String?> simDueDate = const Value.absent(),
                Value<String?> lastServiceDate = const Value.absent(),
                Value<double> lastTotalCost = const Value.absent(),
                Value<int> logCount = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                name: name,
                licensePlate: licensePlate,
                vehicleType: vehicleType,
                transmissionType: transmissionType,
                manufactureYear: manufactureYear,
                currentOdometer: currentOdometer,
                estimatedOdometer: estimatedOdometer,
                taxDueDate: taxDueDate,
                plateDueDate: plateDueDate,
                insuranceDueDate: insuranceDueDate,
                emissionDueDate: emissionDueDate,
                simDueDate: simDueDate,
                lastServiceDate: lastServiceDate,
                lastTotalCost: lastTotalCost,
                logCount: logCount,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehiclesTable, VehicleRow>(table),
                  $$VehiclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleSpecsRefs = false,
                trustedWorkshopsRefs = false,
                vehicleComplaintsRefs = false,
                maintenanceRulesRefs = false,
                maintenanceLogsRefs = false,
                fuelLogsRefs = false,
                rideSessionsRefs = false,
                vehicleDocumentRecordsRefs = false,
                componentCatalogRefs = false,
                vehicleComponentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (vehicleSpecsRefs) db.vehicleSpecs,
                    if (trustedWorkshopsRefs) db.trustedWorkshops,
                    if (vehicleComplaintsRefs) db.vehicleComplaints,
                    if (maintenanceRulesRefs) db.maintenanceRules,
                    if (maintenanceLogsRefs) db.maintenanceLogs,
                    if (fuelLogsRefs) db.fuelLogs,
                    if (rideSessionsRefs) db.rideSessions,
                    if (vehicleDocumentRecordsRefs) db.vehicleDocumentRecords,
                    if (componentCatalogRefs) db.componentCatalog,
                    if (vehicleComponentsRefs) db.vehicleComponents,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (vehicleSpecsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          VehicleSpecRow,
                          $VehicleSpecsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._vehicleSpecsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleSpecsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (trustedWorkshopsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          TrustedWorkshopRow,
                          $TrustedWorkshopsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._trustedWorkshopsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).trustedWorkshopsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (vehicleComplaintsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          VehicleComplaintRow,
                          $VehicleComplaintsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._vehicleComplaintsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleComplaintsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (maintenanceRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          MaintenanceRuleRow,
                          $MaintenanceRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._maintenanceRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).maintenanceRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (maintenanceLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          MaintenanceLogRow,
                          $MaintenanceLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._maintenanceLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).maintenanceLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (fuelLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          FuelLogRow,
                          $FuelLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._fuelLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).fuelLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (rideSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          RideSessionRow,
                          $RideSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._rideSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).rideSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (vehicleDocumentRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          VehicleDocumentRow,
                          $VehicleDocumentRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._vehicleDocumentRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleDocumentRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (componentCatalogRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          ComponentCatalogRow,
                          $ComponentCatalogTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._componentCatalogRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).componentCatalogRefs,
                          currentColumn: 'id',
                          referencedColumn: 'owner_vehicle_id',
                          typedResults: items,
                        ),
                      if (vehicleComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          $VehiclesTable,
                          VehicleComponentRow,
                          $VehicleComponentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._vehicleComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      VehicleRow,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (VehicleRow, $$VehiclesTableReferences),
      VehicleRow,
      PrefetchHooks Function({
        bool vehicleSpecsRefs,
        bool trustedWorkshopsRefs,
        bool vehicleComplaintsRefs,
        bool maintenanceRulesRefs,
        bool maintenanceLogsRefs,
        bool fuelLogsRefs,
        bool rideSessionsRefs,
        bool vehicleDocumentRecordsRefs,
        bool componentCatalogRefs,
        bool vehicleComponentsRefs,
      })
    >;
typedef $$VehicleSpecsTableCreateCompanionBuilder =
    VehicleSpecsCompanion Function({
      required String vehicleId,
      Value<String?> engineOilSpec,
      Value<String?> transmissionOilSpec,
      Value<String?> sparkPlugCode,
      Value<String?> frontTireSize,
      Value<String?> rearTireSize,
      Value<String?> batteryType,
      Value<String?> coolantCapacity,
      Value<String?> notes,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$VehicleSpecsTableUpdateCompanionBuilder =
    VehicleSpecsCompanion Function({
      Value<String> vehicleId,
      Value<String?> engineOilSpec,
      Value<String?> transmissionOilSpec,
      Value<String?> sparkPlugCode,
      Value<String?> frontTireSize,
      Value<String?> rearTireSize,
      Value<String?> batteryType,
      Value<String?> coolantCapacity,
      Value<String?> notes,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$VehicleSpecsTableReferences
    extends BaseReferences<_$AppDatabase, $VehicleSpecsTable, VehicleSpecRow> {
  $$VehicleSpecsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('vehicle_specs__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VehicleSpecsTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleSpecsTable> {
  $$VehicleSpecsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get engineOilSpec => $composableBuilder(
    column: $table.engineOilSpec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transmissionOilSpec => $composableBuilder(
    column: $table.transmissionOilSpec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sparkPlugCode => $composableBuilder(
    column: $table.sparkPlugCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frontTireSize => $composableBuilder(
    column: $table.frontTireSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rearTireSize => $composableBuilder(
    column: $table.rearTireSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batteryType => $composableBuilder(
    column: $table.batteryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coolantCapacity => $composableBuilder(
    column: $table.coolantCapacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleSpecsTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleSpecsTable> {
  $$VehicleSpecsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get engineOilSpec => $composableBuilder(
    column: $table.engineOilSpec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transmissionOilSpec => $composableBuilder(
    column: $table.transmissionOilSpec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sparkPlugCode => $composableBuilder(
    column: $table.sparkPlugCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frontTireSize => $composableBuilder(
    column: $table.frontTireSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rearTireSize => $composableBuilder(
    column: $table.rearTireSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batteryType => $composableBuilder(
    column: $table.batteryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coolantCapacity => $composableBuilder(
    column: $table.coolantCapacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleSpecsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleSpecsTable> {
  $$VehicleSpecsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get engineOilSpec => $composableBuilder(
    column: $table.engineOilSpec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transmissionOilSpec => $composableBuilder(
    column: $table.transmissionOilSpec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sparkPlugCode => $composableBuilder(
    column: $table.sparkPlugCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frontTireSize => $composableBuilder(
    column: $table.frontTireSize,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rearTireSize => $composableBuilder(
    column: $table.rearTireSize,
    builder: (column) => column,
  );

  GeneratedColumn<String> get batteryType => $composableBuilder(
    column: $table.batteryType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coolantCapacity => $composableBuilder(
    column: $table.coolantCapacity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleSpecsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleSpecsTable,
          VehicleSpecRow,
          $$VehicleSpecsTableFilterComposer,
          $$VehicleSpecsTableOrderingComposer,
          $$VehicleSpecsTableAnnotationComposer,
          $$VehicleSpecsTableCreateCompanionBuilder,
          $$VehicleSpecsTableUpdateCompanionBuilder,
          (VehicleSpecRow, $$VehicleSpecsTableReferences),
          VehicleSpecRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$VehicleSpecsTableTableManager(_$AppDatabase db, $VehicleSpecsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleSpecsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleSpecsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleSpecsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> vehicleId = const Value.absent(),
                Value<String?> engineOilSpec = const Value.absent(),
                Value<String?> transmissionOilSpec = const Value.absent(),
                Value<String?> sparkPlugCode = const Value.absent(),
                Value<String?> frontTireSize = const Value.absent(),
                Value<String?> rearTireSize = const Value.absent(),
                Value<String?> batteryType = const Value.absent(),
                Value<String?> coolantCapacity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleSpecsCompanion(
                vehicleId: vehicleId,
                engineOilSpec: engineOilSpec,
                transmissionOilSpec: transmissionOilSpec,
                sparkPlugCode: sparkPlugCode,
                frontTireSize: frontTireSize,
                rearTireSize: rearTireSize,
                batteryType: batteryType,
                coolantCapacity: coolantCapacity,
                notes: notes,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String vehicleId,
                Value<String?> engineOilSpec = const Value.absent(),
                Value<String?> transmissionOilSpec = const Value.absent(),
                Value<String?> sparkPlugCode = const Value.absent(),
                Value<String?> frontTireSize = const Value.absent(),
                Value<String?> rearTireSize = const Value.absent(),
                Value<String?> batteryType = const Value.absent(),
                Value<String?> coolantCapacity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleSpecsCompanion.insert(
                vehicleId: vehicleId,
                engineOilSpec: engineOilSpec,
                transmissionOilSpec: transmissionOilSpec,
                sparkPlugCode: sparkPlugCode,
                frontTireSize: frontTireSize,
                rearTireSize: rearTireSize,
                batteryType: batteryType,
                coolantCapacity: coolantCapacity,
                notes: notes,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehicleSpecsTable, VehicleSpecRow>(table),
                  $$VehicleSpecsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable: $$VehicleSpecsTableReferences
                                    ._vehicleIdTable(db),
                                referencedColumn: $$VehicleSpecsTableReferences
                                    ._vehicleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VehicleSpecsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleSpecsTable,
      VehicleSpecRow,
      $$VehicleSpecsTableFilterComposer,
      $$VehicleSpecsTableOrderingComposer,
      $$VehicleSpecsTableAnnotationComposer,
      $$VehicleSpecsTableCreateCompanionBuilder,
      $$VehicleSpecsTableUpdateCompanionBuilder,
      (VehicleSpecRow, $$VehicleSpecsTableReferences),
      VehicleSpecRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$TrustedWorkshopsTableCreateCompanionBuilder =
    TrustedWorkshopsCompanion Function({
      required String id,
      required String vehicleId,
      required String name,
      Value<String?> specialty,
      Value<String?> addressOrMapsUrl,
      Value<String?> phoneNumber,
      Value<int> rating,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$TrustedWorkshopsTableUpdateCompanionBuilder =
    TrustedWorkshopsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> name,
      Value<String?> specialty,
      Value<String?> addressOrMapsUrl,
      Value<String?> phoneNumber,
      Value<int> rating,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$TrustedWorkshopsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TrustedWorkshopsTable,
          TrustedWorkshopRow
        > {
  $$TrustedWorkshopsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('trusted_workshops__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TrustedWorkshopsTableFilterComposer
    extends Composer<_$AppDatabase, $TrustedWorkshopsTable> {
  $$TrustedWorkshopsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialty => $composableBuilder(
    column: $table.specialty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressOrMapsUrl => $composableBuilder(
    column: $table.addressOrMapsUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrustedWorkshopsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrustedWorkshopsTable> {
  $$TrustedWorkshopsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialty => $composableBuilder(
    column: $table.specialty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressOrMapsUrl => $composableBuilder(
    column: $table.addressOrMapsUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrustedWorkshopsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrustedWorkshopsTable> {
  $$TrustedWorkshopsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get specialty =>
      $composableBuilder(column: $table.specialty, builder: (column) => column);

  GeneratedColumn<String> get addressOrMapsUrl => $composableBuilder(
    column: $table.addressOrMapsUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrustedWorkshopsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrustedWorkshopsTable,
          TrustedWorkshopRow,
          $$TrustedWorkshopsTableFilterComposer,
          $$TrustedWorkshopsTableOrderingComposer,
          $$TrustedWorkshopsTableAnnotationComposer,
          $$TrustedWorkshopsTableCreateCompanionBuilder,
          $$TrustedWorkshopsTableUpdateCompanionBuilder,
          (TrustedWorkshopRow, $$TrustedWorkshopsTableReferences),
          TrustedWorkshopRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$TrustedWorkshopsTableTableManager(
    _$AppDatabase db,
    $TrustedWorkshopsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrustedWorkshopsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrustedWorkshopsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrustedWorkshopsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> specialty = const Value.absent(),
                Value<String?> addressOrMapsUrl = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrustedWorkshopsCompanion(
                id: id,
                vehicleId: vehicleId,
                name: name,
                specialty: specialty,
                addressOrMapsUrl: addressOrMapsUrl,
                phoneNumber: phoneNumber,
                rating: rating,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String name,
                Value<String?> specialty = const Value.absent(),
                Value<String?> addressOrMapsUrl = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrustedWorkshopsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                name: name,
                specialty: specialty,
                addressOrMapsUrl: addressOrMapsUrl,
                phoneNumber: phoneNumber,
                rating: rating,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrustedWorkshopsTable, TrustedWorkshopRow>(
                    table,
                  ),
                  $$TrustedWorkshopsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable:
                                    $$TrustedWorkshopsTableReferences
                                        ._vehicleIdTable(db),
                                referencedColumn:
                                    $$TrustedWorkshopsTableReferences
                                        ._vehicleIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TrustedWorkshopsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrustedWorkshopsTable,
      TrustedWorkshopRow,
      $$TrustedWorkshopsTableFilterComposer,
      $$TrustedWorkshopsTableOrderingComposer,
      $$TrustedWorkshopsTableAnnotationComposer,
      $$TrustedWorkshopsTableCreateCompanionBuilder,
      $$TrustedWorkshopsTableUpdateCompanionBuilder,
      (TrustedWorkshopRow, $$TrustedWorkshopsTableReferences),
      TrustedWorkshopRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$VehicleComplaintsTableCreateCompanionBuilder =
    VehicleComplaintsCompanion Function({
      required String id,
      required String vehicleId,
      required String title,
      Value<String> symptomCategory,
      Value<String> severity,
      Value<bool> isResolved,
      Value<DateTime?> resolvedAt,
      Value<String?> resolvedLogId,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$VehicleComplaintsTableUpdateCompanionBuilder =
    VehicleComplaintsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> title,
      Value<String> symptomCategory,
      Value<String> severity,
      Value<bool> isResolved,
      Value<DateTime?> resolvedAt,
      Value<String?> resolvedLogId,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$VehicleComplaintsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VehicleComplaintsTable,
          VehicleComplaintRow
        > {
  $$VehicleComplaintsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('vehicle_complaints__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VehicleComplaintsTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleComplaintsTable> {
  $$VehicleComplaintsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptomCategory => $composableBuilder(
    column: $table.symptomCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isResolved => $composableBuilder(
    column: $table.isResolved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolvedLogId => $composableBuilder(
    column: $table.resolvedLogId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleComplaintsTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleComplaintsTable> {
  $$VehicleComplaintsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptomCategory => $composableBuilder(
    column: $table.symptomCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isResolved => $composableBuilder(
    column: $table.isResolved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolvedLogId => $composableBuilder(
    column: $table.resolvedLogId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleComplaintsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleComplaintsTable> {
  $$VehicleComplaintsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get symptomCategory => $composableBuilder(
    column: $table.symptomCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<bool> get isResolved => $composableBuilder(
    column: $table.isResolved,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resolvedLogId => $composableBuilder(
    column: $table.resolvedLogId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleComplaintsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleComplaintsTable,
          VehicleComplaintRow,
          $$VehicleComplaintsTableFilterComposer,
          $$VehicleComplaintsTableOrderingComposer,
          $$VehicleComplaintsTableAnnotationComposer,
          $$VehicleComplaintsTableCreateCompanionBuilder,
          $$VehicleComplaintsTableUpdateCompanionBuilder,
          (VehicleComplaintRow, $$VehicleComplaintsTableReferences),
          VehicleComplaintRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$VehicleComplaintsTableTableManager(
    _$AppDatabase db,
    $VehicleComplaintsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleComplaintsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleComplaintsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleComplaintsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> symptomCategory = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<bool> isResolved = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<String?> resolvedLogId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleComplaintsCompanion(
                id: id,
                vehicleId: vehicleId,
                title: title,
                symptomCategory: symptomCategory,
                severity: severity,
                isResolved: isResolved,
                resolvedAt: resolvedAt,
                resolvedLogId: resolvedLogId,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String title,
                Value<String> symptomCategory = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<bool> isResolved = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<String?> resolvedLogId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleComplaintsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                title: title,
                symptomCategory: symptomCategory,
                severity: severity,
                isResolved: isResolved,
                resolvedAt: resolvedAt,
                resolvedLogId: resolvedLogId,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehicleComplaintsTable, VehicleComplaintRow>(
                    table,
                  ),
                  $$VehicleComplaintsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable:
                                    $$VehicleComplaintsTableReferences
                                        ._vehicleIdTable(db),
                                referencedColumn:
                                    $$VehicleComplaintsTableReferences
                                        ._vehicleIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VehicleComplaintsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleComplaintsTable,
      VehicleComplaintRow,
      $$VehicleComplaintsTableFilterComposer,
      $$VehicleComplaintsTableOrderingComposer,
      $$VehicleComplaintsTableAnnotationComposer,
      $$VehicleComplaintsTableCreateCompanionBuilder,
      $$VehicleComplaintsTableUpdateCompanionBuilder,
      (VehicleComplaintRow, $$VehicleComplaintsTableReferences),
      VehicleComplaintRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$MaintenanceRulesTableCreateCompanionBuilder =
    MaintenanceRulesCompanion Function({
      required String id,
      required String vehicleId,
      required String partName,
      Value<int?> intervalKm,
      Value<int?> intervalMonths,
      Value<int?> lastServiceOdometer,
      Value<String?> lastServiceDate,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$MaintenanceRulesTableUpdateCompanionBuilder =
    MaintenanceRulesCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> partName,
      Value<int?> intervalKm,
      Value<int?> intervalMonths,
      Value<int?> lastServiceOdometer,
      Value<String?> lastServiceDate,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$MaintenanceRulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MaintenanceRulesTable,
          MaintenanceRuleRow
        > {
  $$MaintenanceRulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('maintenance_rules__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MaintenanceLogItemsTable,
    List<MaintenanceLogItemRow>
  >
  _maintenanceLogItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.maintenanceLogItems,
        aliasName: 'maintenance_rules__id__maintenance_log_items__rule_id',
      );

  $$MaintenanceLogItemsTableProcessedTableManager get maintenanceLogItemsRefs {
    final manager = $$MaintenanceLogItemsTableTableManager(
      $_db,
      $_db.maintenanceLogItems,
    ).filter((f) => f.ruleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _maintenanceLogItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MaintenanceRulesTableFilterComposer
    extends Composer<_$AppDatabase, $MaintenanceRulesTable> {
  $$MaintenanceRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalKm => $composableBuilder(
    column: $table.intervalKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalMonths => $composableBuilder(
    column: $table.intervalMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastServiceOdometer => $composableBuilder(
    column: $table.lastServiceOdometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastServiceDate => $composableBuilder(
    column: $table.lastServiceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> maintenanceLogItemsRefs(
    Expression<bool> Function($$MaintenanceLogItemsTableFilterComposer f) f,
  ) {
    final $$MaintenanceLogItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceLogItems,
      getReferencedColumn: (t) => t.ruleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceLogItemsTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceLogItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MaintenanceRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $MaintenanceRulesTable> {
  $$MaintenanceRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalKm => $composableBuilder(
    column: $table.intervalKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalMonths => $composableBuilder(
    column: $table.intervalMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastServiceOdometer => $composableBuilder(
    column: $table.lastServiceOdometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastServiceDate => $composableBuilder(
    column: $table.lastServiceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaintenanceRulesTable> {
  $$MaintenanceRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get partName =>
      $composableBuilder(column: $table.partName, builder: (column) => column);

  GeneratedColumn<int> get intervalKm => $composableBuilder(
    column: $table.intervalKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalMonths => $composableBuilder(
    column: $table.intervalMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastServiceOdometer => $composableBuilder(
    column: $table.lastServiceOdometer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastServiceDate => $composableBuilder(
    column: $table.lastServiceDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> maintenanceLogItemsRefs<T extends Object>(
    Expression<T> Function($$MaintenanceLogItemsTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceLogItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.maintenanceLogItems,
          getReferencedColumn: (t) => t.ruleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaintenanceLogItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.maintenanceLogItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaintenanceRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaintenanceRulesTable,
          MaintenanceRuleRow,
          $$MaintenanceRulesTableFilterComposer,
          $$MaintenanceRulesTableOrderingComposer,
          $$MaintenanceRulesTableAnnotationComposer,
          $$MaintenanceRulesTableCreateCompanionBuilder,
          $$MaintenanceRulesTableUpdateCompanionBuilder,
          (MaintenanceRuleRow, $$MaintenanceRulesTableReferences),
          MaintenanceRuleRow,
          PrefetchHooks Function({bool vehicleId, bool maintenanceLogItemsRefs})
        > {
  $$MaintenanceRulesTableTableManager(
    _$AppDatabase db,
    $MaintenanceRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaintenanceRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaintenanceRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaintenanceRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> partName = const Value.absent(),
                Value<int?> intervalKm = const Value.absent(),
                Value<int?> intervalMonths = const Value.absent(),
                Value<int?> lastServiceOdometer = const Value.absent(),
                Value<String?> lastServiceDate = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaintenanceRulesCompanion(
                id: id,
                vehicleId: vehicleId,
                partName: partName,
                intervalKm: intervalKm,
                intervalMonths: intervalMonths,
                lastServiceOdometer: lastServiceOdometer,
                lastServiceDate: lastServiceDate,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String partName,
                Value<int?> intervalKm = const Value.absent(),
                Value<int?> intervalMonths = const Value.absent(),
                Value<int?> lastServiceOdometer = const Value.absent(),
                Value<String?> lastServiceDate = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaintenanceRulesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                partName: partName,
                intervalKm: intervalKm,
                intervalMonths: intervalMonths,
                lastServiceOdometer: lastServiceOdometer,
                lastServiceDate: lastServiceDate,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaintenanceRulesTable, MaintenanceRuleRow>(
                    table,
                  ),
                  $$MaintenanceRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({vehicleId = false, maintenanceLogItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (maintenanceLogItemsRefs) db.maintenanceLogItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$MaintenanceRulesTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$MaintenanceRulesTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (maintenanceLogItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          MaintenanceRuleRow,
                          $MaintenanceRulesTable,
                          MaintenanceLogItemRow,
                          $MaintenanceLogItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MaintenanceRulesTableReferences
                              ._maintenanceLogItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MaintenanceRulesTableReferences(
                                db,
                                table,
                                p0,
                              ).maintenanceLogItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'rule_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MaintenanceRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaintenanceRulesTable,
      MaintenanceRuleRow,
      $$MaintenanceRulesTableFilterComposer,
      $$MaintenanceRulesTableOrderingComposer,
      $$MaintenanceRulesTableAnnotationComposer,
      $$MaintenanceRulesTableCreateCompanionBuilder,
      $$MaintenanceRulesTableUpdateCompanionBuilder,
      (MaintenanceRuleRow, $$MaintenanceRulesTableReferences),
      MaintenanceRuleRow,
      PrefetchHooks Function({bool vehicleId, bool maintenanceLogItemsRefs})
    >;
typedef $$MaintenanceLogsTableCreateCompanionBuilder =
    MaintenanceLogsCompanion Function({
      required String id,
      required String vehicleId,
      required String serviceDate,
      required int odometer,
      Value<String?> workshopName,
      Value<double> totalCost,
      Value<String?> receiptImageUrl,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$MaintenanceLogsTableUpdateCompanionBuilder =
    MaintenanceLogsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> serviceDate,
      Value<int> odometer,
      Value<String?> workshopName,
      Value<double> totalCost,
      Value<String?> receiptImageUrl,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$MaintenanceLogsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MaintenanceLogsTable,
          MaintenanceLogRow
        > {
  $$MaintenanceLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('maintenance_logs__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MaintenanceLogItemsTable,
    List<MaintenanceLogItemRow>
  >
  _maintenanceLogItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.maintenanceLogItems,
        aliasName: 'maintenance_logs__id__maintenance_log_items__log_id',
      );

  $$MaintenanceLogItemsTableProcessedTableManager get maintenanceLogItemsRefs {
    final manager = $$MaintenanceLogItemsTableTableManager(
      $_db,
      $_db.maintenanceLogItems,
    ).filter((f) => f.logId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _maintenanceLogItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MaintenanceLogsTableFilterComposer
    extends Composer<_$AppDatabase, $MaintenanceLogsTable> {
  $$MaintenanceLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workshopName => $composableBuilder(
    column: $table.workshopName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCost => $composableBuilder(
    column: $table.totalCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptImageUrl => $composableBuilder(
    column: $table.receiptImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> maintenanceLogItemsRefs(
    Expression<bool> Function($$MaintenanceLogItemsTableFilterComposer f) f,
  ) {
    final $$MaintenanceLogItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceLogItems,
      getReferencedColumn: (t) => t.logId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceLogItemsTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceLogItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MaintenanceLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $MaintenanceLogsTable> {
  $$MaintenanceLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workshopName => $composableBuilder(
    column: $table.workshopName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCost => $composableBuilder(
    column: $table.totalCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptImageUrl => $composableBuilder(
    column: $table.receiptImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaintenanceLogsTable> {
  $$MaintenanceLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometer =>
      $composableBuilder(column: $table.odometer, builder: (column) => column);

  GeneratedColumn<String> get workshopName => $composableBuilder(
    column: $table.workshopName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalCost =>
      $composableBuilder(column: $table.totalCost, builder: (column) => column);

  GeneratedColumn<String> get receiptImageUrl => $composableBuilder(
    column: $table.receiptImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> maintenanceLogItemsRefs<T extends Object>(
    Expression<T> Function($$MaintenanceLogItemsTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceLogItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.maintenanceLogItems,
          getReferencedColumn: (t) => t.logId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MaintenanceLogItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.maintenanceLogItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaintenanceLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaintenanceLogsTable,
          MaintenanceLogRow,
          $$MaintenanceLogsTableFilterComposer,
          $$MaintenanceLogsTableOrderingComposer,
          $$MaintenanceLogsTableAnnotationComposer,
          $$MaintenanceLogsTableCreateCompanionBuilder,
          $$MaintenanceLogsTableUpdateCompanionBuilder,
          (MaintenanceLogRow, $$MaintenanceLogsTableReferences),
          MaintenanceLogRow,
          PrefetchHooks Function({bool vehicleId, bool maintenanceLogItemsRefs})
        > {
  $$MaintenanceLogsTableTableManager(
    _$AppDatabase db,
    $MaintenanceLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaintenanceLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaintenanceLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaintenanceLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> serviceDate = const Value.absent(),
                Value<int> odometer = const Value.absent(),
                Value<String?> workshopName = const Value.absent(),
                Value<double> totalCost = const Value.absent(),
                Value<String?> receiptImageUrl = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaintenanceLogsCompanion(
                id: id,
                vehicleId: vehicleId,
                serviceDate: serviceDate,
                odometer: odometer,
                workshopName: workshopName,
                totalCost: totalCost,
                receiptImageUrl: receiptImageUrl,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String serviceDate,
                required int odometer,
                Value<String?> workshopName = const Value.absent(),
                Value<double> totalCost = const Value.absent(),
                Value<String?> receiptImageUrl = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaintenanceLogsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                serviceDate: serviceDate,
                odometer: odometer,
                workshopName: workshopName,
                totalCost: totalCost,
                receiptImageUrl: receiptImageUrl,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaintenanceLogsTable, MaintenanceLogRow>(table),
                  $$MaintenanceLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({vehicleId = false, maintenanceLogItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (maintenanceLogItemsRefs) db.maintenanceLogItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$MaintenanceLogsTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$MaintenanceLogsTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (maintenanceLogItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          MaintenanceLogRow,
                          $MaintenanceLogsTable,
                          MaintenanceLogItemRow,
                          $MaintenanceLogItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MaintenanceLogsTableReferences
                              ._maintenanceLogItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MaintenanceLogsTableReferences(
                                db,
                                table,
                                p0,
                              ).maintenanceLogItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'log_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MaintenanceLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaintenanceLogsTable,
      MaintenanceLogRow,
      $$MaintenanceLogsTableFilterComposer,
      $$MaintenanceLogsTableOrderingComposer,
      $$MaintenanceLogsTableAnnotationComposer,
      $$MaintenanceLogsTableCreateCompanionBuilder,
      $$MaintenanceLogsTableUpdateCompanionBuilder,
      (MaintenanceLogRow, $$MaintenanceLogsTableReferences),
      MaintenanceLogRow,
      PrefetchHooks Function({bool vehicleId, bool maintenanceLogItemsRefs})
    >;
typedef $$MaintenanceLogItemsTableCreateCompanionBuilder =
    MaintenanceLogItemsCompanion Function({
      required String id,
      required String logId,
      Value<String?> ruleId,
      required String itemName,
      Value<String> itemType,
      Value<double> cost,
      Value<int> rowid,
    });
typedef $$MaintenanceLogItemsTableUpdateCompanionBuilder =
    MaintenanceLogItemsCompanion Function({
      Value<String> id,
      Value<String> logId,
      Value<String?> ruleId,
      Value<String> itemName,
      Value<String> itemType,
      Value<double> cost,
      Value<int> rowid,
    });

final class $$MaintenanceLogItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MaintenanceLogItemsTable,
          MaintenanceLogItemRow
        > {
  $$MaintenanceLogItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MaintenanceLogsTable _logIdTable(_$AppDatabase db) => db
      .maintenanceLogs
      .createAlias('maintenance_log_items__log_id__maintenance_logs__id');

  $$MaintenanceLogsTableProcessedTableManager get logId {
    final $_column = $_itemColumn<String>('log_id')!;

    final manager = $$MaintenanceLogsTableTableManager(
      $_db,
      $_db.maintenanceLogs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_logIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MaintenanceRulesTable _ruleIdTable(_$AppDatabase db) => db
      .maintenanceRules
      .createAlias('maintenance_log_items__rule_id__maintenance_rules__id');

  $$MaintenanceRulesTableProcessedTableManager? get ruleId {
    final $_column = $_itemColumn<String>('rule_id');
    if ($_column == null) return null;
    final manager = $$MaintenanceRulesTableTableManager(
      $_db,
      $_db.maintenanceRules,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ruleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MaintenanceLogItemsTableFilterComposer
    extends Composer<_$AppDatabase, $MaintenanceLogItemsTable> {
  $$MaintenanceLogItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  $$MaintenanceLogsTableFilterComposer get logId {
    final $$MaintenanceLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.logId,
      referencedTable: $db.maintenanceLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceLogsTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaintenanceRulesTableFilterComposer get ruleId {
    final $$MaintenanceRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ruleId,
      referencedTable: $db.maintenanceRules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceRulesTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceLogItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $MaintenanceLogItemsTable> {
  $$MaintenanceLogItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  $$MaintenanceLogsTableOrderingComposer get logId {
    final $$MaintenanceLogsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.logId,
      referencedTable: $db.maintenanceLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceLogsTableOrderingComposer(
            $db: $db,
            $table: $db.maintenanceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaintenanceRulesTableOrderingComposer get ruleId {
    final $$MaintenanceRulesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ruleId,
      referencedTable: $db.maintenanceRules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceRulesTableOrderingComposer(
            $db: $db,
            $table: $db.maintenanceRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceLogItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaintenanceLogItemsTable> {
  $$MaintenanceLogItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<String> get itemType =>
      $composableBuilder(column: $table.itemType, builder: (column) => column);

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  $$MaintenanceLogsTableAnnotationComposer get logId {
    final $$MaintenanceLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.logId,
      referencedTable: $db.maintenanceLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaintenanceRulesTableAnnotationComposer get ruleId {
    final $$MaintenanceRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ruleId,
      referencedTable: $db.maintenanceRules,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceLogItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaintenanceLogItemsTable,
          MaintenanceLogItemRow,
          $$MaintenanceLogItemsTableFilterComposer,
          $$MaintenanceLogItemsTableOrderingComposer,
          $$MaintenanceLogItemsTableAnnotationComposer,
          $$MaintenanceLogItemsTableCreateCompanionBuilder,
          $$MaintenanceLogItemsTableUpdateCompanionBuilder,
          (MaintenanceLogItemRow, $$MaintenanceLogItemsTableReferences),
          MaintenanceLogItemRow,
          PrefetchHooks Function({bool logId, bool ruleId})
        > {
  $$MaintenanceLogItemsTableTableManager(
    _$AppDatabase db,
    $MaintenanceLogItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaintenanceLogItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaintenanceLogItemsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MaintenanceLogItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> logId = const Value.absent(),
                Value<String?> ruleId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<String> itemType = const Value.absent(),
                Value<double> cost = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaintenanceLogItemsCompanion(
                id: id,
                logId: logId,
                ruleId: ruleId,
                itemName: itemName,
                itemType: itemType,
                cost: cost,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String logId,
                Value<String?> ruleId = const Value.absent(),
                required String itemName,
                Value<String> itemType = const Value.absent(),
                Value<double> cost = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MaintenanceLogItemsCompanion.insert(
                id: id,
                logId: logId,
                ruleId: ruleId,
                itemName: itemName,
                itemType: itemType,
                cost: cost,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaintenanceLogItemsTable, MaintenanceLogItemRow>(
                    table,
                  ),
                  $$MaintenanceLogItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({logId = false, ruleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (logId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.logId,
                                referencedTable:
                                    $$MaintenanceLogItemsTableReferences
                                        ._logIdTable(db),
                                referencedColumn:
                                    $$MaintenanceLogItemsTableReferences
                                        ._logIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (ruleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ruleId,
                                referencedTable:
                                    $$MaintenanceLogItemsTableReferences
                                        ._ruleIdTable(db),
                                referencedColumn:
                                    $$MaintenanceLogItemsTableReferences
                                        ._ruleIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MaintenanceLogItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaintenanceLogItemsTable,
      MaintenanceLogItemRow,
      $$MaintenanceLogItemsTableFilterComposer,
      $$MaintenanceLogItemsTableOrderingComposer,
      $$MaintenanceLogItemsTableAnnotationComposer,
      $$MaintenanceLogItemsTableCreateCompanionBuilder,
      $$MaintenanceLogItemsTableUpdateCompanionBuilder,
      (MaintenanceLogItemRow, $$MaintenanceLogItemsTableReferences),
      MaintenanceLogItemRow,
      PrefetchHooks Function({bool logId, bool ruleId})
    >;
typedef $$FuelLogsTableCreateCompanionBuilder =
    FuelLogsCompanion Function({
      required String id,
      Value<String?> vehicleId,
      required String logDate,
      required int odometer,
      required double liters,
      required double pricePerLiter,
      required double totalCost,
      Value<bool> isFullTank,
      Value<String?> fuelType,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$FuelLogsTableUpdateCompanionBuilder =
    FuelLogsCompanion Function({
      Value<String> id,
      Value<String?> vehicleId,
      Value<String> logDate,
      Value<int> odometer,
      Value<double> liters,
      Value<double> pricePerLiter,
      Value<double> totalCost,
      Value<bool> isFullTank,
      Value<String?> fuelType,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$FuelLogsTableReferences
    extends BaseReferences<_$AppDatabase, $FuelLogsTable, FuelLogRow> {
  $$FuelLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('fuel_logs__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager? get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id');
    if ($_column == null) return null;
    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FuelLogsTableFilterComposer
    extends Composer<_$AppDatabase, $FuelLogsTable> {
  $$FuelLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get liters => $composableBuilder(
    column: $table.liters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pricePerLiter => $composableBuilder(
    column: $table.pricePerLiter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCost => $composableBuilder(
    column: $table.totalCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $FuelLogsTable> {
  $$FuelLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometer => $composableBuilder(
    column: $table.odometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get liters => $composableBuilder(
    column: $table.liters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pricePerLiter => $composableBuilder(
    column: $table.pricePerLiter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCost => $composableBuilder(
    column: $table.totalCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FuelLogsTable> {
  $$FuelLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<int> get odometer =>
      $composableBuilder(column: $table.odometer, builder: (column) => column);

  GeneratedColumn<double> get liters =>
      $composableBuilder(column: $table.liters, builder: (column) => column);

  GeneratedColumn<double> get pricePerLiter => $composableBuilder(
    column: $table.pricePerLiter,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalCost =>
      $composableBuilder(column: $table.totalCost, builder: (column) => column);

  GeneratedColumn<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FuelLogsTable,
          FuelLogRow,
          $$FuelLogsTableFilterComposer,
          $$FuelLogsTableOrderingComposer,
          $$FuelLogsTableAnnotationComposer,
          $$FuelLogsTableCreateCompanionBuilder,
          $$FuelLogsTableUpdateCompanionBuilder,
          (FuelLogRow, $$FuelLogsTableReferences),
          FuelLogRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$FuelLogsTableTableManager(_$AppDatabase db, $FuelLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FuelLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FuelLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FuelLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> vehicleId = const Value.absent(),
                Value<String> logDate = const Value.absent(),
                Value<int> odometer = const Value.absent(),
                Value<double> liters = const Value.absent(),
                Value<double> pricePerLiter = const Value.absent(),
                Value<double> totalCost = const Value.absent(),
                Value<bool> isFullTank = const Value.absent(),
                Value<String?> fuelType = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FuelLogsCompanion(
                id: id,
                vehicleId: vehicleId,
                logDate: logDate,
                odometer: odometer,
                liters: liters,
                pricePerLiter: pricePerLiter,
                totalCost: totalCost,
                isFullTank: isFullTank,
                fuelType: fuelType,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> vehicleId = const Value.absent(),
                required String logDate,
                required int odometer,
                required double liters,
                required double pricePerLiter,
                required double totalCost,
                Value<bool> isFullTank = const Value.absent(),
                Value<String?> fuelType = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FuelLogsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                logDate: logDate,
                odometer: odometer,
                liters: liters,
                pricePerLiter: pricePerLiter,
                totalCost: totalCost,
                isFullTank: isFullTank,
                fuelType: fuelType,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FuelLogsTable, FuelLogRow>(table),
                  $$FuelLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable: $$FuelLogsTableReferences
                                    ._vehicleIdTable(db),
                                referencedColumn: $$FuelLogsTableReferences
                                    ._vehicleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FuelLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FuelLogsTable,
      FuelLogRow,
      $$FuelLogsTableFilterComposer,
      $$FuelLogsTableOrderingComposer,
      $$FuelLogsTableAnnotationComposer,
      $$FuelLogsTableCreateCompanionBuilder,
      $$FuelLogsTableUpdateCompanionBuilder,
      (FuelLogRow, $$FuelLogsTableReferences),
      FuelLogRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$RideSessionsTableCreateCompanionBuilder =
    RideSessionsCompanion Function({
      required String id,
      required String vehicleId,
      required DateTime startedAt,
      required DateTime endedAt,
      Value<double> distanceM,
      Value<int> durationS,
      Value<double> avgSpeedKmh,
      Value<double> maxSpeedKmh,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$RideSessionsTableUpdateCompanionBuilder =
    RideSessionsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<DateTime> startedAt,
      Value<DateTime> endedAt,
      Value<double> distanceM,
      Value<int> durationS,
      Value<double> avgSpeedKmh,
      Value<double> maxSpeedKmh,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$RideSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $RideSessionsTable, RideSessionRow> {
  $$RideSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('ride_sessions__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RidePointsTable, List<RidePointRow>>
  _ridePointsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.ridePoints,
    aliasName: 'ride_sessions__id__ride_points__session_id',
  );

  $$RidePointsTableProcessedTableManager get ridePointsRefs {
    final manager = $$RidePointsTableTableManager(
      $_db,
      $_db.ridePoints,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ridePointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TripMediaItemsTable, List<TripMediaRow>>
  _tripMediaItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tripMediaItems,
    aliasName: 'ride_sessions__id__trip_media_items__trip_id',
  );

  $$TripMediaItemsTableProcessedTableManager get tripMediaItemsRefs {
    final manager = $$TripMediaItemsTableTableManager(
      $_db,
      $_db.tripMediaItems,
    ).filter((f) => f.tripId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tripMediaItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RideSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $RideSessionsTable> {
  $$RideSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ridePointsRefs(
    Expression<bool> Function($$RidePointsTableFilterComposer f) f,
  ) {
    final $$RidePointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ridePoints,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RidePointsTableFilterComposer(
            $db: $db,
            $table: $db.ridePoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripMediaItemsRefs(
    Expression<bool> Function($$TripMediaItemsTableFilterComposer f) f,
  ) {
    final $$TripMediaItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripMediaItems,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripMediaItemsTableFilterComposer(
            $db: $db,
            $table: $db.tripMediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RideSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RideSessionsTable> {
  $$RideSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RideSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RideSessionsTable> {
  $$RideSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<double> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumn<int> get durationS =>
      $composableBuilder(column: $table.durationS, builder: (column) => column);

  GeneratedColumn<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> ridePointsRefs<T extends Object>(
    Expression<T> Function($$RidePointsTableAnnotationComposer a) f,
  ) {
    final $$RidePointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ridePoints,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RidePointsTableAnnotationComposer(
            $db: $db,
            $table: $db.ridePoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tripMediaItemsRefs<T extends Object>(
    Expression<T> Function($$TripMediaItemsTableAnnotationComposer a) f,
  ) {
    final $$TripMediaItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tripMediaItems,
      getReferencedColumn: (t) => t.tripId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TripMediaItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.tripMediaItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RideSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RideSessionsTable,
          RideSessionRow,
          $$RideSessionsTableFilterComposer,
          $$RideSessionsTableOrderingComposer,
          $$RideSessionsTableAnnotationComposer,
          $$RideSessionsTableCreateCompanionBuilder,
          $$RideSessionsTableUpdateCompanionBuilder,
          (RideSessionRow, $$RideSessionsTableReferences),
          RideSessionRow,
          PrefetchHooks Function({
            bool vehicleId,
            bool ridePointsRefs,
            bool tripMediaItemsRefs,
          })
        > {
  $$RideSessionsTableTableManager(_$AppDatabase db, $RideSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RideSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RideSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RideSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<double> distanceM = const Value.absent(),
                Value<int> durationS = const Value.absent(),
                Value<double> avgSpeedKmh = const Value.absent(),
                Value<double> maxSpeedKmh = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RideSessionsCompanion(
                id: id,
                vehicleId: vehicleId,
                startedAt: startedAt,
                endedAt: endedAt,
                distanceM: distanceM,
                durationS: durationS,
                avgSpeedKmh: avgSpeedKmh,
                maxSpeedKmh: maxSpeedKmh,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required DateTime startedAt,
                required DateTime endedAt,
                Value<double> distanceM = const Value.absent(),
                Value<int> durationS = const Value.absent(),
                Value<double> avgSpeedKmh = const Value.absent(),
                Value<double> maxSpeedKmh = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RideSessionsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                startedAt: startedAt,
                endedAt: endedAt,
                distanceM: distanceM,
                durationS: durationS,
                avgSpeedKmh: avgSpeedKmh,
                maxSpeedKmh: maxSpeedKmh,
                createdAt: createdAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RideSessionsTable, RideSessionRow>(table),
                  $$RideSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleId = false,
                ridePointsRefs = false,
                tripMediaItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ridePointsRefs) db.ridePoints,
                    if (tripMediaItemsRefs) db.tripMediaItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$RideSessionsTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$RideSessionsTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ridePointsRefs)
                        await $_getPrefetchedDataByColumns<
                          RideSessionRow,
                          $RideSessionsTable,
                          RidePointRow,
                          $RidePointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RideSessionsTableReferences
                              ._ridePointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RideSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).ridePointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                      if (tripMediaItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          RideSessionRow,
                          $RideSessionsTable,
                          TripMediaRow,
                          $TripMediaItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RideSessionsTableReferences
                              ._tripMediaItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RideSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).tripMediaItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'trip_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RideSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RideSessionsTable,
      RideSessionRow,
      $$RideSessionsTableFilterComposer,
      $$RideSessionsTableOrderingComposer,
      $$RideSessionsTableAnnotationComposer,
      $$RideSessionsTableCreateCompanionBuilder,
      $$RideSessionsTableUpdateCompanionBuilder,
      (RideSessionRow, $$RideSessionsTableReferences),
      RideSessionRow,
      PrefetchHooks Function({
        bool vehicleId,
        bool ridePointsRefs,
        bool tripMediaItemsRefs,
      })
    >;
typedef $$RidePointsTableCreateCompanionBuilder =
    RidePointsCompanion Function({
      Value<int> id,
      required String sessionId,
      required int sequence,
      required double lat,
      required double lng,
      Value<double?> accuracy,
      Value<double?> speed,
      required int timestampMs,
    });
typedef $$RidePointsTableUpdateCompanionBuilder =
    RidePointsCompanion Function({
      Value<int> id,
      Value<String> sessionId,
      Value<int> sequence,
      Value<double> lat,
      Value<double> lng,
      Value<double?> accuracy,
      Value<double?> speed,
      Value<int> timestampMs,
    });

final class $$RidePointsTableReferences
    extends BaseReferences<_$AppDatabase, $RidePointsTable, RidePointRow> {
  $$RidePointsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RideSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.rideSessions.createAlias('ride_points__session_id__ride_sessions__id');

  $$RideSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$RideSessionsTableTableManager(
      $_db,
      $_db.rideSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RidePointsTableFilterComposer
    extends Composer<_$AppDatabase, $RidePointsTable> {
  $$RidePointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speed => $composableBuilder(
    column: $table.speed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnFilters(column),
  );

  $$RideSessionsTableFilterComposer get sessionId {
    final $$RideSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableFilterComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RidePointsTableOrderingComposer
    extends Composer<_$AppDatabase, $RidePointsTable> {
  $$RidePointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speed => $composableBuilder(
    column: $table.speed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$RideSessionsTableOrderingComposer get sessionId {
    final $$RideSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RidePointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RidePointsTable> {
  $$RidePointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<double> get speed =>
      $composableBuilder(column: $table.speed, builder: (column) => column);

  GeneratedColumn<int> get timestampMs => $composableBuilder(
    column: $table.timestampMs,
    builder: (column) => column,
  );

  $$RideSessionsTableAnnotationComposer get sessionId {
    final $$RideSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RidePointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RidePointsTable,
          RidePointRow,
          $$RidePointsTableFilterComposer,
          $$RidePointsTableOrderingComposer,
          $$RidePointsTableAnnotationComposer,
          $$RidePointsTableCreateCompanionBuilder,
          $$RidePointsTableUpdateCompanionBuilder,
          (RidePointRow, $$RidePointsTableReferences),
          RidePointRow,
          PrefetchHooks Function({bool sessionId})
        > {
  $$RidePointsTableTableManager(_$AppDatabase db, $RidePointsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RidePointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RidePointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RidePointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<int> sequence = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<double?> accuracy = const Value.absent(),
                Value<double?> speed = const Value.absent(),
                Value<int> timestampMs = const Value.absent(),
              }) => RidePointsCompanion(
                id: id,
                sessionId: sessionId,
                sequence: sequence,
                lat: lat,
                lng: lng,
                accuracy: accuracy,
                speed: speed,
                timestampMs: timestampMs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionId,
                required int sequence,
                required double lat,
                required double lng,
                Value<double?> accuracy = const Value.absent(),
                Value<double?> speed = const Value.absent(),
                required int timestampMs,
              }) => RidePointsCompanion.insert(
                id: id,
                sessionId: sessionId,
                sequence: sequence,
                lat: lat,
                lng: lng,
                accuracy: accuracy,
                speed: speed,
                timestampMs: timestampMs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RidePointsTable, RidePointRow>(table),
                  $$RidePointsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$RidePointsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$RidePointsTableReferences
                                    ._sessionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RidePointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RidePointsTable,
      RidePointRow,
      $$RidePointsTableFilterComposer,
      $$RidePointsTableOrderingComposer,
      $$RidePointsTableAnnotationComposer,
      $$RidePointsTableCreateCompanionBuilder,
      $$RidePointsTableUpdateCompanionBuilder,
      (RidePointRow, $$RidePointsTableReferences),
      RidePointRow,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$RideSharesTableCreateCompanionBuilder =
    RideSharesCompanion Function({
      required String id,
      required String tripId,
      required String token,
      required String title,
      Value<bool> isPublic,
      Value<bool> hideEndpoints,
      Value<DateTime?> expiresAt,
      Value<DateTime?> revokedAt,
      Value<String> routePointsJson,
      Value<double> distanceM,
      Value<int> durationS,
      Value<double> avgSpeedKmh,
      Value<double> maxSpeedKmh,
      required String startedAt,
      required String endedAt,
      Value<DateTime?> createdAt,
      Value<int> rowid,
    });
typedef $$RideSharesTableUpdateCompanionBuilder =
    RideSharesCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String> token,
      Value<String> title,
      Value<bool> isPublic,
      Value<bool> hideEndpoints,
      Value<DateTime?> expiresAt,
      Value<DateTime?> revokedAt,
      Value<String> routePointsJson,
      Value<double> distanceM,
      Value<int> durationS,
      Value<double> avgSpeedKmh,
      Value<double> maxSpeedKmh,
      Value<String> startedAt,
      Value<String> endedAt,
      Value<DateTime?> createdAt,
      Value<int> rowid,
    });

class $$RideSharesTableFilterComposer
    extends Composer<_$AppDatabase, $RideSharesTable> {
  $$RideSharesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPublic => $composableBuilder(
    column: $table.isPublic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hideEndpoints => $composableBuilder(
    column: $table.hideEndpoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get revokedAt => $composableBuilder(
    column: $table.revokedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get routePointsJson => $composableBuilder(
    column: $table.routePointsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RideSharesTableOrderingComposer
    extends Composer<_$AppDatabase, $RideSharesTable> {
  $$RideSharesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPublic => $composableBuilder(
    column: $table.isPublic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hideEndpoints => $composableBuilder(
    column: $table.hideEndpoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get revokedAt => $composableBuilder(
    column: $table.revokedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get routePointsJson => $composableBuilder(
    column: $table.routePointsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationS => $composableBuilder(
    column: $table.durationS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RideSharesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RideSharesTable> {
  $$RideSharesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<bool> get isPublic =>
      $composableBuilder(column: $table.isPublic, builder: (column) => column);

  GeneratedColumn<bool> get hideEndpoints => $composableBuilder(
    column: $table.hideEndpoints,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<DateTime> get revokedAt =>
      $composableBuilder(column: $table.revokedAt, builder: (column) => column);

  GeneratedColumn<String> get routePointsJson => $composableBuilder(
    column: $table.routePointsJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumn<int> get durationS =>
      $composableBuilder(column: $table.durationS, builder: (column) => column);

  GeneratedColumn<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$RideSharesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RideSharesTable,
          RideShareRow,
          $$RideSharesTableFilterComposer,
          $$RideSharesTableOrderingComposer,
          $$RideSharesTableAnnotationComposer,
          $$RideSharesTableCreateCompanionBuilder,
          $$RideSharesTableUpdateCompanionBuilder,
          (
            RideShareRow,
            BaseReferences<_$AppDatabase, $RideSharesTable, RideShareRow>,
          ),
          RideShareRow,
          PrefetchHooks Function()
        > {
  $$RideSharesTableTableManager(_$AppDatabase db, $RideSharesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RideSharesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RideSharesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RideSharesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> token = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<bool> isPublic = const Value.absent(),
                Value<bool> hideEndpoints = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> revokedAt = const Value.absent(),
                Value<String> routePointsJson = const Value.absent(),
                Value<double> distanceM = const Value.absent(),
                Value<int> durationS = const Value.absent(),
                Value<double> avgSpeedKmh = const Value.absent(),
                Value<double> maxSpeedKmh = const Value.absent(),
                Value<String> startedAt = const Value.absent(),
                Value<String> endedAt = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RideSharesCompanion(
                id: id,
                tripId: tripId,
                token: token,
                title: title,
                isPublic: isPublic,
                hideEndpoints: hideEndpoints,
                expiresAt: expiresAt,
                revokedAt: revokedAt,
                routePointsJson: routePointsJson,
                distanceM: distanceM,
                durationS: durationS,
                avgSpeedKmh: avgSpeedKmh,
                maxSpeedKmh: maxSpeedKmh,
                startedAt: startedAt,
                endedAt: endedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                required String token,
                required String title,
                Value<bool> isPublic = const Value.absent(),
                Value<bool> hideEndpoints = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> revokedAt = const Value.absent(),
                Value<String> routePointsJson = const Value.absent(),
                Value<double> distanceM = const Value.absent(),
                Value<int> durationS = const Value.absent(),
                Value<double> avgSpeedKmh = const Value.absent(),
                Value<double> maxSpeedKmh = const Value.absent(),
                required String startedAt,
                required String endedAt,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RideSharesCompanion.insert(
                id: id,
                tripId: tripId,
                token: token,
                title: title,
                isPublic: isPublic,
                hideEndpoints: hideEndpoints,
                expiresAt: expiresAt,
                revokedAt: revokedAt,
                routePointsJson: routePointsJson,
                distanceM: distanceM,
                durationS: durationS,
                avgSpeedKmh: avgSpeedKmh,
                maxSpeedKmh: maxSpeedKmh,
                startedAt: startedAt,
                endedAt: endedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RideSharesTable, RideShareRow>(table),
                  BaseReferences<_$AppDatabase, $RideSharesTable, RideShareRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RideSharesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RideSharesTable,
      RideShareRow,
      $$RideSharesTableFilterComposer,
      $$RideSharesTableOrderingComposer,
      $$RideSharesTableAnnotationComposer,
      $$RideSharesTableCreateCompanionBuilder,
      $$RideSharesTableUpdateCompanionBuilder,
      (
        RideShareRow,
        BaseReferences<_$AppDatabase, $RideSharesTable, RideShareRow>,
      ),
      RideShareRow,
      PrefetchHooks Function()
    >;
typedef $$TripMediaItemsTableCreateCompanionBuilder =
    TripMediaItemsCompanion Function({
      required String id,
      required String tripId,
      required String mediaType,
      required String path,
      required int createdAtMs,
      Value<int> rowid,
    });
typedef $$TripMediaItemsTableUpdateCompanionBuilder =
    TripMediaItemsCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String> mediaType,
      Value<String> path,
      Value<int> createdAtMs,
      Value<int> rowid,
    });

final class $$TripMediaItemsTableReferences
    extends BaseReferences<_$AppDatabase, $TripMediaItemsTable, TripMediaRow> {
  $$TripMediaItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RideSessionsTable _tripIdTable(_$AppDatabase db) => db.rideSessions
      .createAlias('trip_media_items__trip_id__ride_sessions__id');

  $$RideSessionsTableProcessedTableManager get tripId {
    final $_column = $_itemColumn<String>('trip_id')!;

    final manager = $$RideSessionsTableTableManager(
      $_db,
      $_db.rideSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tripIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TripMediaItemsTableFilterComposer
    extends Composer<_$AppDatabase, $TripMediaItemsTable> {
  $$TripMediaItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnFilters(column),
  );

  $$RideSessionsTableFilterComposer get tripId {
    final $$RideSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableFilterComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripMediaItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripMediaItemsTable> {
  $$TripMediaItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  $$RideSessionsTableOrderingComposer get tripId {
    final $$RideSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripMediaItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripMediaItemsTable> {
  $$TripMediaItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => column,
  );

  $$RideSessionsTableAnnotationComposer get tripId {
    final $$RideSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tripId,
      referencedTable: $db.rideSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RideSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.rideSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripMediaItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripMediaItemsTable,
          TripMediaRow,
          $$TripMediaItemsTableFilterComposer,
          $$TripMediaItemsTableOrderingComposer,
          $$TripMediaItemsTableAnnotationComposer,
          $$TripMediaItemsTableCreateCompanionBuilder,
          $$TripMediaItemsTableUpdateCompanionBuilder,
          (TripMediaRow, $$TripMediaItemsTableReferences),
          TripMediaRow,
          PrefetchHooks Function({bool tripId})
        > {
  $$TripMediaItemsTableTableManager(
    _$AppDatabase db,
    $TripMediaItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripMediaItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripMediaItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripMediaItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> createdAtMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripMediaItemsCompanion(
                id: id,
                tripId: tripId,
                mediaType: mediaType,
                path: path,
                createdAtMs: createdAtMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                required String mediaType,
                required String path,
                required int createdAtMs,
                Value<int> rowid = const Value.absent(),
              }) => TripMediaItemsCompanion.insert(
                id: id,
                tripId: tripId,
                mediaType: mediaType,
                path: path,
                createdAtMs: createdAtMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TripMediaItemsTable, TripMediaRow>(table),
                  $$TripMediaItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tripId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (tripId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tripId,
                                referencedTable: $$TripMediaItemsTableReferences
                                    ._tripIdTable(db),
                                referencedColumn:
                                    $$TripMediaItemsTableReferences
                                        ._tripIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TripMediaItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripMediaItemsTable,
      TripMediaRow,
      $$TripMediaItemsTableFilterComposer,
      $$TripMediaItemsTableOrderingComposer,
      $$TripMediaItemsTableAnnotationComposer,
      $$TripMediaItemsTableCreateCompanionBuilder,
      $$TripMediaItemsTableUpdateCompanionBuilder,
      (TripMediaRow, $$TripMediaItemsTableReferences),
      TripMediaRow,
      PrefetchHooks Function({bool tripId})
    >;
typedef $$DocumentTypesTableCreateCompanionBuilder =
    DocumentTypesCompanion Function({
      required String id,
      required String name,
      Value<String> iconKey,
      Value<bool> isBuiltIn,
      Value<bool> allowsExpiration,
      Value<String> fieldsJson,
      Value<int> defaultLeadMonths,
      Value<int> defaultRepeatMonths,
      Value<int> sortOrder,
      Value<bool> isActive,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$DocumentTypesTableUpdateCompanionBuilder =
    DocumentTypesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> iconKey,
      Value<bool> isBuiltIn,
      Value<bool> allowsExpiration,
      Value<String> fieldsJson,
      Value<int> defaultLeadMonths,
      Value<int> defaultRepeatMonths,
      Value<int> sortOrder,
      Value<bool> isActive,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$DocumentTypesTableReferences
    extends
        BaseReferences<_$AppDatabase, $DocumentTypesTable, DocumentTypeRow> {
  $$DocumentTypesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $VehicleDocumentRecordsTable,
    List<VehicleDocumentRow>
  >
  _vehicleDocumentRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleDocumentRecords,
        aliasName: 'document_types__id__vehicle_document_records__type_id',
      );

  $$VehicleDocumentRecordsTableProcessedTableManager
  get vehicleDocumentRecordsRefs {
    final manager = $$VehicleDocumentRecordsTableTableManager(
      $_db,
      $_db.vehicleDocumentRecords,
    ).filter((f) => f.typeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleDocumentRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DocumentTypesTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentTypesTable> {
  $$DocumentTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBuiltIn => $composableBuilder(
    column: $table.isBuiltIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowsExpiration => $composableBuilder(
    column: $table.allowsExpiration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldsJson => $composableBuilder(
    column: $table.fieldsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultLeadMonths => $composableBuilder(
    column: $table.defaultLeadMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRepeatMonths => $composableBuilder(
    column: $table.defaultRepeatMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> vehicleDocumentRecordsRefs(
    Expression<bool> Function($$VehicleDocumentRecordsTableFilterComposer f) f,
  ) {
    final $$VehicleDocumentRecordsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.typeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableFilterComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DocumentTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentTypesTable> {
  $$DocumentTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBuiltIn => $composableBuilder(
    column: $table.isBuiltIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowsExpiration => $composableBuilder(
    column: $table.allowsExpiration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldsJson => $composableBuilder(
    column: $table.fieldsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultLeadMonths => $composableBuilder(
    column: $table.defaultLeadMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRepeatMonths => $composableBuilder(
    column: $table.defaultRepeatMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DocumentTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentTypesTable> {
  $$DocumentTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<bool> get isBuiltIn =>
      $composableBuilder(column: $table.isBuiltIn, builder: (column) => column);

  GeneratedColumn<bool> get allowsExpiration => $composableBuilder(
    column: $table.allowsExpiration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fieldsJson => $composableBuilder(
    column: $table.fieldsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultLeadMonths => $composableBuilder(
    column: $table.defaultLeadMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRepeatMonths => $composableBuilder(
    column: $table.defaultRepeatMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> vehicleDocumentRecordsRefs<T extends Object>(
    Expression<T> Function($$VehicleDocumentRecordsTableAnnotationComposer a) f,
  ) {
    final $$VehicleDocumentRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.typeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DocumentTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentTypesTable,
          DocumentTypeRow,
          $$DocumentTypesTableFilterComposer,
          $$DocumentTypesTableOrderingComposer,
          $$DocumentTypesTableAnnotationComposer,
          $$DocumentTypesTableCreateCompanionBuilder,
          $$DocumentTypesTableUpdateCompanionBuilder,
          (DocumentTypeRow, $$DocumentTypesTableReferences),
          DocumentTypeRow,
          PrefetchHooks Function({bool vehicleDocumentRecordsRefs})
        > {
  $$DocumentTypesTableTableManager(_$AppDatabase db, $DocumentTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<bool> isBuiltIn = const Value.absent(),
                Value<bool> allowsExpiration = const Value.absent(),
                Value<String> fieldsJson = const Value.absent(),
                Value<int> defaultLeadMonths = const Value.absent(),
                Value<int> defaultRepeatMonths = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentTypesCompanion(
                id: id,
                name: name,
                iconKey: iconKey,
                isBuiltIn: isBuiltIn,
                allowsExpiration: allowsExpiration,
                fieldsJson: fieldsJson,
                defaultLeadMonths: defaultLeadMonths,
                defaultRepeatMonths: defaultRepeatMonths,
                sortOrder: sortOrder,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> iconKey = const Value.absent(),
                Value<bool> isBuiltIn = const Value.absent(),
                Value<bool> allowsExpiration = const Value.absent(),
                Value<String> fieldsJson = const Value.absent(),
                Value<int> defaultLeadMonths = const Value.absent(),
                Value<int> defaultRepeatMonths = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentTypesCompanion.insert(
                id: id,
                name: name,
                iconKey: iconKey,
                isBuiltIn: isBuiltIn,
                allowsExpiration: allowsExpiration,
                fieldsJson: fieldsJson,
                defaultLeadMonths: defaultLeadMonths,
                defaultRepeatMonths: defaultRepeatMonths,
                sortOrder: sortOrder,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentTypesTable, DocumentTypeRow>(table),
                  $$DocumentTypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleDocumentRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (vehicleDocumentRecordsRefs) db.vehicleDocumentRecords,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (vehicleDocumentRecordsRefs)
                    await $_getPrefetchedDataByColumns<
                      DocumentTypeRow,
                      $DocumentTypesTable,
                      VehicleDocumentRow,
                      $VehicleDocumentRecordsTable
                    >(
                      currentTable: table,
                      referencedTable: $$DocumentTypesTableReferences
                          ._vehicleDocumentRecordsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DocumentTypesTableReferences(
                            db,
                            table,
                            p0,
                          ).vehicleDocumentRecordsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'type_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DocumentTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentTypesTable,
      DocumentTypeRow,
      $$DocumentTypesTableFilterComposer,
      $$DocumentTypesTableOrderingComposer,
      $$DocumentTypesTableAnnotationComposer,
      $$DocumentTypesTableCreateCompanionBuilder,
      $$DocumentTypesTableUpdateCompanionBuilder,
      (DocumentTypeRow, $$DocumentTypesTableReferences),
      DocumentTypeRow,
      PrefetchHooks Function({bool vehicleDocumentRecordsRefs})
    >;
typedef $$VehicleDocumentRecordsTableCreateCompanionBuilder =
    VehicleDocumentRecordsCompanion Function({
      required String id,
      required String vehicleId,
      Value<String?> typeId,
      required String name,
      Value<String?> documentNumber,
      Value<String?> issueDate,
      Value<String?> validFrom,
      Value<String?> expirationDate,
      Value<String?> lastRenewalDate,
      Value<bool> reminderEnabled,
      Value<int> reminderLeadMonths,
      Value<int> reminderRepeatMonths,
      Value<String> additionalReminderDaysJson,
      Value<String> afterExpirationDaysJson,
      Value<String> reminderTime,
      Value<String?> nextReminderOverride,
      Value<String?> notes,
      Value<String> customFieldsJson,
      Value<String> attachmentsJson,
      Value<bool> isActive,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$VehicleDocumentRecordsTableUpdateCompanionBuilder =
    VehicleDocumentRecordsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String?> typeId,
      Value<String> name,
      Value<String?> documentNumber,
      Value<String?> issueDate,
      Value<String?> validFrom,
      Value<String?> expirationDate,
      Value<String?> lastRenewalDate,
      Value<bool> reminderEnabled,
      Value<int> reminderLeadMonths,
      Value<int> reminderRepeatMonths,
      Value<String> additionalReminderDaysJson,
      Value<String> afterExpirationDaysJson,
      Value<String> reminderTime,
      Value<String?> nextReminderOverride,
      Value<String?> notes,
      Value<String> customFieldsJson,
      Value<String> attachmentsJson,
      Value<bool> isActive,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$VehicleDocumentRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VehicleDocumentRecordsTable,
          VehicleDocumentRow
        > {
  $$VehicleDocumentRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) => db.vehicles
      .createAlias('vehicle_document_records__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DocumentTypesTable _typeIdTable(_$AppDatabase db) => db.documentTypes
      .createAlias('vehicle_document_records__type_id__document_types__id');

  $$DocumentTypesTableProcessedTableManager? get typeId {
    final $_column = $_itemColumn<String>('type_id');
    if ($_column == null) return null;
    final manager = $$DocumentTypesTableTableManager(
      $_db,
      $_db.documentTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_typeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $DocumentRenewalHistoryTable,
    List<DocumentRenewalHistoryRow>
  >
  _documentRenewalHistoryRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.documentRenewalHistory,
    aliasName:
        'vehicle_document_records__id__document_renewal_history__document_id',
  );

  $$DocumentRenewalHistoryTableProcessedTableManager
  get documentRenewalHistoryRefs {
    final manager = $$DocumentRenewalHistoryTableTableManager(
      $_db,
      $_db.documentRenewalHistory,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _documentRenewalHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DocumentRemindersTable, List<DocumentReminderRow>>
  _documentRemindersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.documentReminders,
        aliasName:
            'vehicle_document_records__id__document_reminders__document_id',
      );

  $$DocumentRemindersTableProcessedTableManager get documentRemindersRefs {
    final manager = $$DocumentRemindersTableTableManager(
      $_db,
      $_db.documentReminders,
    ).filter((f) => f.documentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _documentRemindersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehicleDocumentRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleDocumentRecordsTable> {
  $$VehicleDocumentRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentNumber => $composableBuilder(
    column: $table.documentNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get validFrom => $composableBuilder(
    column: $table.validFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastRenewalDate => $composableBuilder(
    column: $table.lastRenewalDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderLeadMonths => $composableBuilder(
    column: $table.reminderLeadMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderRepeatMonths => $composableBuilder(
    column: $table.reminderRepeatMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get additionalReminderDaysJson => $composableBuilder(
    column: $table.additionalReminderDaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get afterExpirationDaysJson => $composableBuilder(
    column: $table.afterExpirationDaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextReminderOverride => $composableBuilder(
    column: $table.nextReminderOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customFieldsJson => $composableBuilder(
    column: $table.customFieldsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachmentsJson => $composableBuilder(
    column: $table.attachmentsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DocumentTypesTableFilterComposer get typeId {
    final $$DocumentTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.documentTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentTypesTableFilterComposer(
            $db: $db,
            $table: $db.documentTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> documentRenewalHistoryRefs(
    Expression<bool> Function($$DocumentRenewalHistoryTableFilterComposer f) f,
  ) {
    final $$DocumentRenewalHistoryTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.documentRenewalHistory,
          getReferencedColumn: (t) => t.documentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DocumentRenewalHistoryTableFilterComposer(
                $db: $db,
                $table: $db.documentRenewalHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> documentRemindersRefs(
    Expression<bool> Function($$DocumentRemindersTableFilterComposer f) f,
  ) {
    final $$DocumentRemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documentReminders,
      getReferencedColumn: (t) => t.documentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentRemindersTableFilterComposer(
            $db: $db,
            $table: $db.documentReminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehicleDocumentRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleDocumentRecordsTable> {
  $$VehicleDocumentRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentNumber => $composableBuilder(
    column: $table.documentNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get validFrom => $composableBuilder(
    column: $table.validFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastRenewalDate => $composableBuilder(
    column: $table.lastRenewalDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderLeadMonths => $composableBuilder(
    column: $table.reminderLeadMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderRepeatMonths => $composableBuilder(
    column: $table.reminderRepeatMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get additionalReminderDaysJson => $composableBuilder(
    column: $table.additionalReminderDaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get afterExpirationDaysJson => $composableBuilder(
    column: $table.afterExpirationDaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextReminderOverride => $composableBuilder(
    column: $table.nextReminderOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customFieldsJson => $composableBuilder(
    column: $table.customFieldsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachmentsJson => $composableBuilder(
    column: $table.attachmentsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DocumentTypesTableOrderingComposer get typeId {
    final $$DocumentTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.documentTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentTypesTableOrderingComposer(
            $db: $db,
            $table: $db.documentTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleDocumentRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleDocumentRecordsTable> {
  $$VehicleDocumentRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get documentNumber => $composableBuilder(
    column: $table.documentNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get issueDate =>
      $composableBuilder(column: $table.issueDate, builder: (column) => column);

  GeneratedColumn<String> get validFrom =>
      $composableBuilder(column: $table.validFrom, builder: (column) => column);

  GeneratedColumn<String> get expirationDate => $composableBuilder(
    column: $table.expirationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastRenewalDate => $composableBuilder(
    column: $table.lastRenewalDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderLeadMonths => $composableBuilder(
    column: $table.reminderLeadMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderRepeatMonths => $composableBuilder(
    column: $table.reminderRepeatMonths,
    builder: (column) => column,
  );

  GeneratedColumn<String> get additionalReminderDaysJson => $composableBuilder(
    column: $table.additionalReminderDaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get afterExpirationDaysJson => $composableBuilder(
    column: $table.afterExpirationDaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextReminderOverride => $composableBuilder(
    column: $table.nextReminderOverride,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get customFieldsJson => $composableBuilder(
    column: $table.customFieldsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attachmentsJson => $composableBuilder(
    column: $table.attachmentsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DocumentTypesTableAnnotationComposer get typeId {
    final $$DocumentTypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.documentTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentTypesTableAnnotationComposer(
            $db: $db,
            $table: $db.documentTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> documentRenewalHistoryRefs<T extends Object>(
    Expression<T> Function($$DocumentRenewalHistoryTableAnnotationComposer a) f,
  ) {
    final $$DocumentRenewalHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.documentRenewalHistory,
          getReferencedColumn: (t) => t.documentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DocumentRenewalHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.documentRenewalHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> documentRemindersRefs<T extends Object>(
    Expression<T> Function($$DocumentRemindersTableAnnotationComposer a) f,
  ) {
    final $$DocumentRemindersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.documentReminders,
          getReferencedColumn: (t) => t.documentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DocumentRemindersTableAnnotationComposer(
                $db: $db,
                $table: $db.documentReminders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehicleDocumentRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleDocumentRecordsTable,
          VehicleDocumentRow,
          $$VehicleDocumentRecordsTableFilterComposer,
          $$VehicleDocumentRecordsTableOrderingComposer,
          $$VehicleDocumentRecordsTableAnnotationComposer,
          $$VehicleDocumentRecordsTableCreateCompanionBuilder,
          $$VehicleDocumentRecordsTableUpdateCompanionBuilder,
          (VehicleDocumentRow, $$VehicleDocumentRecordsTableReferences),
          VehicleDocumentRow,
          PrefetchHooks Function({
            bool vehicleId,
            bool typeId,
            bool documentRenewalHistoryRefs,
            bool documentRemindersRefs,
          })
        > {
  $$VehicleDocumentRecordsTableTableManager(
    _$AppDatabase db,
    $VehicleDocumentRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleDocumentRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$VehicleDocumentRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$VehicleDocumentRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String?> typeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> documentNumber = const Value.absent(),
                Value<String?> issueDate = const Value.absent(),
                Value<String?> validFrom = const Value.absent(),
                Value<String?> expirationDate = const Value.absent(),
                Value<String?> lastRenewalDate = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<int> reminderLeadMonths = const Value.absent(),
                Value<int> reminderRepeatMonths = const Value.absent(),
                Value<String> additionalReminderDaysJson = const Value.absent(),
                Value<String> afterExpirationDaysJson = const Value.absent(),
                Value<String> reminderTime = const Value.absent(),
                Value<String?> nextReminderOverride = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> customFieldsJson = const Value.absent(),
                Value<String> attachmentsJson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleDocumentRecordsCompanion(
                id: id,
                vehicleId: vehicleId,
                typeId: typeId,
                name: name,
                documentNumber: documentNumber,
                issueDate: issueDate,
                validFrom: validFrom,
                expirationDate: expirationDate,
                lastRenewalDate: lastRenewalDate,
                reminderEnabled: reminderEnabled,
                reminderLeadMonths: reminderLeadMonths,
                reminderRepeatMonths: reminderRepeatMonths,
                additionalReminderDaysJson: additionalReminderDaysJson,
                afterExpirationDaysJson: afterExpirationDaysJson,
                reminderTime: reminderTime,
                nextReminderOverride: nextReminderOverride,
                notes: notes,
                customFieldsJson: customFieldsJson,
                attachmentsJson: attachmentsJson,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                Value<String?> typeId = const Value.absent(),
                required String name,
                Value<String?> documentNumber = const Value.absent(),
                Value<String?> issueDate = const Value.absent(),
                Value<String?> validFrom = const Value.absent(),
                Value<String?> expirationDate = const Value.absent(),
                Value<String?> lastRenewalDate = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<int> reminderLeadMonths = const Value.absent(),
                Value<int> reminderRepeatMonths = const Value.absent(),
                Value<String> additionalReminderDaysJson = const Value.absent(),
                Value<String> afterExpirationDaysJson = const Value.absent(),
                Value<String> reminderTime = const Value.absent(),
                Value<String?> nextReminderOverride = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> customFieldsJson = const Value.absent(),
                Value<String> attachmentsJson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleDocumentRecordsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                typeId: typeId,
                name: name,
                documentNumber: documentNumber,
                issueDate: issueDate,
                validFrom: validFrom,
                expirationDate: expirationDate,
                lastRenewalDate: lastRenewalDate,
                reminderEnabled: reminderEnabled,
                reminderLeadMonths: reminderLeadMonths,
                reminderRepeatMonths: reminderRepeatMonths,
                additionalReminderDaysJson: additionalReminderDaysJson,
                afterExpirationDaysJson: afterExpirationDaysJson,
                reminderTime: reminderTime,
                nextReminderOverride: nextReminderOverride,
                notes: notes,
                customFieldsJson: customFieldsJson,
                attachmentsJson: attachmentsJson,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehicleDocumentRecordsTable, VehicleDocumentRow>(
                    table,
                  ),
                  $$VehicleDocumentRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleId = false,
                typeId = false,
                documentRenewalHistoryRefs = false,
                documentRemindersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (documentRenewalHistoryRefs) db.documentRenewalHistory,
                    if (documentRemindersRefs) db.documentReminders,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$VehicleDocumentRecordsTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$VehicleDocumentRecordsTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (typeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.typeId,
                                    referencedTable:
                                        $$VehicleDocumentRecordsTableReferences
                                            ._typeIdTable(db),
                                    referencedColumn:
                                        $$VehicleDocumentRecordsTableReferences
                                            ._typeIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (documentRenewalHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleDocumentRow,
                          $VehicleDocumentRecordsTable,
                          DocumentRenewalHistoryRow,
                          $DocumentRenewalHistoryTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$VehicleDocumentRecordsTableReferences
                                  ._documentRenewalHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehicleDocumentRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).documentRenewalHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                      if (documentRemindersRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleDocumentRow,
                          $VehicleDocumentRecordsTable,
                          DocumentReminderRow,
                          $DocumentRemindersTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$VehicleDocumentRecordsTableReferences
                                  ._documentRemindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehicleDocumentRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).documentRemindersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'document_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehicleDocumentRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleDocumentRecordsTable,
      VehicleDocumentRow,
      $$VehicleDocumentRecordsTableFilterComposer,
      $$VehicleDocumentRecordsTableOrderingComposer,
      $$VehicleDocumentRecordsTableAnnotationComposer,
      $$VehicleDocumentRecordsTableCreateCompanionBuilder,
      $$VehicleDocumentRecordsTableUpdateCompanionBuilder,
      (VehicleDocumentRow, $$VehicleDocumentRecordsTableReferences),
      VehicleDocumentRow,
      PrefetchHooks Function({
        bool vehicleId,
        bool typeId,
        bool documentRenewalHistoryRefs,
        bool documentRemindersRefs,
      })
    >;
typedef $$DocumentRenewalHistoryTableCreateCompanionBuilder =
    DocumentRenewalHistoryCompanion Function({
      required String id,
      required String documentId,
      required String renewalDate,
      Value<String?> previousExpirationDate,
      required String newExpirationDate,
      Value<String?> note,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$DocumentRenewalHistoryTableUpdateCompanionBuilder =
    DocumentRenewalHistoryCompanion Function({
      Value<String> id,
      Value<String> documentId,
      Value<String> renewalDate,
      Value<String?> previousExpirationDate,
      Value<String> newExpirationDate,
      Value<String?> note,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$DocumentRenewalHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DocumentRenewalHistoryTable,
          DocumentRenewalHistoryRow
        > {
  $$DocumentRenewalHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehicleDocumentRecordsTable _documentIdTable(_$AppDatabase db) =>
      db.vehicleDocumentRecords.createAlias(
        'document_renewal_history__document_id__vehicle_document_records__id',
      );

  $$VehicleDocumentRecordsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<String>('document_id')!;

    final manager = $$VehicleDocumentRecordsTableTableManager(
      $_db,
      $_db.vehicleDocumentRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DocumentRenewalHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentRenewalHistoryTable> {
  $$DocumentRenewalHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get renewalDate => $composableBuilder(
    column: $table.renewalDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousExpirationDate => $composableBuilder(
    column: $table.previousExpirationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newExpirationDate => $composableBuilder(
    column: $table.newExpirationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$VehicleDocumentRecordsTableFilterComposer get documentId {
    final $$VehicleDocumentRecordsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableFilterComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DocumentRenewalHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentRenewalHistoryTable> {
  $$DocumentRenewalHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get renewalDate => $composableBuilder(
    column: $table.renewalDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousExpirationDate => $composableBuilder(
    column: $table.previousExpirationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newExpirationDate => $composableBuilder(
    column: $table.newExpirationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehicleDocumentRecordsTableOrderingComposer get documentId {
    final $$VehicleDocumentRecordsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableOrderingComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DocumentRenewalHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentRenewalHistoryTable> {
  $$DocumentRenewalHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get renewalDate => $composableBuilder(
    column: $table.renewalDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get previousExpirationDate => $composableBuilder(
    column: $table.previousExpirationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get newExpirationDate => $composableBuilder(
    column: $table.newExpirationDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$VehicleDocumentRecordsTableAnnotationComposer get documentId {
    final $$VehicleDocumentRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DocumentRenewalHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentRenewalHistoryTable,
          DocumentRenewalHistoryRow,
          $$DocumentRenewalHistoryTableFilterComposer,
          $$DocumentRenewalHistoryTableOrderingComposer,
          $$DocumentRenewalHistoryTableAnnotationComposer,
          $$DocumentRenewalHistoryTableCreateCompanionBuilder,
          $$DocumentRenewalHistoryTableUpdateCompanionBuilder,
          (DocumentRenewalHistoryRow, $$DocumentRenewalHistoryTableReferences),
          DocumentRenewalHistoryRow,
          PrefetchHooks Function({bool documentId})
        > {
  $$DocumentRenewalHistoryTableTableManager(
    _$AppDatabase db,
    $DocumentRenewalHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentRenewalHistoryTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DocumentRenewalHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DocumentRenewalHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> documentId = const Value.absent(),
                Value<String> renewalDate = const Value.absent(),
                Value<String?> previousExpirationDate = const Value.absent(),
                Value<String> newExpirationDate = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentRenewalHistoryCompanion(
                id: id,
                documentId: documentId,
                renewalDate: renewalDate,
                previousExpirationDate: previousExpirationDate,
                newExpirationDate: newExpirationDate,
                note: note,
                createdAt: createdAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String documentId,
                required String renewalDate,
                Value<String?> previousExpirationDate = const Value.absent(),
                required String newExpirationDate,
                Value<String?> note = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentRenewalHistoryCompanion.insert(
                id: id,
                documentId: documentId,
                renewalDate: renewalDate,
                previousExpirationDate: previousExpirationDate,
                newExpirationDate: newExpirationDate,
                note: note,
                createdAt: createdAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DocumentRenewalHistoryTable,
                    DocumentRenewalHistoryRow
                  >(table),
                  $$DocumentRenewalHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({documentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (documentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.documentId,
                                referencedTable:
                                    $$DocumentRenewalHistoryTableReferences
                                        ._documentIdTable(db),
                                referencedColumn:
                                    $$DocumentRenewalHistoryTableReferences
                                        ._documentIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DocumentRenewalHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentRenewalHistoryTable,
      DocumentRenewalHistoryRow,
      $$DocumentRenewalHistoryTableFilterComposer,
      $$DocumentRenewalHistoryTableOrderingComposer,
      $$DocumentRenewalHistoryTableAnnotationComposer,
      $$DocumentRenewalHistoryTableCreateCompanionBuilder,
      $$DocumentRenewalHistoryTableUpdateCompanionBuilder,
      (DocumentRenewalHistoryRow, $$DocumentRenewalHistoryTableReferences),
      DocumentRenewalHistoryRow,
      PrefetchHooks Function({bool documentId})
    >;
typedef $$DocumentRemindersTableCreateCompanionBuilder =
    DocumentRemindersCompanion Function({
      required String id,
      required String documentId,
      required String dueDate,
      required String kind,
      required int notificationId,
      Value<DateTime?> createdAt,
      Value<int> rowid,
    });
typedef $$DocumentRemindersTableUpdateCompanionBuilder =
    DocumentRemindersCompanion Function({
      Value<String> id,
      Value<String> documentId,
      Value<String> dueDate,
      Value<String> kind,
      Value<int> notificationId,
      Value<DateTime?> createdAt,
      Value<int> rowid,
    });

final class $$DocumentRemindersTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DocumentRemindersTable,
          DocumentReminderRow
        > {
  $$DocumentRemindersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehicleDocumentRecordsTable _documentIdTable(_$AppDatabase db) =>
      db.vehicleDocumentRecords.createAlias(
        'document_reminders__document_id__vehicle_document_records__id',
      );

  $$VehicleDocumentRecordsTableProcessedTableManager get documentId {
    final $_column = $_itemColumn<String>('document_id')!;

    final manager = $$VehicleDocumentRecordsTableTableManager(
      $_db,
      $_db.vehicleDocumentRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_documentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DocumentRemindersTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentRemindersTable> {
  $$DocumentRemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehicleDocumentRecordsTableFilterComposer get documentId {
    final $$VehicleDocumentRecordsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableFilterComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DocumentRemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentRemindersTable> {
  $$DocumentRemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehicleDocumentRecordsTableOrderingComposer get documentId {
    final $$VehicleDocumentRecordsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableOrderingComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DocumentRemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentRemindersTable> {
  $$DocumentRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VehicleDocumentRecordsTableAnnotationComposer get documentId {
    final $$VehicleDocumentRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.documentId,
          referencedTable: $db.vehicleDocumentRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleDocumentRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleDocumentRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DocumentRemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentRemindersTable,
          DocumentReminderRow,
          $$DocumentRemindersTableFilterComposer,
          $$DocumentRemindersTableOrderingComposer,
          $$DocumentRemindersTableAnnotationComposer,
          $$DocumentRemindersTableCreateCompanionBuilder,
          $$DocumentRemindersTableUpdateCompanionBuilder,
          (DocumentReminderRow, $$DocumentRemindersTableReferences),
          DocumentReminderRow,
          PrefetchHooks Function({bool documentId})
        > {
  $$DocumentRemindersTableTableManager(
    _$AppDatabase db,
    $DocumentRemindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentRemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentRemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentRemindersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> documentId = const Value.absent(),
                Value<String> dueDate = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> notificationId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentRemindersCompanion(
                id: id,
                documentId: documentId,
                dueDate: dueDate,
                kind: kind,
                notificationId: notificationId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String documentId,
                required String dueDate,
                required String kind,
                required int notificationId,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentRemindersCompanion.insert(
                id: id,
                documentId: documentId,
                dueDate: dueDate,
                kind: kind,
                notificationId: notificationId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentRemindersTable, DocumentReminderRow>(
                    table,
                  ),
                  $$DocumentRemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({documentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (documentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.documentId,
                                referencedTable:
                                    $$DocumentRemindersTableReferences
                                        ._documentIdTable(db),
                                referencedColumn:
                                    $$DocumentRemindersTableReferences
                                        ._documentIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DocumentRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentRemindersTable,
      DocumentReminderRow,
      $$DocumentRemindersTableFilterComposer,
      $$DocumentRemindersTableOrderingComposer,
      $$DocumentRemindersTableAnnotationComposer,
      $$DocumentRemindersTableCreateCompanionBuilder,
      $$DocumentRemindersTableUpdateCompanionBuilder,
      (DocumentReminderRow, $$DocumentRemindersTableReferences),
      DocumentReminderRow,
      PrefetchHooks Function({bool documentId})
    >;
typedef $$ComponentCatalogTableCreateCompanionBuilder =
    ComponentCatalogCompanion Function({
      required String id,
      required String name,
      required String category,
      Value<String?> description,
      Value<String> iconKey,
      Value<String?> imagePath,
      Value<int?> defaultIntervalKm,
      Value<int?> defaultIntervalMonths,
      Value<bool> isCustom,
      Value<bool> isActive,
      Value<String?> ownerVehicleId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ComponentCatalogTableUpdateCompanionBuilder =
    ComponentCatalogCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> category,
      Value<String?> description,
      Value<String> iconKey,
      Value<String?> imagePath,
      Value<int?> defaultIntervalKm,
      Value<int?> defaultIntervalMonths,
      Value<bool> isCustom,
      Value<bool> isActive,
      Value<String?> ownerVehicleId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$ComponentCatalogTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ComponentCatalogTable,
          ComponentCatalogRow
        > {
  $$ComponentCatalogTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _ownerVehicleIdTable(_$AppDatabase db) => db.vehicles
      .createAlias('component_catalog__owner_vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager? get ownerVehicleId {
    final $_column = $_itemColumn<String>('owner_vehicle_id');
    if ($_column == null) return null;
    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ownerVehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ComponentCompatibilitiesTable,
    List<ComponentCompatibilityRow>
  >
  _componentCompatibilitiesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.componentCompatibilities,
        aliasName:
            'component_catalog__id__component_compatibilities__component_id',
      );

  $$ComponentCompatibilitiesTableProcessedTableManager
  get componentCompatibilitiesRefs {
    final manager = $$ComponentCompatibilitiesTableTableManager(
      $_db,
      $_db.componentCompatibilities,
    ).filter((f) => f.componentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _componentCompatibilitiesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VehicleComponentsTable, List<VehicleComponentRow>>
  _vehicleComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vehicleComponents,
        aliasName: 'component_catalog__id__vehicle_components__catalog_id',
      );

  $$VehicleComponentsTableProcessedTableManager get vehicleComponentsRefs {
    final manager = $$VehicleComponentsTableTableManager(
      $_db,
      $_db.vehicleComponents,
    ).filter((f) => f.catalogId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vehicleComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ComponentCatalogTableFilterComposer
    extends Composer<_$AppDatabase, $ComponentCatalogTable> {
  $$ComponentCatalogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultIntervalKm => $composableBuilder(
    column: $table.defaultIntervalKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultIntervalMonths => $composableBuilder(
    column: $table.defaultIntervalMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get ownerVehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerVehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> componentCompatibilitiesRefs(
    Expression<bool> Function($$ComponentCompatibilitiesTableFilterComposer f)
    f,
  ) {
    final $$ComponentCompatibilitiesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.componentCompatibilities,
          getReferencedColumn: (t) => t.componentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComponentCompatibilitiesTableFilterComposer(
                $db: $db,
                $table: $db.componentCompatibilities,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> vehicleComponentsRefs(
    Expression<bool> Function($$VehicleComponentsTableFilterComposer f) f,
  ) {
    final $$VehicleComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicleComponents,
      getReferencedColumn: (t) => t.catalogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleComponentsTableFilterComposer(
            $db: $db,
            $table: $db.vehicleComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComponentCatalogTableOrderingComposer
    extends Composer<_$AppDatabase, $ComponentCatalogTable> {
  $$ComponentCatalogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultIntervalKm => $composableBuilder(
    column: $table.defaultIntervalKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultIntervalMonths => $composableBuilder(
    column: $table.defaultIntervalMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get ownerVehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerVehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComponentCatalogTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComponentCatalogTable> {
  $$ComponentCatalogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<int> get defaultIntervalKm => $composableBuilder(
    column: $table.defaultIntervalKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultIntervalMonths => $composableBuilder(
    column: $table.defaultIntervalMonths,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get ownerVehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerVehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> componentCompatibilitiesRefs<T extends Object>(
    Expression<T> Function($$ComponentCompatibilitiesTableAnnotationComposer a)
    f,
  ) {
    final $$ComponentCompatibilitiesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.componentCompatibilities,
          getReferencedColumn: (t) => t.componentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComponentCompatibilitiesTableAnnotationComposer(
                $db: $db,
                $table: $db.componentCompatibilities,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> vehicleComponentsRefs<T extends Object>(
    Expression<T> Function($$VehicleComponentsTableAnnotationComposer a) f,
  ) {
    final $$VehicleComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vehicleComponents,
          getReferencedColumn: (t) => t.catalogId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ComponentCatalogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComponentCatalogTable,
          ComponentCatalogRow,
          $$ComponentCatalogTableFilterComposer,
          $$ComponentCatalogTableOrderingComposer,
          $$ComponentCatalogTableAnnotationComposer,
          $$ComponentCatalogTableCreateCompanionBuilder,
          $$ComponentCatalogTableUpdateCompanionBuilder,
          (ComponentCatalogRow, $$ComponentCatalogTableReferences),
          ComponentCatalogRow,
          PrefetchHooks Function({
            bool ownerVehicleId,
            bool componentCompatibilitiesRefs,
            bool vehicleComponentsRefs,
          })
        > {
  $$ComponentCatalogTableTableManager(
    _$AppDatabase db,
    $ComponentCatalogTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComponentCatalogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComponentCatalogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComponentCatalogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int?> defaultIntervalKm = const Value.absent(),
                Value<int?> defaultIntervalMonths = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> ownerVehicleId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComponentCatalogCompanion(
                id: id,
                name: name,
                category: category,
                description: description,
                iconKey: iconKey,
                imagePath: imagePath,
                defaultIntervalKm: defaultIntervalKm,
                defaultIntervalMonths: defaultIntervalMonths,
                isCustom: isCustom,
                isActive: isActive,
                ownerVehicleId: ownerVehicleId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String category,
                Value<String?> description = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int?> defaultIntervalKm = const Value.absent(),
                Value<int?> defaultIntervalMonths = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> ownerVehicleId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComponentCatalogCompanion.insert(
                id: id,
                name: name,
                category: category,
                description: description,
                iconKey: iconKey,
                imagePath: imagePath,
                defaultIntervalKm: defaultIntervalKm,
                defaultIntervalMonths: defaultIntervalMonths,
                isCustom: isCustom,
                isActive: isActive,
                ownerVehicleId: ownerVehicleId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ComponentCatalogTable, ComponentCatalogRow>(
                    table,
                  ),
                  $$ComponentCatalogTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                ownerVehicleId = false,
                componentCompatibilitiesRefs = false,
                vehicleComponentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (componentCompatibilitiesRefs)
                      db.componentCompatibilities,
                    if (vehicleComponentsRefs) db.vehicleComponents,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (ownerVehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.ownerVehicleId,
                                    referencedTable:
                                        $$ComponentCatalogTableReferences
                                            ._ownerVehicleIdTable(db),
                                    referencedColumn:
                                        $$ComponentCatalogTableReferences
                                            ._ownerVehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (componentCompatibilitiesRefs)
                        await $_getPrefetchedDataByColumns<
                          ComponentCatalogRow,
                          $ComponentCatalogTable,
                          ComponentCompatibilityRow,
                          $ComponentCompatibilitiesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ComponentCatalogTableReferences
                              ._componentCompatibilitiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ComponentCatalogTableReferences(
                                db,
                                table,
                                p0,
                              ).componentCompatibilitiesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'component_id',
                          typedResults: items,
                        ),
                      if (vehicleComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          ComponentCatalogRow,
                          $ComponentCatalogTable,
                          VehicleComponentRow,
                          $VehicleComponentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ComponentCatalogTableReferences
                              ._vehicleComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ComponentCatalogTableReferences(
                                db,
                                table,
                                p0,
                              ).vehicleComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'catalog_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ComponentCatalogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComponentCatalogTable,
      ComponentCatalogRow,
      $$ComponentCatalogTableFilterComposer,
      $$ComponentCatalogTableOrderingComposer,
      $$ComponentCatalogTableAnnotationComposer,
      $$ComponentCatalogTableCreateCompanionBuilder,
      $$ComponentCatalogTableUpdateCompanionBuilder,
      (ComponentCatalogRow, $$ComponentCatalogTableReferences),
      ComponentCatalogRow,
      PrefetchHooks Function({
        bool ownerVehicleId,
        bool componentCompatibilitiesRefs,
        bool vehicleComponentsRefs,
      })
    >;
typedef $$ComponentCompatibilitiesTableCreateCompanionBuilder =
    ComponentCompatibilitiesCompanion Function({
      required String id,
      required String componentId,
      Value<String> vehicleTypesJson,
      Value<String> transmissionTypesJson,
      Value<String> modelKeywordsJson,
      Value<String> excludeModelKeywordsJson,
      Value<bool> requiresLiquidCooling,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> rowid,
    });
typedef $$ComponentCompatibilitiesTableUpdateCompanionBuilder =
    ComponentCompatibilitiesCompanion Function({
      Value<String> id,
      Value<String> componentId,
      Value<String> vehicleTypesJson,
      Value<String> transmissionTypesJson,
      Value<String> modelKeywordsJson,
      Value<String> excludeModelKeywordsJson,
      Value<bool> requiresLiquidCooling,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<int> rowid,
    });

final class $$ComponentCompatibilitiesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ComponentCompatibilitiesTable,
          ComponentCompatibilityRow
        > {
  $$ComponentCompatibilitiesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ComponentCatalogTable _componentIdTable(_$AppDatabase db) =>
      db.componentCatalog.createAlias(
        'component_compatibilities__component_id__component_catalog__id',
      );

  $$ComponentCatalogTableProcessedTableManager get componentId {
    final $_column = $_itemColumn<String>('component_id')!;

    final manager = $$ComponentCatalogTableTableManager(
      $_db,
      $_db.componentCatalog,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_componentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ComponentCompatibilitiesTableFilterComposer
    extends Composer<_$AppDatabase, $ComponentCompatibilitiesTable> {
  $$ComponentCompatibilitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleTypesJson => $composableBuilder(
    column: $table.vehicleTypesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transmissionTypesJson => $composableBuilder(
    column: $table.transmissionTypesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelKeywordsJson => $composableBuilder(
    column: $table.modelKeywordsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get excludeModelKeywordsJson => $composableBuilder(
    column: $table.excludeModelKeywordsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiresLiquidCooling => $composableBuilder(
    column: $table.requiresLiquidCooling,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ComponentCatalogTableFilterComposer get componentId {
    final $$ComponentCatalogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableFilterComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComponentCompatibilitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $ComponentCompatibilitiesTable> {
  $$ComponentCompatibilitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleTypesJson => $composableBuilder(
    column: $table.vehicleTypesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transmissionTypesJson => $composableBuilder(
    column: $table.transmissionTypesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelKeywordsJson => $composableBuilder(
    column: $table.modelKeywordsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get excludeModelKeywordsJson => $composableBuilder(
    column: $table.excludeModelKeywordsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiresLiquidCooling => $composableBuilder(
    column: $table.requiresLiquidCooling,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ComponentCatalogTableOrderingComposer get componentId {
    final $$ComponentCatalogTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableOrderingComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComponentCompatibilitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComponentCompatibilitiesTable> {
  $$ComponentCompatibilitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get vehicleTypesJson => $composableBuilder(
    column: $table.vehicleTypesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transmissionTypesJson => $composableBuilder(
    column: $table.transmissionTypesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modelKeywordsJson => $composableBuilder(
    column: $table.modelKeywordsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get excludeModelKeywordsJson => $composableBuilder(
    column: $table.excludeModelKeywordsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get requiresLiquidCooling => $composableBuilder(
    column: $table.requiresLiquidCooling,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ComponentCatalogTableAnnotationComposer get componentId {
    final $$ComponentCatalogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableAnnotationComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComponentCompatibilitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComponentCompatibilitiesTable,
          ComponentCompatibilityRow,
          $$ComponentCompatibilitiesTableFilterComposer,
          $$ComponentCompatibilitiesTableOrderingComposer,
          $$ComponentCompatibilitiesTableAnnotationComposer,
          $$ComponentCompatibilitiesTableCreateCompanionBuilder,
          $$ComponentCompatibilitiesTableUpdateCompanionBuilder,
          (
            ComponentCompatibilityRow,
            $$ComponentCompatibilitiesTableReferences,
          ),
          ComponentCompatibilityRow,
          PrefetchHooks Function({bool componentId})
        > {
  $$ComponentCompatibilitiesTableTableManager(
    _$AppDatabase db,
    $ComponentCompatibilitiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComponentCompatibilitiesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ComponentCompatibilitiesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ComponentCompatibilitiesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> componentId = const Value.absent(),
                Value<String> vehicleTypesJson = const Value.absent(),
                Value<String> transmissionTypesJson = const Value.absent(),
                Value<String> modelKeywordsJson = const Value.absent(),
                Value<String> excludeModelKeywordsJson = const Value.absent(),
                Value<bool> requiresLiquidCooling = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComponentCompatibilitiesCompanion(
                id: id,
                componentId: componentId,
                vehicleTypesJson: vehicleTypesJson,
                transmissionTypesJson: transmissionTypesJson,
                modelKeywordsJson: modelKeywordsJson,
                excludeModelKeywordsJson: excludeModelKeywordsJson,
                requiresLiquidCooling: requiresLiquidCooling,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String componentId,
                Value<String> vehicleTypesJson = const Value.absent(),
                Value<String> transmissionTypesJson = const Value.absent(),
                Value<String> modelKeywordsJson = const Value.absent(),
                Value<String> excludeModelKeywordsJson = const Value.absent(),
                Value<bool> requiresLiquidCooling = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComponentCompatibilitiesCompanion.insert(
                id: id,
                componentId: componentId,
                vehicleTypesJson: vehicleTypesJson,
                transmissionTypesJson: transmissionTypesJson,
                modelKeywordsJson: modelKeywordsJson,
                excludeModelKeywordsJson: excludeModelKeywordsJson,
                requiresLiquidCooling: requiresLiquidCooling,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ComponentCompatibilitiesTable,
                    ComponentCompatibilityRow
                  >(table),
                  $$ComponentCompatibilitiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({componentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (componentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.componentId,
                                referencedTable:
                                    $$ComponentCompatibilitiesTableReferences
                                        ._componentIdTable(db),
                                referencedColumn:
                                    $$ComponentCompatibilitiesTableReferences
                                        ._componentIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ComponentCompatibilitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComponentCompatibilitiesTable,
      ComponentCompatibilityRow,
      $$ComponentCompatibilitiesTableFilterComposer,
      $$ComponentCompatibilitiesTableOrderingComposer,
      $$ComponentCompatibilitiesTableAnnotationComposer,
      $$ComponentCompatibilitiesTableCreateCompanionBuilder,
      $$ComponentCompatibilitiesTableUpdateCompanionBuilder,
      (ComponentCompatibilityRow, $$ComponentCompatibilitiesTableReferences),
      ComponentCompatibilityRow,
      PrefetchHooks Function({bool componentId})
    >;
typedef $$VehicleComponentsTableCreateCompanionBuilder =
    VehicleComponentsCompanion Function({
      required String id,
      required String vehicleId,
      Value<String?> catalogId,
      required String name,
      required String category,
      Value<String> iconKey,
      Value<String?> imagePath,
      Value<String?> brand,
      Value<String?> model,
      Value<String?> partNumber,
      Value<String?> installationDate,
      Value<int?> installationOdometer,
      Value<String> condition,
      Value<int?> replacementIntervalKm,
      Value<int?> replacementIntervalMonths,
      Value<double?> purchasePrice,
      Value<String?> supplier,
      Value<String?> notes,
      Value<bool> isActive,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$VehicleComponentsTableUpdateCompanionBuilder =
    VehicleComponentsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String?> catalogId,
      Value<String> name,
      Value<String> category,
      Value<String> iconKey,
      Value<String?> imagePath,
      Value<String?> brand,
      Value<String?> model,
      Value<String?> partNumber,
      Value<String?> installationDate,
      Value<int?> installationOdometer,
      Value<String> condition,
      Value<int?> replacementIntervalKm,
      Value<int?> replacementIntervalMonths,
      Value<double?> purchasePrice,
      Value<String?> supplier,
      Value<String?> notes,
      Value<bool> isActive,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<String> syncStatus,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$VehicleComponentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VehicleComponentsTable,
          VehicleComponentRow
        > {
  $$VehicleComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('vehicle_components__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ComponentCatalogTable _catalogIdTable(_$AppDatabase db) => db
      .componentCatalog
      .createAlias('vehicle_components__catalog_id__component_catalog__id');

  $$ComponentCatalogTableProcessedTableManager? get catalogId {
    final $_column = $_itemColumn<String>('catalog_id');
    if ($_column == null) return null;
    final manager = $$ComponentCatalogTableTableManager(
      $_db,
      $_db.componentCatalog,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catalogIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ComponentReplacementHistoryTable,
    List<ComponentReplacementHistoryRow>
  >
  _componentReplacementHistoryRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.componentReplacementHistory,
    aliasName:
        'vehicle_components__id__component_replacement_history__component_id',
  );

  $$ComponentReplacementHistoryTableProcessedTableManager
  get componentReplacementHistoryRefs {
    final manager = $$ComponentReplacementHistoryTableTableManager(
      $_db,
      $_db.componentReplacementHistory,
    ).filter((f) => f.componentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _componentReplacementHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehicleComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleComponentsTable> {
  $$VehicleComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get installationDate => $composableBuilder(
    column: $table.installationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installationOdometer => $composableBuilder(
    column: $table.installationOdometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replacementIntervalKm => $composableBuilder(
    column: $table.replacementIntervalKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replacementIntervalMonths => $composableBuilder(
    column: $table.replacementIntervalMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplier => $composableBuilder(
    column: $table.supplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComponentCatalogTableFilterComposer get catalogId {
    final $$ComponentCatalogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogId,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableFilterComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> componentReplacementHistoryRefs(
    Expression<bool> Function(
      $$ComponentReplacementHistoryTableFilterComposer f,
    )
    f,
  ) {
    final $$ComponentReplacementHistoryTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.componentReplacementHistory,
          getReferencedColumn: (t) => t.componentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComponentReplacementHistoryTableFilterComposer(
                $db: $db,
                $table: $db.componentReplacementHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehicleComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleComponentsTable> {
  $$VehicleComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get installationDate => $composableBuilder(
    column: $table.installationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installationOdometer => $composableBuilder(
    column: $table.installationOdometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replacementIntervalKm => $composableBuilder(
    column: $table.replacementIntervalKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replacementIntervalMonths => $composableBuilder(
    column: $table.replacementIntervalMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplier => $composableBuilder(
    column: $table.supplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComponentCatalogTableOrderingComposer get catalogId {
    final $$ComponentCatalogTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogId,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableOrderingComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehicleComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleComponentsTable> {
  $$VehicleComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get installationDate => $composableBuilder(
    column: $table.installationDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get installationOdometer => $composableBuilder(
    column: $table.installationOdometer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<int> get replacementIntervalKm => $composableBuilder(
    column: $table.replacementIntervalKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get replacementIntervalMonths => $composableBuilder(
    column: $table.replacementIntervalMonths,
    builder: (column) => column,
  );

  GeneratedColumn<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supplier =>
      $composableBuilder(column: $table.supplier, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ComponentCatalogTableAnnotationComposer get catalogId {
    final $$ComponentCatalogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogId,
      referencedTable: $db.componentCatalog,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComponentCatalogTableAnnotationComposer(
            $db: $db,
            $table: $db.componentCatalog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> componentReplacementHistoryRefs<T extends Object>(
    Expression<T> Function(
      $$ComponentReplacementHistoryTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ComponentReplacementHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.componentReplacementHistory,
          getReferencedColumn: (t) => t.componentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ComponentReplacementHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.componentReplacementHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehicleComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleComponentsTable,
          VehicleComponentRow,
          $$VehicleComponentsTableFilterComposer,
          $$VehicleComponentsTableOrderingComposer,
          $$VehicleComponentsTableAnnotationComposer,
          $$VehicleComponentsTableCreateCompanionBuilder,
          $$VehicleComponentsTableUpdateCompanionBuilder,
          (VehicleComponentRow, $$VehicleComponentsTableReferences),
          VehicleComponentRow,
          PrefetchHooks Function({
            bool vehicleId,
            bool catalogId,
            bool componentReplacementHistoryRefs,
          })
        > {
  $$VehicleComponentsTableTableManager(
    _$AppDatabase db,
    $VehicleComponentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleComponentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleComponentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleComponentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String?> catalogId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> partNumber = const Value.absent(),
                Value<String?> installationDate = const Value.absent(),
                Value<int?> installationOdometer = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int?> replacementIntervalKm = const Value.absent(),
                Value<int?> replacementIntervalMonths = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<String?> supplier = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleComponentsCompanion(
                id: id,
                vehicleId: vehicleId,
                catalogId: catalogId,
                name: name,
                category: category,
                iconKey: iconKey,
                imagePath: imagePath,
                brand: brand,
                model: model,
                partNumber: partNumber,
                installationDate: installationDate,
                installationOdometer: installationOdometer,
                condition: condition,
                replacementIntervalKm: replacementIntervalKm,
                replacementIntervalMonths: replacementIntervalMonths,
                purchasePrice: purchasePrice,
                supplier: supplier,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                Value<String?> catalogId = const Value.absent(),
                required String name,
                required String category,
                Value<String> iconKey = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> partNumber = const Value.absent(),
                Value<String?> installationDate = const Value.absent(),
                Value<int?> installationOdometer = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int?> replacementIntervalKm = const Value.absent(),
                Value<int?> replacementIntervalMonths = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<String?> supplier = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleComponentsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                catalogId: catalogId,
                name: name,
                category: category,
                iconKey: iconKey,
                imagePath: imagePath,
                brand: brand,
                model: model,
                partNumber: partNumber,
                installationDate: installationDate,
                installationOdometer: installationOdometer,
                condition: condition,
                replacementIntervalKm: replacementIntervalKm,
                replacementIntervalMonths: replacementIntervalMonths,
                purchasePrice: purchasePrice,
                supplier: supplier,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehicleComponentsTable, VehicleComponentRow>(
                    table,
                  ),
                  $$VehicleComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleId = false,
                catalogId = false,
                componentReplacementHistoryRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (componentReplacementHistoryRefs)
                      db.componentReplacementHistory,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$VehicleComponentsTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$VehicleComponentsTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (catalogId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.catalogId,
                                    referencedTable:
                                        $$VehicleComponentsTableReferences
                                            ._catalogIdTable(db),
                                    referencedColumn:
                                        $$VehicleComponentsTableReferences
                                            ._catalogIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (componentReplacementHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleComponentRow,
                          $VehicleComponentsTable,
                          ComponentReplacementHistoryRow,
                          $ComponentReplacementHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehicleComponentsTableReferences
                              ._componentReplacementHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehicleComponentsTableReferences(
                                db,
                                table,
                                p0,
                              ).componentReplacementHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'component_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehicleComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleComponentsTable,
      VehicleComponentRow,
      $$VehicleComponentsTableFilterComposer,
      $$VehicleComponentsTableOrderingComposer,
      $$VehicleComponentsTableAnnotationComposer,
      $$VehicleComponentsTableCreateCompanionBuilder,
      $$VehicleComponentsTableUpdateCompanionBuilder,
      (VehicleComponentRow, $$VehicleComponentsTableReferences),
      VehicleComponentRow,
      PrefetchHooks Function({
        bool vehicleId,
        bool catalogId,
        bool componentReplacementHistoryRefs,
      })
    >;
typedef $$ComponentReplacementHistoryTableCreateCompanionBuilder =
    ComponentReplacementHistoryCompanion Function({
      required String id,
      required String componentId,
      required String previousComponent,
      required String replacementDate,
      Value<int?> odometerAtReplacement,
      Value<double?> cost,
      Value<String?> brand,
      Value<String?> model,
      Value<String?> partNumber,
      Value<String?> supplier,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });
typedef $$ComponentReplacementHistoryTableUpdateCompanionBuilder =
    ComponentReplacementHistoryCompanion Function({
      Value<String> id,
      Value<String> componentId,
      Value<String> previousComponent,
      Value<String> replacementDate,
      Value<int?> odometerAtReplacement,
      Value<double?> cost,
      Value<String?> brand,
      Value<String?> model,
      Value<String?> partNumber,
      Value<String?> supplier,
      Value<String?> notes,
      Value<DateTime?> createdAt,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$ComponentReplacementHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ComponentReplacementHistoryTable,
          ComponentReplacementHistoryRow
        > {
  $$ComponentReplacementHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehicleComponentsTable _componentIdTable(_$AppDatabase db) =>
      db.vehicleComponents.createAlias(
        'component_replacement_history__component_id__vehicle_components__id',
      );

  $$VehicleComponentsTableProcessedTableManager get componentId {
    final $_column = $_itemColumn<String>('component_id')!;

    final manager = $$VehicleComponentsTableTableManager(
      $_db,
      $_db.vehicleComponents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_componentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ComponentReplacementHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ComponentReplacementHistoryTable> {
  $$ComponentReplacementHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousComponent => $composableBuilder(
    column: $table.previousComponent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get replacementDate => $composableBuilder(
    column: $table.replacementDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerAtReplacement => $composableBuilder(
    column: $table.odometerAtReplacement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplier => $composableBuilder(
    column: $table.supplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$VehicleComponentsTableFilterComposer get componentId {
    final $$VehicleComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.vehicleComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleComponentsTableFilterComposer(
            $db: $db,
            $table: $db.vehicleComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComponentReplacementHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ComponentReplacementHistoryTable> {
  $$ComponentReplacementHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousComponent => $composableBuilder(
    column: $table.previousComponent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get replacementDate => $composableBuilder(
    column: $table.replacementDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerAtReplacement => $composableBuilder(
    column: $table.odometerAtReplacement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplier => $composableBuilder(
    column: $table.supplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehicleComponentsTableOrderingComposer get componentId {
    final $$VehicleComponentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.vehicleComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleComponentsTableOrderingComposer(
            $db: $db,
            $table: $db.vehicleComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComponentReplacementHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComponentReplacementHistoryTable> {
  $$ComponentReplacementHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get previousComponent => $composableBuilder(
    column: $table.previousComponent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get replacementDate => $composableBuilder(
    column: $table.replacementDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerAtReplacement => $composableBuilder(
    column: $table.odometerAtReplacement,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supplier =>
      $composableBuilder(column: $table.supplier, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  $$VehicleComponentsTableAnnotationComposer get componentId {
    final $$VehicleComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.componentId,
          referencedTable: $db.vehicleComponents,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VehicleComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.vehicleComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ComponentReplacementHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComponentReplacementHistoryTable,
          ComponentReplacementHistoryRow,
          $$ComponentReplacementHistoryTableFilterComposer,
          $$ComponentReplacementHistoryTableOrderingComposer,
          $$ComponentReplacementHistoryTableAnnotationComposer,
          $$ComponentReplacementHistoryTableCreateCompanionBuilder,
          $$ComponentReplacementHistoryTableUpdateCompanionBuilder,
          (
            ComponentReplacementHistoryRow,
            $$ComponentReplacementHistoryTableReferences,
          ),
          ComponentReplacementHistoryRow,
          PrefetchHooks Function({bool componentId})
        > {
  $$ComponentReplacementHistoryTableTableManager(
    _$AppDatabase db,
    $ComponentReplacementHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComponentReplacementHistoryTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ComponentReplacementHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ComponentReplacementHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> componentId = const Value.absent(),
                Value<String> previousComponent = const Value.absent(),
                Value<String> replacementDate = const Value.absent(),
                Value<int?> odometerAtReplacement = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> partNumber = const Value.absent(),
                Value<String?> supplier = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComponentReplacementHistoryCompanion(
                id: id,
                componentId: componentId,
                previousComponent: previousComponent,
                replacementDate: replacementDate,
                odometerAtReplacement: odometerAtReplacement,
                cost: cost,
                brand: brand,
                model: model,
                partNumber: partNumber,
                supplier: supplier,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String componentId,
                required String previousComponent,
                required String replacementDate,
                Value<int?> odometerAtReplacement = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> partNumber = const Value.absent(),
                Value<String?> supplier = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ComponentReplacementHistoryCompanion.insert(
                id: id,
                componentId: componentId,
                previousComponent: previousComponent,
                replacementDate: replacementDate,
                odometerAtReplacement: odometerAtReplacement,
                cost: cost,
                brand: brand,
                model: model,
                partNumber: partNumber,
                supplier: supplier,
                notes: notes,
                createdAt: createdAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ComponentReplacementHistoryTable,
                    ComponentReplacementHistoryRow
                  >(table),
                  $$ComponentReplacementHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({componentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (componentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.componentId,
                                referencedTable:
                                    $$ComponentReplacementHistoryTableReferences
                                        ._componentIdTable(db),
                                referencedColumn:
                                    $$ComponentReplacementHistoryTableReferences
                                        ._componentIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ComponentReplacementHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComponentReplacementHistoryTable,
      ComponentReplacementHistoryRow,
      $$ComponentReplacementHistoryTableFilterComposer,
      $$ComponentReplacementHistoryTableOrderingComposer,
      $$ComponentReplacementHistoryTableAnnotationComposer,
      $$ComponentReplacementHistoryTableCreateCompanionBuilder,
      $$ComponentReplacementHistoryTableUpdateCompanionBuilder,
      (
        ComponentReplacementHistoryRow,
        $$ComponentReplacementHistoryTableReferences,
      ),
      ComponentReplacementHistoryRow,
      PrefetchHooks Function({bool componentId})
    >;
typedef $$SyncQueueTableCreateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      required String entityType,
      required String entityId,
      required String operation,
      Value<String?> payload,
      Value<int> attempts,
      Value<String?> lastError,
      Value<String> status,
      Value<DateTime> createdAt,
    });
typedef $$SyncQueueTableUpdateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> operation,
      Value<String?> payload,
      Value<int> attempts,
      Value<String?> lastError,
      Value<String> status,
      Value<DateTime> createdAt,
    });

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueRow,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueRow,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueRow>,
          ),
          SyncQueueRow,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String?> payload = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payload: payload,
                attempts: attempts,
                lastError: lastError,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entityType,
                required String entityId,
                required String operation,
                Value<String?> payload = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncQueueCompanion.insert(
                id: id,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payload: payload,
                attempts: attempts,
                lastError: lastError,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTable, SyncQueueRow>(table),
                  BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueRow,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueRow,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueRow>,
      ),
      SyncQueueRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$VehicleSpecsTableTableManager get vehicleSpecs =>
      $$VehicleSpecsTableTableManager(_db, _db.vehicleSpecs);
  $$TrustedWorkshopsTableTableManager get trustedWorkshops =>
      $$TrustedWorkshopsTableTableManager(_db, _db.trustedWorkshops);
  $$VehicleComplaintsTableTableManager get vehicleComplaints =>
      $$VehicleComplaintsTableTableManager(_db, _db.vehicleComplaints);
  $$MaintenanceRulesTableTableManager get maintenanceRules =>
      $$MaintenanceRulesTableTableManager(_db, _db.maintenanceRules);
  $$MaintenanceLogsTableTableManager get maintenanceLogs =>
      $$MaintenanceLogsTableTableManager(_db, _db.maintenanceLogs);
  $$MaintenanceLogItemsTableTableManager get maintenanceLogItems =>
      $$MaintenanceLogItemsTableTableManager(_db, _db.maintenanceLogItems);
  $$FuelLogsTableTableManager get fuelLogs =>
      $$FuelLogsTableTableManager(_db, _db.fuelLogs);
  $$RideSessionsTableTableManager get rideSessions =>
      $$RideSessionsTableTableManager(_db, _db.rideSessions);
  $$RidePointsTableTableManager get ridePoints =>
      $$RidePointsTableTableManager(_db, _db.ridePoints);
  $$RideSharesTableTableManager get rideShares =>
      $$RideSharesTableTableManager(_db, _db.rideShares);
  $$TripMediaItemsTableTableManager get tripMediaItems =>
      $$TripMediaItemsTableTableManager(_db, _db.tripMediaItems);
  $$DocumentTypesTableTableManager get documentTypes =>
      $$DocumentTypesTableTableManager(_db, _db.documentTypes);
  $$VehicleDocumentRecordsTableTableManager get vehicleDocumentRecords =>
      $$VehicleDocumentRecordsTableTableManager(
        _db,
        _db.vehicleDocumentRecords,
      );
  $$DocumentRenewalHistoryTableTableManager get documentRenewalHistory =>
      $$DocumentRenewalHistoryTableTableManager(
        _db,
        _db.documentRenewalHistory,
      );
  $$DocumentRemindersTableTableManager get documentReminders =>
      $$DocumentRemindersTableTableManager(_db, _db.documentReminders);
  $$ComponentCatalogTableTableManager get componentCatalog =>
      $$ComponentCatalogTableTableManager(_db, _db.componentCatalog);
  $$ComponentCompatibilitiesTableTableManager get componentCompatibilities =>
      $$ComponentCompatibilitiesTableTableManager(
        _db,
        _db.componentCompatibilities,
      );
  $$VehicleComponentsTableTableManager get vehicleComponents =>
      $$VehicleComponentsTableTableManager(_db, _db.vehicleComponents);
  $$ComponentReplacementHistoryTableTableManager
  get componentReplacementHistory =>
      $$ComponentReplacementHistoryTableTableManager(
        _db,
        _db.componentReplacementHistory,
      );
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
}
