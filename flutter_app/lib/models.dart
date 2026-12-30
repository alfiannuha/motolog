import 'logic/trip.dart';

int _int(dynamic value, [int fallback = 0]) =>
    value is num ? value.toInt() : int.tryParse('$value') ?? fallback;
double _double(dynamic value, [double fallback = 0]) =>
    value is num ? value.toDouble() : double.tryParse('$value') ?? fallback;
int? _intOrNull(dynamic value) =>
    value is num ? value.toInt() : int.tryParse('$value');
double? _doubleOrNull(dynamic value) =>
    value is num ? value.toDouble() : double.tryParse('$value');

class Vehicle {
  Vehicle({
    required this.id,
    required this.name,
    required this.licensePlate,
    required this.vehicleType,
    required this.transmissionType,
    required this.manufactureYear,
    required this.currentOdometer,
    required this.estimatedOdometer,
    required this.taxDueDate,
    required this.plateDueDate,
    this.insuranceDueDate,
    this.emissionDueDate,
    this.simDueDate,
    required this.lastServiceDate,
    required this.lastTotalCost,
    required this.logCount,
    this.syncStatus = 'synced',
  });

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
  final num lastTotalCost;
  final int logCount;
  final String syncStatus;

  num get displayOdometer => estimatedOdometer ?? currentOdometer;

  String get kindLabel {
    if (vehicleType == 'car') return 'Mobil';
    return transmissionType == 'manual' ? 'Motor bebek / gigi' : 'Motor matic';
  }

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    id: json['id'] as String,
    name: json['name'] as String? ?? '-',
    licensePlate: json['license_plate'] as String? ?? '-',
    vehicleType: json['vehicle_type'] as String? ?? 'motorcycle',
    transmissionType: json['transmission_type'] as String?,
    manufactureYear: _intOrNull(json['manufacture_year']),
    currentOdometer: _int(json['current_odometer']),
    estimatedOdometer: _doubleOrNull(json['estimated_odometer']),
    taxDueDate: json['tax_due_date'] as String?,
    plateDueDate: json['plate_due_date'] as String?,
    insuranceDueDate:
        json['insurance_due_date'] as String? ??
        json['insuranceDueDate'] as String?,
    emissionDueDate:
        json['emission_due_date'] as String? ??
        json['emissionDueDate'] as String?,
    simDueDate:
        json['sim_due_date'] as String? ?? json['simDueDate'] as String?,
    lastServiceDate: json['last_service_date'] as String?,
    lastTotalCost: _double(json['last_total_cost']),
    logCount: _int(json['log_count']),
    syncStatus: json['sync_status'] as String? ?? 'synced',
  );
}

class VehicleDocuments {
  const VehicleDocuments({
    this.taxDueDate,
    this.plateDueDate,
    this.insuranceDueDate,
    this.emissionDueDate,
    this.simDueDate,
  });

  final String? taxDueDate;
  final String? plateDueDate;
  final String? insuranceDueDate;
  final String? emissionDueDate;
  final String? simDueDate;

  factory VehicleDocuments.fromJson(Map<String, dynamic> json) =>
      VehicleDocuments(
        taxDueDate:
            json['taxDueDate'] as String? ?? json['tax_due_date'] as String?,
        plateDueDate:
            json['plateDueDate'] as String? ??
            json['plate_due_date'] as String?,
        insuranceDueDate:
            json['insuranceDueDate'] as String? ??
            json['insurance_due_date'] as String?,
        emissionDueDate:
            json['emissionDueDate'] as String? ??
            json['emission_due_date'] as String?,
        simDueDate:
            json['simDueDate'] as String? ?? json['sim_due_date'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'taxDueDate': taxDueDate,
    'plateDueDate': plateDueDate,
    'insuranceDueDate': insuranceDueDate,
    'emissionDueDate': emissionDueDate,
    'simDueDate': simDueDate,
  };
}

class VehicleSpec {
  const VehicleSpec({
    this.engineOilSpec,
    this.transmissionOilSpec,
    this.sparkPlugCode,
    this.frontTireSize,
    this.rearTireSize,
    this.batteryType,
    this.coolantCapacity,
    this.notes,
  });

  final String? engineOilSpec;
  final String? transmissionOilSpec;
  final String? sparkPlugCode;
  final String? frontTireSize;
  final String? rearTireSize;
  final String? batteryType;
  final String? coolantCapacity;
  final String? notes;

