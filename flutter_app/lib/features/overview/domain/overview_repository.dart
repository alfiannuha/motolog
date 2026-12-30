import '../../../logic/health.dart';
import '../../../models.dart';

class VehicleOverview {
  const VehicleOverview({
    required this.parts,
    required this.history,
    required this.fuel,
    this.summary,
  });

  final List<PartStatus> parts;
  final List<MaintenanceLog> history;
  final List<FuelLog> fuel;
  final ExpenseSummary? summary;
}

abstract class OverviewRepository {
  Future<VehicleOverview?> cached(String vehicleId);
  Future<VehicleOverview> refresh(String vehicleId, {int months = 6});
}
