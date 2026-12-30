/// Domain models for Module B — Vehicle Parts & Components.
library;

/// Vehicle data needed for compatibility + maintenance calculations.
class VehicleSnapshot {
  const VehicleSnapshot({
    required this.id,
    required this.name,
    required this.vehicleType,
    this.transmissionType,
    this.hasLiquidCooling = false,
  });

  final String id;
  final String name;

  /// 'motorcycle' or 'car' (extensible to future categories).
  final String vehicleType;

  /// 'matic' / 'manual' for motorcycles, null for cars.
  final String? transmissionType;
  final bool hasLiquidCooling;
}

class ComponentCompatibility {
  const ComponentCompatibility({
    this.vehicleTypes = const [],
    this.transmissionTypes = const [],
    this.modelKeywords = const [],
    this.excludeModelKeywords = const [],
    this.requiresLiquidCooling = false,
  });

  /// Empty means compatible with all vehicle types.
  final List<String> vehicleTypes;

  /// Empty means all transmissions. Values use app convention: matic/manual.
  final List<String> transmissionTypes;

  /// Empty means all models; otherwise vehicle name must contain one keyword.
  final List<String> modelKeywords;

  /// Vehicle name must not contain any of these keywords.
  final List<String> excludeModelKeywords;
  final bool requiresLiquidCooling;

  Map<String, dynamic> toJson() => {
    'vehicleTypes': vehicleTypes,
    'transmissionTypes': transmissionTypes,
    'modelKeywords': modelKeywords,
    'excludeModelKeywords': excludeModelKeywords,
    'requiresLiquidCooling': requiresLiquidCooling,
  };
}

class ComponentCatalogItem {
  const ComponentCatalogItem({
    required this.id,
    required this.name,
    required this.category,
    this.description,
    this.iconKey = 'part',
    this.imagePath,
    this.compatibility = const ComponentCompatibility(),
    this.defaultIntervalKm,
    this.defaultIntervalMonths,
    this.isCustom = false,
    this.ownerVehicleId,
  });

  final String id;
  final String name;
  final String category;
  final String? description;
  final String iconKey;
  final String? imagePath;
  final ComponentCompatibility compatibility;
  final int? defaultIntervalKm;
  final int? defaultIntervalMonths;
  final bool isCustom;

  /// Custom catalog items are scoped to their vehicle.
  final String? ownerVehicleId;
}

class VehicleComponent {
  const VehicleComponent({
    required this.id,
    required this.vehicleId,
    required this.name,
    required this.category,
    this.catalogId,
    this.iconKey = 'part',
    this.imagePath,
    this.brand,
    this.model,
    this.partNumber,
    this.installationDate,
    this.installationOdometer,
    this.condition = 'good',
    this.replacementIntervalKm,
    this.replacementIntervalMonths,
    this.purchasePrice,
    this.supplier,
    this.notes,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
    this.syncStatus = 'synced',
  });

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

  /// yyyy-MM-dd
  final String? installationDate;
  final int? installationOdometer;

  /// good | fair | poor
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

  VehicleComponent copyWith({
    String? name,
    String? category,
    String? iconKey,
    String? imagePath,
    String? brand,
    bool clearBrand = false,
    String? model,
    bool clearModel = false,
    String? partNumber,
    bool clearPartNumber = false,
    String? installationDate,
    bool clearInstallationDate = false,
    int? installationOdometer,
    bool clearInstallationOdometer = false,
    String? condition,
    int? replacementIntervalKm,
    bool clearReplacementIntervalKm = false,
    int? replacementIntervalMonths,
    bool clearReplacementIntervalMonths = false,
    double? purchasePrice,
    bool clearPurchasePrice = false,
    String? supplier,
    bool clearSupplier = false,
    String? notes,
    bool clearNotes = false,
    bool? isActive,
    DateTime? updatedAt,
    String? syncStatus,
  }) => VehicleComponent(
    id: id,
    vehicleId: vehicleId,
    catalogId: catalogId,
    name: name ?? this.name,
    category: category ?? this.category,
    iconKey: iconKey ?? this.iconKey,
    imagePath: imagePath ?? this.imagePath,
    brand: clearBrand ? null : (brand ?? this.brand),
    model: clearModel ? null : (model ?? this.model),
    partNumber: clearPartNumber ? null : (partNumber ?? this.partNumber),
    installationDate: clearInstallationDate
        ? null
        : (installationDate ?? this.installationDate),
    installationOdometer: clearInstallationOdometer
        ? null
        : (installationOdometer ?? this.installationOdometer),
    condition: condition ?? this.condition,
    replacementIntervalKm: clearReplacementIntervalKm
        ? null
        : (replacementIntervalKm ?? this.replacementIntervalKm),
    replacementIntervalMonths: clearReplacementIntervalMonths
        ? null
        : (replacementIntervalMonths ?? this.replacementIntervalMonths),
    purchasePrice: clearPurchasePrice
        ? null
        : (purchasePrice ?? this.purchasePrice),
    supplier: clearSupplier ? null : (supplier ?? this.supplier),
    notes: clearNotes ? null : (notes ?? this.notes),
    isActive: isActive ?? this.isActive,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
}

class ComponentReplacementHistoryEntry {
  const ComponentReplacementHistoryEntry({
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
  });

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
}

class ComponentDue {
  const ComponentDue({
    required this.status,
    required this.nextOdometer,
    required this.nextDate,
    required this.remainingKm,
    required this.remainingDays,
    required this.odometerAvailable,
    required this.mileageScheduled,
    required this.timeScheduled,
  });

  /// overdue | dueSoon | ok | unconfigured | missingOdometer
  final String status;
  final int? nextOdometer;

  /// yyyy-MM-dd
  final String? nextDate;
  final int? remainingKm;
  final int? remainingDays;
  final bool odometerAvailable;
  final bool mileageScheduled;
  final bool timeScheduled;
}
