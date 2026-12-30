import 'package:flutter/material.dart';

import '../components.dart';
import '../models.dart';
import '../ui.dart';
import 'vehicle_screen.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({
    super.key,
    required this.vehicleId,
    required this.vehicles,
    required this.onSelectVehicle,
    required this.onOpenGarage,
    this.onVehicleChanged,
  });

  final String? vehicleId;
  final List<Vehicle>? vehicles;
  final ValueChanged<String> onSelectVehicle;
  final VoidCallback onOpenGarage;
  final Future<void> Function()? onVehicleChanged;

  @override
  Widget build(BuildContext context) {
    final list = vehicles;
    if (list == null) return const ListSkeleton(count: 3);
    if (list.isEmpty || vehicleId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Service')),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
          children: [
            const SizedBox(height: 48),
            EmptyState(
              icon: Icons.build_circle_outlined,
              title: 'Belum ada kendaraan',
              message:
                  'Tambahkan kendaraan di Garasi untuk mulai mencatat servis dan BBM.',
              actionLabel: 'Buka Garasi',
              onAction: onOpenGarage,
            ),
          ],
        ),
      );
    }
    return VehicleScreen(
      key: ValueKey(vehicleId),
      vehicleId: vehicleId!,
      vehicles: list,
      onVehicleSelected: onSelectVehicle,
      onVehicleChanged: onVehicleChanged,
    );
  }
}
