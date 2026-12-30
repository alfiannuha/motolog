import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api.dart';
import '../../../app/app_providers.dart';
import '../../../models.dart';

class VehiclesState {
  const VehiclesState({
    this.vehicles,
    this.error,
    this.activeVehicleId,
    this.locked = false,
  });

  final List<Vehicle>? vehicles;
  final String? error;
  final String? activeVehicleId;
  final bool locked;

  VehiclesState copyWith({
    List<Vehicle>? vehicles,
    String? error,
    bool clearError = false,
    String? activeVehicleId,
    bool clearActive = false,
    bool? locked,
  }) {
    return VehiclesState(
      vehicles: vehicles ?? this.vehicles,
      error: clearError ? null : (error ?? this.error),
      activeVehicleId: clearActive
          ? null
          : (activeVehicleId ?? this.activeVehicleId),
      locked: locked ?? this.locked,
    );
  }
}

class VehiclesNotifier extends Notifier<VehiclesState> {
  bool _started = false;

  @override
  VehiclesState build() {
    if (!_started) {
      _started = true;
      Future.microtask(load);
    }
    return const VehiclesState();
  }

  Future<void> load() async {
    final repository = ref.read(vehicleRepositoryProvider);
    state = state.copyWith(clearError: true);
    var cached = const <Vehicle>[];
    try {
      cached = await repository.cached();
      if (!ref.mounted) return;
      if (cached.isNotEmpty) _apply(cached);
      final fresh = await repository.refresh();
      if (!ref.mounted) return;
      _apply(fresh);
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      if (error.unauthorized) {
        state = state.copyWith(locked: true);
        return;
      }
      if (cached.isEmpty) state = state.copyWith(error: error.message);
    } catch (_) {
      if (!ref.mounted) return;
      if (cached.isEmpty) {
        state = state.copyWith(error: 'Tidak bisa memuat data kendaraan.');
      }
    }
  }

  void _apply(List<Vehicle> vehicles) {
    final current = state.activeVehicleId;
    final keep = vehicles.any((vehicle) => vehicle.id == current);
    state = VehiclesState(
      vehicles: vehicles,
      activeVehicleId: vehicles.isEmpty
          ? null
          : (keep ? current : vehicles.first.id),
      locked: state.locked,
    );
  }

  void selectVehicle(String id) {
    if (state.activeVehicleId == id) return;
    state = state.copyWith(activeVehicleId: id);
  }
}

final vehiclesProvider = NotifierProvider<VehiclesNotifier, VehiclesState>(
  VehiclesNotifier.new,
);
