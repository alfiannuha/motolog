import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:motolog/api.dart';
import 'package:motolog/app/app_providers.dart';
import 'package:motolog/components/animated_nav_bar.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/core/sync/sync_conflicts_provider.dart';
import 'package:motolog/app/router.dart';
import 'package:motolog/features/garage/application/vehicles_provider.dart';
import 'package:motolog/features/garage/domain/vehicle_repository.dart';
import 'package:motolog/features/overview/domain/overview_repository.dart';
import 'package:motolog/features/trips/domain/trip_repository.dart';
import 'package:motolog/logic/health.dart';
import 'package:motolog/logic/trip.dart';
import 'package:motolog/models.dart';

Vehicle _vehicle(String id, String name) => Vehicle(
  id: id,
  name: name,
  licensePlate: 'B 1',
  vehicleType: 'motorcycle',
  transmissionType: 'matic',
  manufactureYear: 2023,
  currentOdometer: 1000,
  estimatedOdometer: null,
  taxDueDate: null,
  plateDueDate: null,
  lastServiceDate: null,
  lastTotalCost: 0,
  logCount: 0,
);

class _FakeVehicleRepository implements VehicleRepository {
  _FakeVehicleRepository({
    this.cachedVehicles = const [],
    this.refreshVehicles = const [],
    this.refreshError,
  });

  List<Vehicle> cachedVehicles;
  List<Vehicle> refreshVehicles;
  Object? refreshError;
  final createdNames = <String>[];
  final deletedIds = <String>[];

  @override
  Future<List<Vehicle>> cached() async {
    return cachedVehicles;
  }

  @override
  Future<List<Vehicle>> refresh() async {
    if (refreshError != null) throw refreshError!;
    return refreshVehicles;
  }

  @override
  Stream<List<Vehicle>> watchAll() => Stream.value(cachedVehicles);

  @override
  Future<List<PartStatus>> cachedParts(String vehicleId) async => const [];

  @override
  Future<List<PartStatus>> refreshDetail(String vehicleId) async => const [];

  @override
  Future<Vehicle> create({
    required String name,
    required String licensePlate,
    required String vehicleType,
    String? transmissionType,
    required String manufactureYear,
    required String currentOdometer,
  }) async {
    createdNames.add(name);
    return _vehicle('new', name);
  }

  @override
  Future<Vehicle> updateOdometer({
    required String vehicleId,
    required String odometer,
    bool confirmSpike = false,
  }) async => _vehicle(vehicleId, 'Updated');

  @override
  Future<Vehicle> correctOdometer({
    required String vehicleId,
    required String correctedOdometer,
    required String reason,
  }) async => _vehicle(vehicleId, 'Updated');

  @override
  Future<VehicleDocuments> cachedDocuments(String vehicleId) async =>
      const VehicleDocuments();

  @override
  Future<VehicleDocuments> refreshDocuments(String vehicleId) async =>
      const VehicleDocuments();

  @override
  Future<VehicleDocuments> updateDocuments({
    required String vehicleId,
    required VehicleDocuments documents,
  }) async => documents;

  @override
  Future<VehicleSpec?> cachedSpec(String vehicleId) async => null;

  @override
  Future<VehicleSpec?> refreshSpec(String vehicleId) async => null;

  @override
  Future<VehicleSpec> updateSpec({
    required String vehicleId,
    required VehicleSpec spec,
  }) async => spec;

  @override
  Future<List<TrustedWorkshop>> cachedWorkshops(String vehicleId) async =>
      const [];

  @override
  Future<List<TrustedWorkshop>> refreshWorkshops(String vehicleId) async =>
      const [];

  @override
  Future<TrustedWorkshop> createWorkshop({
    required String vehicleId,
    required String name,
    String? specialty,
    String? addressOrMapsUrl,
    String? phoneNumber,
    int rating = 5,
    String? notes,
  }) async => TrustedWorkshop(
    id: 'w1',
    vehicleId: vehicleId,
    name: name,
    specialty: specialty,
    addressOrMapsUrl: addressOrMapsUrl,
    phoneNumber: phoneNumber,
    rating: rating,
    notes: notes,
  );