  factory VehicleSpec.fromJson(Map<String, dynamic> json) => VehicleSpec(
    engineOilSpec:
        (json['engineOilSpec'] ?? json['engine_oil_spec']) as String?,
    transmissionOilSpec:
        (json['transmissionOilSpec'] ?? json['transmission_oil_spec'])
            as String?,
    sparkPlugCode:
        (json['sparkPlugCode'] ?? json['spark_plug_code']) as String?,
    frontTireSize:
        (json['frontTireSize'] ?? json['front_tire_size']) as String?,
    rearTireSize: (json['rearTireSize'] ?? json['rear_tire_size']) as String?,
    batteryType: (json['batteryType'] ?? json['battery_type']) as String?,
    coolantCapacity:
        (json['coolantCapacity'] ?? json['coolant_capacity']) as String?,
    notes: json['notes'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'engineOilSpec': engineOilSpec,
    'transmissionOilSpec': transmissionOilSpec,
    'sparkPlugCode': sparkPlugCode,
    'frontTireSize': frontTireSize,
    'rearTireSize': rearTireSize,
    'batteryType': batteryType,
    'coolantCapacity': coolantCapacity,
    'notes': notes,
  };

  bool get isEmpty =>
      engineOilSpec == null &&
      transmissionOilSpec == null &&
      sparkPlugCode == null &&
      frontTireSize == null &&
      rearTireSize == null &&
      batteryType == null &&
      coolantCapacity == null &&
      notes == null;
}

class TrustedWorkshop {
  const TrustedWorkshop({
    required this.id,
    required this.vehicleId,
    required this.name,
    this.specialty,
    this.addressOrMapsUrl,
    this.phoneNumber,
    this.rating = 5,
    this.notes,
    this.createdAt,
    this.syncStatus = 'synced',
  });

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

