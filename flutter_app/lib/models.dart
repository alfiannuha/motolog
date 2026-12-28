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
    required this.lastServiceDate,
    required this.lastTotalCost,
    required this.logCount,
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
  final String? lastServiceDate;
  final num lastTotalCost;
  final int logCount;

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
        lastServiceDate: json['last_service_date'] as String?,
        lastTotalCost: _double(json['last_total_cost']),
        logCount: _int(json['log_count']),
      );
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
      );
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
    );
  }
}
