import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api.dart';
import '../../../app/app_providers.dart';
import '../domain/overview_repository.dart';

class OverviewState {
  const OverviewState({
    this.overview,
    this.error,
    this.loading = false,
    this.locked = false,
  });

  final VehicleOverview? overview;
  final String? error;
  final bool loading;
  final bool locked;

  OverviewState copyWith({
    VehicleOverview? overview,
    String? error,
    bool clearError = false,
    bool? loading,
    bool? locked,
  }) {
    return OverviewState(
      overview: overview ?? this.overview,
      error: clearError ? null : (error ?? this.error),
      loading: loading ?? this.loading,
      locked: locked ?? this.locked,
    );
  }
}

class OverviewNotifier extends Notifier<OverviewState> {
  OverviewNotifier(this.vehicleId);

  final String vehicleId;
  bool _started = false;

  @override
  OverviewState build() {
    if (!_started) {
      _started = true;
      Future.microtask(load);
    }
    return const OverviewState();
  }

  Future<void> load() async {
    final repository = ref.read(overviewRepositoryProvider);
    state = state.copyWith(loading: true, clearError: true);
    VehicleOverview? cached;
    try {
      cached = await repository.cached(vehicleId);
      if (!ref.mounted) return;
      if (cached != null) {
        state = OverviewState(
          overview: cached,
          loading: true,
          locked: state.locked,
        );
      }
    } catch (_) {
      // Ignore cache read errors; refresh below surfaces real failures.
    }
    try {
      final fresh = await repository.refresh(vehicleId);
      if (!ref.mounted) return;
      state = OverviewState(overview: fresh, locked: state.locked);
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      if (error.unauthorized) {
        state = state.copyWith(loading: false, locked: true);
        return;
      }
      if (cached == null) {
        state = OverviewState(error: error.message, locked: state.locked);
      } else {
        state = OverviewState(overview: state.overview, locked: state.locked);
      }
    } catch (_) {
      if (!ref.mounted) return;
      if (cached == null) {
        state = OverviewState(
          error: 'Tidak bisa memuat ringkasan kendaraan.',
          locked: state.locked,
        );
      } else {
        state = OverviewState(overview: state.overview, locked: state.locked);
      }
    }
  }
}

final overviewProvider =
    NotifierProvider.family<OverviewNotifier, OverviewState, String>(
      OverviewNotifier.new,
    );
