import '../../../models.dart';

abstract class FuelRepository {
  Stream<List<FuelLog>> watchForVehicle(String vehicleId);
  Future<List<FuelLog>> cached(String vehicleId);
  Future<List<FuelLog>> refresh(String vehicleId);
  Future<FuelLog> create({
    required String vehicleId,
    required String logDate,
    required String odometer,
    required String pricePerLiter,
    required String totalCost,
    required bool isFullTank,
    String? fuelType,
    String? notes,
  });
  Future<FuelLog> update({
    required FuelLog log,
    required String logDate,
    required String odometer,
    required String pricePerLiter,
    required String totalCost,
    required bool isFullTank,
    String? fuelType,
    String? notes,
  });
  Future<void> delete(FuelLog log);
}
