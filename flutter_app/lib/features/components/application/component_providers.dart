import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../models.dart';
import '../domain/component_models.dart';

final componentCatalogProvider = StreamProvider<List<ComponentCatalogItem>>(
  (ref) => ref.watch(componentRepositoryProvider).watchCatalog(),
);

final vehicleComponentsProvider =
    StreamProvider.family<List<VehicleComponent>, String>(
      (ref, vehicleId) => ref
          .watch(componentRepositoryProvider)
          .watchVehicleComponents(vehicleId),
    );

final vehicleComponentProvider =
    StreamProvider.family<VehicleComponent?, String>(
      (ref, id) => ref.watch(componentRepositoryProvider).watchComponent(id),
    );

final replacementHistoryProvider =
    StreamProvider.family<List<ComponentReplacementHistoryEntry>, String>(
      (ref, componentId) => ref
          .watch(componentRepositoryProvider)
          .watchReplacementHistory(componentId),
    );

final vehicleSpecProvider = FutureProvider.family<VehicleSpec?, String>((
  ref,
  vehicleId,
) async {
  try {
    return await ref.watch(vehicleRepositoryProvider).cachedSpec(vehicleId);
  } catch (_) {
    return null;
  }
});

VehicleSnapshot vehicleSnapshot(Vehicle vehicle, VehicleSpec? spec) {
  final hasLiquidCooling =
      vehicle.vehicleType == 'car' ||
      (spec?.coolantCapacity?.trim().isNotEmpty ?? false);
  return VehicleSnapshot(
    id: vehicle.id,
    name: vehicle.name,
    vehicleType: vehicle.vehicleType,
    transmissionType: vehicle.vehicleType == 'car'
        ? null
        : (vehicle.transmissionType ?? 'matic'),
    hasLiquidCooling: hasLiquidCooling,
  );
}
