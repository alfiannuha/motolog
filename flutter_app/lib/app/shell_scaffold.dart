import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../components.dart';
import '../components/animated_nav_bar.dart';
import '../features/garage/application/vehicles_provider.dart';
import '../screens/garage_screen.dart';
import '../screens/home_screen.dart';
import '../screens/insights_screen.dart';
import '../screens/service_screen.dart';
import '../screens/trips_screen.dart';
import '../screens/vehicle_screen.dart';
import '../ui.dart';
import 'router.dart';

const tabPaths = ['/home', '/garage', '/rides', '/service', '/insights'];

const _destinations = [
  AnimatedNavDestination(
    label: 'Home',
    iconAsset: 'assets/icons/navigation/home.svg',
  ),
  AnimatedNavDestination(
    label: 'Garasi',
    iconAsset: 'assets/icons/navigation/garage.svg',
  ),
  AnimatedNavDestination(
    label: 'Rides',
    iconAsset: 'assets/icons/navigation/rides.svg',
  ),
  AnimatedNavDestination(
    label: 'Service',
    iconAsset: 'assets/icons/navigation/service.svg',
  ),
  AnimatedNavDestination(
    label: 'Insights',
    iconAsset: 'assets/icons/navigation/insights.svg',
  ),
];

class ShellScaffold extends ConsumerWidget {
  const ShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(vehiclesProvider.select((state) => state.locked), (_, locked) {
      if (locked) appRouter.go('/pin');
    });
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AnimatedNavBar(
        destinations: _destinations,
        selectedIndex: navigationShell.currentIndex,
        onSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesProvider);
    return HomeScreen(
      vehicles: state.vehicles,
      vehiclesError: state.error,
      activeVehicleId: state.activeVehicleId,
      onSelectVehicle: ref.read(vehiclesProvider.notifier).selectVehicle,
      onOpenTab: (index) => context.go(tabPaths[index]),
      onReloadVehicles: ref.read(vehiclesProvider.notifier).load,
    );
  }
}

class GarageTab extends ConsumerWidget {
  const GarageTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesProvider);
    final notifier = ref.read(vehiclesProvider.notifier);
    return GarageScreen(
      vehicles: state.vehicles,
      error: state.error,
      activeVehicleId: state.activeVehicleId,
      onRefresh: notifier.load,
      onOpenVehicle: (id) {
        notifier.selectVehicle(id);
        context.go('/vehicle/$id');
      },
    );
  }
}

class ServiceTab extends ConsumerWidget {
  const ServiceTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesProvider);
    return ServiceScreen(
      vehicleId: state.activeVehicleId,
      vehicles: state.vehicles,
      onSelectVehicle: ref.read(vehiclesProvider.notifier).selectVehicle,
      onOpenGarage: () => context.go('/garage'),
      onVehicleChanged: ref.read(vehiclesProvider.notifier).load,
    );
  }
}

class VehicleTab extends ConsumerWidget {
  const VehicleTab({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesProvider);
    final list = state.vehicles;
    final notifier = ref.read(vehiclesProvider.notifier);
    if (list == null) return const Scaffold(body: ListSkeleton(count: 3));
    final exists = list.any((vehicle) => vehicle.id == vehicleId);
    if (!exists) {
      return Scaffold(
        appBar: AppBar(title: const Text('Kendaraan')),
        body: ListView(
          padding: const EdgeInsets.all(MotoSpacing.screen),
          children: [
            ErrorBox(
              message: 'Kendaraan tidak ditemukan.',
              onRetry: () => context.go('/service'),
            ),
          ],
        ),
      );
    }
    return VehicleScreen(
      key: ValueKey(vehicleId),
      vehicleId: vehicleId,
      vehicles: list,
      onVehicleSelected: (id) {
        notifier.selectVehicle(id);
        context.go('/vehicle/$id');
      },
      onVehicleChanged: notifier.load,
      onBack: () => context.go('/service'),
      onDeleted: () => context.go('/service'),
    );
  }
}

class InsightsTab extends ConsumerWidget {
  const InsightsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesProvider);
    return InsightsScreen(
      vehicleId: state.activeVehicleId,
      vehicles: state.vehicles,
      onOpenGarage: () => context.go('/garage'),
    );
  }
}

class RidesTab extends StatelessWidget {
  const RidesTab({super.key});

  @override
  Widget build(BuildContext context) => const TripsScreen();
}
