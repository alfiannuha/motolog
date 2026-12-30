import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/api.dart';
import 'package:motolog/app/app_providers.dart';
import 'package:motolog/features/overview/application/overview_provider.dart';
import 'package:motolog/features/overview/domain/overview_repository.dart';
import 'package:motolog/models.dart';

VehicleOverview _overview({int fuelCount = 1}) => VehicleOverview(
  parts: const [],
  history: const [],
  fuel: List.generate(
    fuelCount,
    (i) => FuelLog(
      id: 'f$i',
      vehicleId: 'v1',
      logDate: '2026-12-01',
      odometer: 1000,
      liters: 1,
      pricePerLiter: 10000,
      totalCost: 10000,
      isFullTank: true,
      fuelType: 'Pertalite',
      notes: null,
    ),
  ),
  summary: null,
);

class _FakeOverviewRepository implements OverviewRepository {
  _FakeOverviewRepository({
    this.cachedResult,
    this.refreshError,
    this.refreshCompleter,
  });

  VehicleOverview? cachedResult;
  Object? refreshError;
  Completer<VehicleOverview>? refreshCompleter;

  @override
  Future<VehicleOverview?> cached(String vehicleId) async => cachedResult;

  @override
  Future<VehicleOverview> refresh(String vehicleId, {int months = 6}) async {
    if (refreshCompleter != null) return refreshCompleter!.future;
    if (refreshError != null) throw refreshError!;
    return cachedResult!;
  }
}

Future<ProviderContainer> _start(_FakeOverviewRepository repo) async {
  final container = ProviderContainer(
    overrides: [overviewRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(container.dispose);
  container.read(overviewProvider('v1'));
  return container;
}

void main() {
  test('shows cached overview first then replaces with fresh data', () async {
    final completer = Completer<VehicleOverview>();
    final repo = _FakeOverviewRepository(
      cachedResult: _overview(fuelCount: 1),
      refreshCompleter: completer,
    );
    final container = await _start(repo);
    await pumpEventQueue();
    var state = container.read(overviewProvider('v1'));
    expect(state.overview!.fuel, hasLength(1));
    expect(state.loading, isTrue);

    completer.complete(_overview(fuelCount: 2));
    await pumpEventQueue();
    state = container.read(overviewProvider('v1'));
    expect(state.overview!.fuel, hasLength(2));
    expect(state.loading, isFalse);
    expect(state.error, isNull);
  });

  test(
    'keeps cached overview when offline, shows error without cache',
    () async {
      final withCache = await _start(
        _FakeOverviewRepository(
          cachedResult: _overview(),
          refreshError: ApiException('offline'),
        ),
      );
      await pumpEventQueue();
      expect(withCache.read(overviewProvider('v1')).overview, isNotNull);
      expect(withCache.read(overviewProvider('v1')).error, isNull);

      final withoutCache = await _start(
        _FakeOverviewRepository(refreshError: ApiException('offline')),
      );
      await pumpEventQueue();
      expect(withoutCache.read(overviewProvider('v1')).overview, isNull);
      expect(withoutCache.read(overviewProvider('v1')).error, 'offline');
    },
  );

  test('unauthorized refresh flags the overview as locked', () async {
    final container = await _start(
      _FakeOverviewRepository(
        refreshError: ApiException('expired', unauthorized: true),
      ),
    );
    await pumpEventQueue();
    expect(container.read(overviewProvider('v1')).locked, isTrue);
  });
}