  @override
  Future<TrustedWorkshop> updateWorkshop({
    required String workshopId,
    required String vehicleId,
    required String name,
    String? specialty,
    String? addressOrMapsUrl,
    String? phoneNumber,
    int rating = 5,
    String? notes,
  }) async => TrustedWorkshop(
    id: workshopId,
    vehicleId: vehicleId,
    name: name,
    specialty: specialty,
    addressOrMapsUrl: addressOrMapsUrl,
    phoneNumber: phoneNumber,
    rating: rating,
    notes: notes,
  );

  @override
  Future<void> deleteWorkshop({
    required String workshopId,
    required String vehicleId,
  }) async {}

  @override
  Future<List<VehicleComplaint>> cachedComplaints(
    String vehicleId, {
    bool includeResolved = false,
  }) async => const [];

  @override
  Future<List<VehicleComplaint>> refreshComplaints(
    String vehicleId, {
    bool includeResolved = false,
  }) async => const [];

  @override
  Future<VehicleComplaint> createComplaint({
    required String vehicleId,
    required String title,
    String symptomCategory = 'other',
    String severity = 'medium',
  }) async => VehicleComplaint(
    id: 'c1',
    vehicleId: vehicleId,
    title: title,
    symptomCategory: symptomCategory,
    severity: severity,
  );

  @override
  Future<VehicleComplaint> resolveComplaint({
    required String complaintId,
    required String vehicleId,
    required bool resolved,
    String? resolvedLogId,
  }) async => VehicleComplaint(
    id: complaintId,
    vehicleId: vehicleId,
    title: 'Keluhan',
    isResolved: resolved,
    resolvedLogId: resolvedLogId,
  );

  @override
  Future<void> deleteComplaint({
    required String complaintId,
    required String vehicleId,
  }) async {}

  @override
  Future<void> delete(String vehicleId) async {
    deletedIds.add(vehicleId);
    cachedVehicles = cachedVehicles.where((v) => v.id != vehicleId).toList();
    refreshVehicles = refreshVehicles.where((v) => v.id != vehicleId).toList();
  }
}

class _FakeOverviewRepository implements OverviewRepository {
  _FakeOverviewRepository({this.value});

  final VehicleOverview? value;

  @override
  Future<VehicleOverview?> cached(String vehicleId) async => value;

  @override
  Future<VehicleOverview> refresh(String vehicleId, {int months = 6}) async =>
      value ?? const VehicleOverview(parts: [], history: [], fuel: []);
}

class _FakeTripRepository implements TripRepository {
  @override
  Future<TripsResult> cached() async => const TripsResult([]);

  @override
  Future<TripsResult> refresh() async => const TripsResult([]);

  @override
  Future<RecordingSession?> unfinishedRecording() async => null;

  @override
  Future<String> startRecording({
    required String vehicleId,
    required int startedAtMs,
  }) async => 'session';

  @override
  Future<void> addPoint(String sessionId, int sequence, GpsPoint point) async {}

  @override
  Future<void> discardRecording(String sessionId) async {}

  @override
  Future<TripRecord> finishRecording({
    required String sessionId,
    required String vehicleId,
    required int startedAtMs,
    required int endedAtMs,
    required List<GpsPoint> points,
  }) async => throw UnimplementedError();
}

class _FakeApi extends Api {
  _FakeApi({this.loginError});

  final ApiException? loginError;
  String? savedToken;

  @override
  Future<dynamic> call(
    String method, [
    Map<String, dynamic> params = const {},
  ]) async {
    if (loginError != null) throw loginError!;
    return {'token': 'tok-123'};
  }

  @override
  Future<void> saveToken(String token) async {
    savedToken = token;
  }
}

