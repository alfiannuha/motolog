import '../../../logic/health.dart';
import '../../../models.dart';

abstract class VehicleRepository {
  Stream<List<Vehicle>> watchAll();
  Future<List<Vehicle>> cached();
  Future<List<Vehicle>> refresh();
  Future<List<PartStatus>> cachedParts(String vehicleId);
  Future<List<PartStatus>> refreshDetail(String vehicleId);
  Future<Vehicle> create({
    required String name,
    required String licensePlate,
    required String vehicleType,
    String? transmissionType,
    required String manufactureYear,
    required String currentOdometer,
  });
  Future<Vehicle> updateOdometer({
    required String vehicleId,
    required String odometer,
    bool confirmSpike = false,
  });
  Future<Vehicle> correctOdometer({
    required String vehicleId,
    required String correctedOdometer,
    required String reason,
  });
  Future<VehicleDocuments> cachedDocuments(String vehicleId);
  Future<VehicleDocuments> refreshDocuments(String vehicleId);
  Future<VehicleDocuments> updateDocuments({
    required String vehicleId,
    required VehicleDocuments documents,
  });
  Future<VehicleSpec?> cachedSpec(String vehicleId);
  Future<VehicleSpec?> refreshSpec(String vehicleId);
  Future<VehicleSpec> updateSpec({
    required String vehicleId,
    required VehicleSpec spec,
  });
  Future<List<TrustedWorkshop>> cachedWorkshops(String vehicleId);
  Future<List<TrustedWorkshop>> refreshWorkshops(String vehicleId);
  Future<TrustedWorkshop> createWorkshop({
    required String vehicleId,
    required String name,
    String? specialty,
    String? addressOrMapsUrl,
    String? phoneNumber,
    int rating = 5,
    String? notes,
  });
  Future<TrustedWorkshop> updateWorkshop({
    required String workshopId,
    required String vehicleId,
    required String name,
    String? specialty,
    String? addressOrMapsUrl,
    String? phoneNumber,
    int rating = 5,
    String? notes,
  });
  Future<void> deleteWorkshop({
    required String workshopId,
    required String vehicleId,
  });
  Future<List<VehicleComplaint>> cachedComplaints(
    String vehicleId, {
    bool includeResolved = false,
  });
  Future<List<VehicleComplaint>> refreshComplaints(
    String vehicleId, {
    bool includeResolved = false,
  });
  Future<VehicleComplaint> createComplaint({
    required String vehicleId,
    required String title,
    String symptomCategory = 'other',
    String severity = 'medium',
  });
  Future<VehicleComplaint> resolveComplaint({
    required String complaintId,
    required String vehicleId,
    required bool resolved,
    String? resolvedLogId,
  });
  Future<void> deleteComplaint({
    required String complaintId,
    required String vehicleId,
  });
  Future<void> delete(String vehicleId);
}
