import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/ride_video/domain/video_template.dart';
import '../logic/nearby.dart';
import '../logic/troubleshooting.dart';
import '../screens/component_detail_screen.dart';
import '../screens/component_form_screen.dart';
import '../screens/document_detail_screen.dart';
import '../screens/document_form_screen.dart';
import '../screens/document_reminders_screen.dart';
import '../screens/document_types_screen.dart';
import '../screens/nearby_screen.dart';
import '../screens/pin_screen.dart';
import '../screens/vehicle_components_screen.dart';
import '../screens/ride_detail_screen.dart';
import '../screens/ride_video_export_screen.dart';
import '../screens/ride_video_screen.dart';
import '../screens/share_route_screen.dart';
import '../screens/shared_route_screen.dart';
import '../screens/sos_screen.dart';
import '../screens/troubleshooting_screen.dart';
import 'app_providers.dart';
import 'shell_scaffold.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, _) => const GateScreen()),
    GoRoute(path: '/pin', builder: (_, _) => const PinScreen()),
    GoRoute(
      path: '/sos',
      builder: (_, state) =>
          SosScreen(transmission: state.uri.queryParameters['transmission']),
    ),
    GoRoute(
      path: '/troubleshooting',
      builder: (_, state) => TroubleshootingScreen(
        transmission: state.uri.queryParameters['transmission'],
      ),
    ),
    GoRoute(
      path: '/troubleshooting/:flowId',
      builder: (_, state) {
        final transmission = state.uri.queryParameters['transmission'];
        final flowId = state.pathParameters['flowId'];
        final flow = buildTroubleshootingFlows(
          transmission: transmission,
        ).where((item) => item.id == flowId).firstOrNull;
        if (flow == null) {
          return TroubleshootingScreen(transmission: transmission);
        }
        return TroubleshootingWizardScreen(flow: flow);
      },
    ),
    GoRoute(
      path: '/shared/:token',
      builder: (_, state) =>
          SharedRouteScreen(token: state.pathParameters['token']!),
    ),
    GoRoute(
      path: '/nearby/:category',
      builder: (_, state) {
        final raw = state.pathParameters['category'];
        final category = NearbyCategory.values
            .where((item) => item.name == raw)
            .firstOrNull;
        if (category == null) {
          return const NearbyPlacesScreen(category: NearbyCategory.workshop);
        }
        return NearbyPlacesScreen(category: category);
      },
    ),
    GoRoute(
      path: '/documents',
      builder: (_, state) => DocumentRemindersScreen(
        initialVehicleId: state.uri.queryParameters['vehicleId'],
      ),
      routes: [
        GoRoute(
          path: 'new',
          builder: (_, state) => DocumentFormScreen(
            initialVehicleId: state.uri.queryParameters['vehicleId'],
          ),
        ),
        GoRoute(
          path: 'types',
          builder: (_, _) => const DocumentTypesScreen(),
        ),
        GoRoute(
          path: ':id',
          builder: (_, state) =>
              DocumentDetailScreen(documentId: state.pathParameters['id']!),
        ),
        GoRoute(
          path: ':id/edit',
          builder: (_, state) =>
              DocumentFormScreen(documentId: state.pathParameters['id']!),
        ),
      ],
    ),
    StatefulShellRoute.indexedStack(
      builder: (_, _, navigationShell) =>
          ShellScaffold(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/home', builder: (_, _) => const HomeTab())],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/garage', builder: (_, _) => const GarageTab()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/rides', builder: (_, _) => const RidesTab()),
            GoRoute(
              path: '/rides/trip/:id',
              builder: (_, state) =>
                  RideDetailScreen(tripId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/rides/trip/:id/share',
              builder: (_, state) =>
                  ShareRouteScreen(tripId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/rides/trip/:id/video',
              builder: (_, state) =>
                  RideVideoScreen(tripId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/rides/trip/:id/video/export',
              builder: (_, state) => RideVideoExportScreen(
                tripId: state.pathParameters['id']!,
                template: RideVideoTemplate.fromId(
                  state.uri.queryParameters['template'],
                ),
                format: RideVideoFormat.fromId(
                  state.uri.queryParameters['format'],
                ),
                music: RideVideoMusic.fromId(
                  state.uri.queryParameters['music'],
                ),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/service', builder: (_, _) => const ServiceTab()),
            GoRoute(
              path: '/vehicle/:id',
              builder: (_, state) =>
                  VehicleTab(vehicleId: state.pathParameters['id']!),
              routes: [
                GoRoute(
                  path: 'components',
                  builder: (_, state) => VehicleComponentsScreen(
                    vehicleId: state.pathParameters['id']!,
                  ),
                  routes: [
                    GoRoute(
                      path: 'new',
                      builder: (_, state) => ComponentFormScreen(
                        vehicleId: state.pathParameters['id']!,
                      ),
                    ),
                    GoRoute(
                      path: ':componentId',
                      builder: (_, state) => ComponentDetailScreen(
                        vehicleId: state.pathParameters['id']!,
                        componentId: state.pathParameters['componentId']!,
                      ),
                      routes: [
                        GoRoute(
                          path: 'edit',
                          builder: (_, state) => ComponentFormScreen(
                            vehicleId: state.pathParameters['id']!,
                            componentId: state.pathParameters['componentId']!,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/insights', builder: (_, _) => const InsightsTab()),
          ],
        ),
      ],
    ),
  ],
);

class GateScreen extends ConsumerWidget {
  const GateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unlocked = ref.watch(authGateProvider);
    const loader = Scaffold(body: Center(child: CircularProgressIndicator()));
    return unlocked.when(
      loading: () => loader,
      error: (_, _) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) appRouter.go('/pin');
        });
        return loader;
      },
      data: (open) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) appRouter.go(open ? '/home' : '/pin');
        });
        return loader;
      },
    );
  }
}
