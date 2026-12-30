import '../../../api.dart';
import '../../../logic/analytics.dart';
import '../../../logic/health.dart';
import '../../../models.dart';
import '../../garage/domain/vehicle_repository.dart';
import '../../service/domain/fuel_repository.dart';
import '../../service/domain/maintenance_repository.dart';
import '../domain/overview_repository.dart';

class DriftOverviewRepository implements OverviewRepository {
  DriftOverviewRepository(
    this._vehicles,
    this._maintenance,
    this._fuel,
    this._api,
  );

  final VehicleRepository _vehicles;
  final MaintenanceRepository _maintenance;
  final FuelRepository _fuel;
  final Api _api;

  @override
  Future<VehicleOverview?> cached(String vehicleId) async {
    final vehicles = await _vehicles.cached();
    Vehicle? vehicle;
    for (final item in vehicles) {
      if (item.id == vehicleId) {
        vehicle = item;
        break;
      }
    }
    if (vehicle == null) return null;
    final parts = await _vehicles.cachedParts(vehicleId);
    final history = await _maintenance.cached(vehicleId);
    final fuel = await _fuel.cached(vehicleId);
    return VehicleOverview(
      parts: parts,
      history: history,
      fuel: fuel,
      summary: buildSummaryFromLogs(history, vehicle.currentOdometer),
    );
  }

  @override
  Future<VehicleOverview> refresh(String vehicleId, {int months = 6}) async {
    final results = await Future.wait([
      _vehicles.refreshDetail(vehicleId),
      _maintenance.refresh(vehicleId),
      _fuel.refresh(vehicleId),
    ]);
    final parts = results[0] as List<PartStatus>;
    final history = results[1] as List<MaintenanceLog>;
    final fuel = results[2] as List<FuelLog>;
    ExpenseSummary? summary;
    try {
      final summaryData = await _api.call('analytics.summary', {
        'vehicleId': vehicleId,
        'months': months,
      });
      final map = summaryData as Map<String, dynamic>?;
      summary = map == null ? null : ExpenseSummary.fromJson(map);
    } on ApiException catch (error) {
      if (error.unauthorized) rethrow;
      // Analytics is optional: keep fresh parts/history/fuel and compute the
      // summary locally from the logs we already refreshed.
      final vehicles = await _vehicles.cached();
      var odometer = 0;
      for (final vehicle in vehicles) {
        if (vehicle.id == vehicleId) {
          odometer = vehicle.currentOdometer;
          break;
        }
      }
      summary = buildSummaryFromLogs(history, odometer, months: months);
    }
    return VehicleOverview(
      parts: parts,
      history: history,
      fuel: fuel,
      summary: summary,
    );
  }
}
