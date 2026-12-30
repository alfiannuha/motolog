import 'component_models.dart';

/// Decides whether a catalog component applies to a vehicle.
///
/// Rules are data-driven (compatibility metadata), never hardcoded in UI:
/// - vehicleTypes empty = all types; otherwise must contain vehicle type.
/// - transmissionTypes empty = all; cars have no transmission restriction
///   (their transmissionType is null, so restricted rules never apply to cars).
/// - modelKeywords empty = all models; otherwise name must match one keyword.
/// - excludeModelKeywords: name must not match any keyword.
/// - requiresLiquidCooling: vehicle must have confirmed liquid cooling.
bool isComponentCompatible(
  ComponentCatalogItem item,
  VehicleSnapshot vehicle,
) {
  final rule = item.compatibility;
  if (rule.vehicleTypes.isNotEmpty &&
      !rule.vehicleTypes.contains(vehicle.vehicleType)) {
    return false;
  }
  if (rule.transmissionTypes.isNotEmpty) {
    final transmission = vehicle.transmissionType?.trim().toLowerCase();
    if (transmission == null ||
        !rule.transmissionTypes
            .map((item) => item.toLowerCase())
            .contains(transmission)) {
      return false;
    }
  }
  final name = vehicle.name.toLowerCase();
  if (rule.modelKeywords.isNotEmpty &&
      !rule.modelKeywords.any((keyword) => name.contains(keyword.toLowerCase()))) {
    return false;
  }
  if (rule.excludeModelKeywords.any(
    (keyword) => name.contains(keyword.toLowerCase()),
  )) {
    return false;
  }
  if (rule.requiresLiquidCooling && !vehicle.hasLiquidCooling) {
    return false;
  }
  return true;
}

/// Catalog entries visible for a vehicle: active, compatible, and custom
/// entries only when owned by this vehicle.
List<ComponentCatalogItem> compatibleCatalogFor(
  List<ComponentCatalogItem> catalog,
  VehicleSnapshot vehicle,
) {
  final result = catalog
      .where(
        (item) =>
            (!item.isCustom || item.ownerVehicleId == vehicle.id) &&
            isComponentCompatible(item, vehicle),
      )
      .toList();
  result.sort((a, b) {
    final byCategory = a.category.toLowerCase().compareTo(
      b.category.toLowerCase(),
    );
    if (byCategory != 0) return byCategory;
    final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    if (byName != 0) return byName;
    return a.id.compareTo(b.id);
  });
  return result;
}
