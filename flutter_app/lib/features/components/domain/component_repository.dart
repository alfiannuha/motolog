import 'component_models.dart';

abstract class ComponentRepository {
  Future<void> ensureSeeded();
  Stream<List<ComponentCatalogItem>> watchCatalog();

  Stream<List<VehicleComponent>> watchVehicleComponents(String vehicleId);
  Stream<VehicleComponent?> watchComponent(String id);
  Future<VehicleComponent?> componentById(String id);

  Future<VehicleComponent> addFromCatalog({
    required String vehicleId,
    required ComponentCatalogItem item,
    String? brand,
    String? model,
    String? partNumber,
  });

  Future<VehicleComponent> createCustomComponent({
    required String vehicleId,
    required String name,
    required String category,
    required String iconKey,
    required String vehicleType,
    String? transmissionType,
    String? description,
    String? brand,
    String? model,
    String? partNumber,
    int? replacementIntervalKm,
    int? replacementIntervalMonths,
    double? purchasePrice,
    String? supplier,
    String? notes,
  });

  Future<VehicleComponent> updateComponent(VehicleComponent component);
  Future<void> deleteComponent(String componentId);

  Future<ComponentReplacementHistoryEntry> logReplacement({
    required String componentId,
    required String replacementDate,
    int? odometer,
    double? cost,
    String? brand,
    String? model,
    String? partNumber,
    String? supplier,
    String? notes,
  });

  Stream<List<ComponentReplacementHistoryEntry>> watchReplacementHistory(
    String componentId,
  );
}