  factory TrustedWorkshop.fromJson(Map<String, dynamic> json) {
    final rawRating = json['rating'];
    return TrustedWorkshop(
      id: json['id'] as String? ?? '',
      vehicleId: (json['vehicleId'] ?? json['vehicle_id']) as String? ?? '',
      name: json['name'] as String? ?? '',
      specialty: json['specialty'] as String?,
      addressOrMapsUrl:
          (json['addressOrMapsUrl'] ?? json['address_or_maps_url']) as String?,
      phoneNumber: (json['phoneNumber'] ?? json['phone_number']) as String?,
      rating: rawRating is num ? rawRating.toInt() : 5,
      notes: json['notes'] as String?,
      createdAt: DateTime.tryParse(
        '${json['createdAt'] ?? json['created_at'] ?? ''}',
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'vehicleId': vehicleId,
    'name': name,
    'specialty': specialty,
    'addressOrMapsUrl': addressOrMapsUrl,
    'phoneNumber': phoneNumber,
    'rating': rating,
    'notes': notes,
  };
}

class VehicleComplaint {
  const VehicleComplaint({
    required this.id,
    required this.vehicleId,
    required this.title,
    this.symptomCategory = 'other',
    this.severity = 'medium',
    this.isResolved = false,
    this.resolvedAt,
    this.resolvedLogId,
    this.createdAt,
    this.syncStatus = 'synced',
  });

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

  factory VehicleComplaint.fromJson(Map<String, dynamic> json) {
    final resolved = json['isResolved'] ?? json['is_resolved'];
    return VehicleComplaint(
      id: json['id'] as String? ?? '',
      vehicleId: (json['vehicleId'] ?? json['vehicle_id']) as String? ?? '',
      title: json['title'] as String? ?? '',
      symptomCategory:
          (json['symptomCategory'] ?? json['symptom_category']) as String? ??
          'other',
      severity: json['severity'] as String? ?? 'medium',
      isResolved: resolved is bool && resolved,
      resolvedAt: DateTime.tryParse(
        '${json['resolvedAt'] ?? json['resolved_at'] ?? ''}',
      ),
      resolvedLogId:
          (json['resolvedLogId'] ?? json['resolved_log_id']) as String?,
      createdAt: DateTime.tryParse(
        '${json['createdAt'] ?? json['created_at'] ?? ''}',
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'vehicleId': vehicleId,
    'title': title,
    'symptomCategory': symptomCategory,
    'severity': severity,
    'isResolved': isResolved,
    'resolvedAt': resolvedAt?.toIso8601String(),
    'resolvedLogId': resolvedLogId,
  };
}

class MonthlySpend {
  MonthlySpend({required this.key, required this.month, required this.total});

  final String key;
  final String month;
  final num total;
}

class ExpenseSummary {
  ExpenseSummary({
    required this.lifetimeTotal,
    required this.averageMonthly,
    required this.costPerKm,
    required this.partTotal,
    required this.serviceFeeTotal,
    required this.trackedKm,
    required this.logCount,
    required this.monthlyTrend,
  });

  final num lifetimeTotal;
  final num averageMonthly;
  final num? costPerKm;
  final num partTotal;
  final num serviceFeeTotal;
  final int trackedKm;
  final int logCount;
  final List<MonthlySpend> monthlyTrend;

  factory ExpenseSummary.fromJson(Map<String, dynamic> json) => ExpenseSummary(
    lifetimeTotal: _double(json['lifetimeTotal']),
    averageMonthly: _double(json['averageMonthly']),
    costPerKm: _doubleOrNull(json['costPerKm']),
    partTotal: _double(json['partTotal']),
    serviceFeeTotal: _double(json['serviceFeeTotal']),
    trackedKm: _int(json['trackedKm']),
    logCount: _int(json['logCount']),
    monthlyTrend: ((json['monthlyTrend'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(
          (point) => MonthlySpend(
            key: point['key'] as String? ?? '',
            month: point['month'] as String? ?? '',
            total: _double(point['total']),
          ),
        )
        .toList(),
  );
}

class MaintenanceItem {
  MaintenanceItem({
    required this.id,
    required this.ruleId,
    required this.itemName,
    required this.itemType,
    required this.cost,
  });

  final String? id;
  final String? ruleId;
  final String itemName;
  final String itemType;
  final num cost;

  factory MaintenanceItem.fromJson(Map<String, dynamic> json) =>
      MaintenanceItem(
        id: json['id'] as String?,
        ruleId: json['rule_id'] as String?,
        itemName: json['item_name'] as String? ?? '-',
        itemType: json['item_type'] as String? ?? 'part',
        cost: _double(json['cost']),
      );
}

class MaintenanceLog {
  MaintenanceLog({
    required this.id,
    required this.vehicleId,
    required this.serviceDate,
    required this.odometer,
    required this.workshopName,
    required this.totalCost,
    required this.notes,
    required this.receiptImageUrl,
    required this.items,
    this.syncStatus = 'synced',
  });

  final String id;
  final String vehicleId;
  final String serviceDate;
  final int odometer;
  final String? workshopName;
  final num totalCost;
  final String? notes;
  final String? receiptImageUrl;
  final List<MaintenanceItem> items;
  final String syncStatus;

  factory MaintenanceLog.fromJson(Map<String, dynamic> json) => MaintenanceLog(
    id: json['id'] as String,
    vehicleId: json['vehicle_id'] as String? ?? '',
    serviceDate: json['service_date'] as String? ?? '',
    odometer: _int(json['odometer']),
    workshopName: json['workshop_name'] as String?,
    totalCost: _double(json['total_cost']),
    notes: json['notes'] as String?,
    receiptImageUrl: json['receipt_image_url'] as String?,
    items: ((json['maintenance_log_items'] as List?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceItem.fromJson)
        .toList(),
    syncStatus: json['sync_status'] as String? ?? 'synced',
  );
}

class FuelLog {
  FuelLog({
    required this.id,
    required this.vehicleId,
    required this.logDate,
    required this.odometer,
    required this.liters,
    required this.pricePerLiter,
    required this.totalCost,
    required this.isFullTank,
    required this.fuelType,
    required this.notes,
    this.syncStatus = 'synced',
  });

  final String id;
  final String vehicleId;
  final String logDate;
  final int odometer;
  final double liters;
  final double pricePerLiter;
  final double totalCost;
  final bool isFullTank;
  final String? fuelType;
  final String? notes;
  final String syncStatus;

  factory FuelLog.fromJson(Map<String, dynamic> json) => FuelLog(
    id: json['id'] as String,
    vehicleId: json['vehicle_id'] as String? ?? '',
    logDate: json['log_date'] as String? ?? '',
    odometer: _int(json['odometer']),
    liters: _double(json['liters']),
    pricePerLiter: _double(json['price_per_liter']),
    totalCost: _double(json['total_cost']),
    isFullTank: json['is_full_tank'] == true,
    fuelType: json['fuel_type'] as String?,
    notes: json['notes'] as String?,
    syncStatus: json['sync_status'] as String? ?? 'synced',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'vehicleId': vehicleId,
    'logDate': logDate,
    'odometer': odometer,
    'liters': liters,
    'pricePerLiter': pricePerLiter,
    'totalCost': totalCost,
    'isFullTank': isFullTank,
    'fuelType': fuelType,
    'notes': notes,
  };
}

class TripRecord {
  TripRecord({
    required this.id,
    required this.vehicleId,
    required this.startedAt,
    required this.endedAt,
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.routePoints,
    required this.vehicleName,
    required this.vehiclePlate,
    this.syncStatus = 'synced',
  });

  final String id;
  final String vehicleId;
  final String startedAt;
  final String endedAt;
  final int distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final List<GpsPoint> routePoints;
  final String? vehicleName;
  final String? vehiclePlate;
  final String syncStatus;

  factory TripRecord.fromJson(Map<String, dynamic> json) {
    final vehicle = json['vehicle'] as Map<String, dynamic>?;
    return TripRecord(
      id: json['id'] as String,
      vehicleId: json['vehicle_id'] as String? ?? '',
      startedAt: json['started_at'] as String? ?? '',
      endedAt: json['ended_at'] as String? ?? '',
      distanceM: _int(json['distance_m']),
      durationS: _int(json['duration_s']),
      avgSpeedKmh: _double(json['avg_speed_kmh']),
      maxSpeedKmh: _double(json['max_speed_kmh']),
      routePoints: ((json['route_points'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(GpsPoint.fromJson)
          .toList(),
      vehicleName: vehicle?['name'] as String?,
      vehiclePlate: vehicle?['license_plate'] as String?,
      syncStatus: json['sync_status'] as String? ?? 'synced',
    );
  }
}

DateTime? _dateOrNull(dynamic value) =>
    value is String && value.isNotEmpty ? DateTime.tryParse(value) : null;

List<GpsPoint> _routePoints(dynamic value) => ((value as List?) ?? const [])
    .whereType<Map>()
    .map((item) => GpsPoint.fromJson(item.cast<String, dynamic>()))
    .toList();

class RideShare {
  RideShare({
    required this.id,
    required this.tripId,
    required this.token,
    required this.title,
    required this.isPublic,
    required this.hideEndpoints,
    required this.routePoints,
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.startedAt,
    required this.endedAt,
    this.expiresAt,
    this.revokedAt,
    this.createdAt,
  });

  final String id;
  final String tripId;
  final String token;
  final String title;
  final bool isPublic;
  final bool hideEndpoints;
  final List<GpsPoint> routePoints;
  final int distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final String startedAt;
  final String endedAt;
  final DateTime? expiresAt;
  final DateTime? revokedAt;
  final DateTime? createdAt;

  /// revoked | expired | private | public
  String statusAt(DateTime now) {
    if (revokedAt != null) return 'revoked';
    if (expiresAt != null && !expiresAt!.isAfter(now)) return 'expired';
    if (!isPublic) return 'private';
    return 'public';
  }

  factory RideShare.fromJson(Map<String, dynamic> json) => RideShare(
    id: json['id'] as String? ?? '',
    tripId: json['trip_id'] as String? ?? '',
    token: json['token'] as String? ?? '',
    title: json['title'] as String? ?? 'Perjalanan MotoLog',
    isPublic: json['is_public'] == true,
    hideEndpoints: json['hide_endpoints'] != false,
    routePoints: _routePoints(json['route_points']),
    distanceM: _int(json['distance_m']),
    durationS: _int(json['duration_s']),
    avgSpeedKmh: _double(json['avg_speed_kmh']),
    maxSpeedKmh: _double(json['max_speed_kmh']),
    startedAt: json['started_at'] as String? ?? '',
    endedAt: json['ended_at'] as String? ?? '',
    expiresAt: _dateOrNull(json['expires_at']),
    revokedAt: _dateOrNull(json['revoked_at']),
    createdAt: _dateOrNull(json['created_at']),
  );
}

class SharedRide {
  SharedRide({
    required this.title,
    required this.hideEndpoints,
    required this.routePoints,
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.startedAt,
    required this.endedAt,
    this.expiresAt,
  });

  final String title;
  final bool hideEndpoints;
  final List<GpsPoint> routePoints;
  final int distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final String startedAt;
  final String endedAt;
  final DateTime? expiresAt;

  factory SharedRide.fromJson(Map<String, dynamic> json) => SharedRide(
    title: json['title'] as String? ?? 'Perjalanan MotoLog',
    hideEndpoints: json['hide_endpoints'] != false,
    routePoints: _routePoints(json['route_points']),
    distanceM: _int(json['distance_m']),
    durationS: _int(json['duration_s']),
    avgSpeedKmh: _double(json['avg_speed_kmh']),
    maxSpeedKmh: _double(json['max_speed_kmh']),
    startedAt: json['started_at'] as String? ?? '',
    endedAt: json['ended_at'] as String? ?? '',
    expiresAt: _dateOrNull(json['expires_at']),
  );
}