Future<ProviderContainer> _start(_FakeVehicleRepository repo) async {
  final container = ProviderContainer(
    overrides: [vehicleRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(container.dispose);
  container.read(vehiclesProvider);
  await pumpEventQueue();
  return container;
}

void main() {
  test(
    'loads cached vehicles first then replaces with refreshed list',
    () async {
      final repo = _FakeVehicleRepository(
        cachedVehicles: [_vehicle('v1', 'Cached')],
        refreshVehicles: [_vehicle('v2', 'Fresh'), _vehicle('v1', 'Renamed')],
      );
      final container = await _start(repo);
      final state = container.read(vehiclesProvider);
      expect(state.vehicles!.map((v) => v.name), ['Fresh', 'Renamed']);
      expect(state.activeVehicleId, 'v1');
      expect(state.error, isNull);

      container.read(vehiclesProvider.notifier).selectVehicle('v2');
      expect(container.read(vehiclesProvider).activeVehicleId, 'v2');

      repo.cachedVehicles = [];
      repo.refreshVehicles = [_vehicle('v1', 'Renamed')];
      await container.read(vehiclesProvider.notifier).load();
      expect(container.read(vehiclesProvider).activeVehicleId, 'v1');
    },
  );

  test(
    'keeps cached vehicles when offline, shows error only without cache',
    () async {
      final cachedRepo = _FakeVehicleRepository(
        cachedVehicles: [_vehicle('v1', 'Cached')],
        refreshError: ApiException('offline'),
      );
      final withCache = await _start(cachedRepo);
      expect(withCache.read(vehiclesProvider).vehicles, hasLength(1));
      expect(withCache.read(vehiclesProvider).error, isNull);

      final emptyRepo = _FakeVehicleRepository(
        refreshError: ApiException('offline'),
      );
      final withoutCache = await _start(emptyRepo);
      expect(withoutCache.read(vehiclesProvider).vehicles, isNull);
      expect(withoutCache.read(vehiclesProvider).error, 'offline');
    },
  );

  test('unauthorized refresh flags the session as locked', () async {
    final repo = _FakeVehicleRepository(
      refreshError: ApiException('expired', unauthorized: true),
    );
    final container = await _start(repo);
    expect(container.read(vehiclesProvider).locked, isTrue);
  });

  test('router exposes gate, pin, sos and the five-tab shell', () {
    final shell = appRouter.configuration.routes
        .whereType<StatefulShellRoute>()
        .single;
    expect(shell.branches, hasLength(5));
    final serviceRoutes = shell.branches[3].routes.whereType<GoRoute>().map(
      (route) => route.path,
    );
    expect(serviceRoutes, containsAll(['/service', '/vehicle/:id']));
    final paths = appRouter.configuration.routes
        .whereType<GoRoute>()
        .map((route) => route.path)
        .toSet();
    expect(
      paths,
      containsAll([
        '/sos',
        '/troubleshooting',
        '/troubleshooting/:flowId',
        '/nearby/:category',
      ]),
    );
  });
  testWidgets('gate routes into the shell and bottom nav switches tabs', (
    tester,
  ) async {
    final repo = _FakeVehicleRepository(
      cachedVehicles: [_vehicle('v1', 'Vario')],
      refreshVehicles: [_vehicle('v1', 'Vario')],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          vehicleRepositoryProvider.overrideWithValue(repo),
          overviewRepositoryProvider.overrideWithValue(
            _FakeOverviewRepository(),
          ),
          authGateProvider.overrideWith((ref) async => true),
          syncConflictsProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
          syncQueueProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
        ],
        child: MaterialApp.router(routerConfig: appRouter),
      ),
    );
    await tester.pump();
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(find.byType(AnimatedNavBar), findsOneWidget);
    await tester.tap(find.text('Garasi'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Garasi'), findsWidgets);
  });

  testWidgets('vehicle route renders vehicle and shared overview parts', (
    tester,
  ) async {
    final repo = _FakeVehicleRepository(
      cachedVehicles: [_vehicle('v1', 'Vario')],
      refreshVehicles: [_vehicle('v1', 'Vario')],
    );
    final overviewRepo = _FakeOverviewRepository(
      value: VehicleOverview(
        parts: [
          PartStatus(
            rule: HealthRuleInput(
              ruleId: 'r1',
              partName: 'Oli Mesin',
              intervalKm: 2000,
              intervalMonths: 2,
              lastServiceOdometer: 900,
              lastServiceDate: '2026-12-01',
            ),
            status: 'healthy',
            remainingKm: 100,
            remainingDays: 10,
            percentageRemaining: 80,
          ),
        ],
        history: const [],
        fuel: const [],
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          vehicleRepositoryProvider.overrideWithValue(repo),
          overviewRepositoryProvider.overrideWithValue(overviewRepo),
          authGateProvider.overrideWith((ref) async => true),
          syncConflictsProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
          syncQueueProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
        ],
        child: MaterialApp.router(routerConfig: appRouter),
      ),
    );
    await tester.pump();
    appRouter.go('/vehicle/v1');
    await tester.pumpAndSettle();
    expect(find.text('Vario'), findsWidgets);
    expect(find.text('Oli Mesin'), findsOneWidget);
    expect(find.text('Komponen'), findsOneWidget);
  });

  testWidgets('garage add form saves through the repository provider', (
    tester,
  ) async {
    final repo = _FakeVehicleRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          vehicleRepositoryProvider.overrideWithValue(repo),
          overviewRepositoryProvider.overrideWithValue(
            _FakeOverviewRepository(),
          ),
          authGateProvider.overrideWith((ref) async => true),
          syncConflictsProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
          syncQueueProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
        ],
        child: MaterialApp.router(routerConfig: appRouter),
      ),
    );
    await tester.pump();
    appRouter.go('/garage');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah kendaraan'), findsWidgets);
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Vario Baru');
    await tester.enterText(fields.at(1), 'B 123');
    await tester.enterText(fields.at(2), '2023');
    await tester.enterText(fields.at(3), '1000');
    await tester.ensureVisible(find.text('Simpan kendaraan'));
    await tester.tap(find.text('Simpan kendaraan'));
    await tester.pumpAndSettle();
    expect(repo.createdNames, contains('Vario Baru'));
  });

  testWidgets('rides route reads vehicles and trips from providers', (
    tester,
  ) async {
    final repo = _FakeVehicleRepository(
      cachedVehicles: [_vehicle('v1', 'Vario')],
      refreshVehicles: [_vehicle('v1', 'Vario')],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          vehicleRepositoryProvider.overrideWithValue(repo),
          tripRepositoryProvider.overrideWithValue(_FakeTripRepository()),
          overviewRepositoryProvider.overrideWithValue(
            _FakeOverviewRepository(),
          ),
          authGateProvider.overrideWith((ref) async => true),
          syncConflictsProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
          syncQueueProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
        ],
        child: MaterialApp.router(routerConfig: appRouter),
      ),
    );
    await tester.pump();
    appRouter.go('/rides');
    await tester.pumpAndSettle();
    expect(find.text('Rekam perjalanan'), findsOneWidget);
    expect(find.text('Vario'), findsOneWidget);
  });

  testWidgets('pin screen logs in through apiProvider', (tester) async {
    final auth = _FakeApi(loginError: ApiException('PIN salah'));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [apiProvider.overrideWithValue(auth)],
        child: MaterialApp.router(routerConfig: appRouter),
      ),
    );
    await tester.pump();
    appRouter.go('/pin');
    await tester.pumpAndSettle();
    for (final digit in ['1', '2', '3', '4', '5', '6']) {
      await tester.tap(find.text(digit));
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('PIN salah'), findsOneWidget);
    expect(auth.savedToken, isNull);
  });

  testWidgets('vehicle menu deletes through the repository provider', (
    tester,
  ) async {
    final repo = _FakeVehicleRepository(
      cachedVehicles: [_vehicle('v1', 'Vario')],
      refreshVehicles: [_vehicle('v1', 'Vario')],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          vehicleRepositoryProvider.overrideWithValue(repo),
          overviewRepositoryProvider.overrideWithValue(
            _FakeOverviewRepository(),
          ),
          authGateProvider.overrideWith((ref) async => true),
          syncConflictsProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
          syncQueueProvider.overrideWith(
            (ref) => Stream.value(const <SyncQueueRow>[]),
          ),
        ],
        child: MaterialApp.router(routerConfig: appRouter),
      ),
    );
    await tester.pump();
    appRouter.go('/vehicle/v1');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu kendaraan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus kendaraan'));
    await tester.pumpAndSettle();
    expect(find.text('Hapus kendaraan?'), findsOneWidget);
    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    expect(repo.deletedIds, ['v1']);
  });
}
