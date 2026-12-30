import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';
import '../core/database/app_database.dart';
import '../core/sync/sync_queue_service.dart';
import '../features/garage/data/vehicle_repository.dart';
import '../features/garage/domain/vehicle_repository.dart';
import '../features/overview/data/overview_repository.dart';
import '../features/overview/domain/overview_repository.dart';
import '../features/service/data/fuel_repository.dart';
import '../features/service/data/maintenance_repository.dart';
import '../features/service/domain/fuel_repository.dart';
import '../features/service/domain/maintenance_repository.dart';
import '../features/ride_sharing/data/ride_sharing_repository.dart';
import '../features/ride_sharing/domain/ride_sharing_repository.dart';
import '../features/ride_video/data/platform_ride_video_renderer.dart';
import '../features/ride_video/data/ride_video_service.dart';
import '../features/ride_video/domain/video_renderer.dart';
import '../features/components/data/component_repository_impl.dart';
import '../features/components/domain/component_repository.dart';
import '../features/documents/data/document_repository_impl.dart';
import '../features/documents/data/local_notification_scheduler.dart';
import '../features/documents/domain/document_repository.dart';
import '../features/documents/domain/notification_scheduler.dart';
import '../features/trips/data/trip_media_repository.dart';
import '../features/trips/data/trip_repository.dart';
import '../features/trips/domain/trip_media.dart';
import '../features/trips/domain/trip_repository.dart';

final apiProvider = Provider<Api>((ref) => Api());

final databaseProvider = Provider<AppDatabase>((ref) => appDatabase);

final syncQueueServiceProvider = Provider<SyncQueueService>(
  (ref) =>
      SyncQueueService(ref.watch(databaseProvider), ref.watch(apiProvider)),
);

final vehicleRepositoryProvider = Provider<VehicleRepository>(
  (ref) => DriftVehicleRepository(
    ref.watch(databaseProvider),
    ref.watch(apiProvider),
    ref.watch(syncQueueServiceProvider),
  ),
);

final fuelRepositoryProvider = Provider<FuelRepository>(
  (ref) => DriftFuelRepository(
    ref.watch(databaseProvider),
    ref.watch(apiProvider),
    ref.watch(syncQueueServiceProvider),
  ),
);

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>(
  (ref) => DriftMaintenanceRepository(
    ref.watch(databaseProvider),
    ref.watch(apiProvider),
    ref.watch(syncQueueServiceProvider),
  ),
);

final tripRepositoryProvider = Provider<TripRepository>(
  (ref) => DriftTripRepository(
    ref.watch(databaseProvider),
    ref.watch(apiProvider),
    ref.watch(syncQueueServiceProvider),
  ),
);

final tripMediaRepositoryProvider = Provider<TripMediaRepository>(
  (ref) => DriftTripMediaRepository(ref.watch(databaseProvider)),
);

final rideSharingRepositoryProvider = Provider<RideSharingRepository>(
  (ref) => DriftRideSharingRepository(
    ref.watch(databaseProvider),
    ref.watch(apiProvider),
  ),
);

final rideVideoRendererProvider = Provider<RideVideoRenderer>(
  (ref) => PlatformRideVideoRenderer(),
);

final rideVideoServiceProvider = Provider<RideVideoService>(
  (ref) => RideVideoService(ref.watch(rideVideoRendererProvider)),
);

final overviewRepositoryProvider = Provider<OverviewRepository>(
  (ref) => DriftOverviewRepository(
    ref.watch(vehicleRepositoryProvider),
    ref.watch(maintenanceRepositoryProvider),
    ref.watch(fuelRepositoryProvider),
    ref.watch(apiProvider),
  ),
);

final documentNotificationSchedulerProvider =
    Provider<DocumentNotificationScheduler>(
      (ref) => LocalDocumentNotificationScheduler(),
    );

final documentRepositoryProvider = Provider<DocumentRepository>(
  (ref) => DriftDocumentRepository(
    ref.watch(databaseProvider),
    ref.watch(documentNotificationSchedulerProvider),
  ),
);

final componentRepositoryProvider = Provider<ComponentRepository>(
  (ref) => DriftComponentRepository(ref.watch(databaseProvider)),
);

final authGateProvider = FutureProvider<bool>((ref) async {
  final token = await ref.watch(apiProvider).readToken();
  return token != null && token.isNotEmpty;
});
