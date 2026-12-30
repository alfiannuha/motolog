import '../../../logic/health.dart';
import '../../../models.dart';

abstract class MaintenanceRepository {
  Stream<List<MaintenanceLog>> watchForVehicle(String vehicleId);
  Future<List<MaintenanceLog>> cached(String vehicleId);
  Future<List<MaintenanceLog>> refresh(String vehicleId);
  Future<MaintenanceLog> create({
    required String vehicleId,
    required String serviceDate,
    required String odometer,
    required String workshopName,
    required String notes,
    required List<Map<String, dynamic>> items,
    bool confirmSpike = false,
  });
  Future<MaintenanceLog> update({
    required MaintenanceLog log,
    required String serviceDate,
    required String odometer,
    required String workshopName,
    required String notes,
    required List<Map<String, dynamic>> items,
    bool confirmSpike = false,
  });
  Future<void> delete(MaintenanceLog log);
  Future<PartStatus> createRule({
    required String vehicleId,
    required String partName,
    required String intervalKm,
    required String intervalMonths,
  });
  Future<PartStatus> updateRule({
    required String ruleId,
    required String vehicleId,
    required String partName,
    required String intervalKm,
    required String intervalMonths,
  });
  Future<void> deleteRule({required String ruleId, required String vehicleId});
}
