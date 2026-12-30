import '../../../api.dart';
import '../../../models.dart';

abstract class RideSharingRepository {
  Future<List<RideShare>> cached(String tripId);
  Future<List<RideShare>> list(String tripId);
  Future<RideShare> create({
    required String tripId,
    required String title,
    required bool isPublic,
    required bool hideEndpoints,
    DateTime? expiresAt,
  });
  Future<RideShare> update({
    required String shareId,
    required String title,
    required bool isPublic,
    required bool hideEndpoints,
    DateTime? expiresAt,
  });
  Future<RideShare> revoke(String shareId);
  Future<SharedRide> fetchPublic(String token);
}

String rideShareUrl(String token) =>
    '${Api.baseUrl.replaceAll(RegExp(r'/$'), '')}/s/$token';
