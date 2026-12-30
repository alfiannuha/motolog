enum TripMediaType { image, video }

class TripMedia {
  const TripMedia({
    required this.id,
    required this.tripId,
    required this.type,
    required this.path,
    required this.createdAtMs,
  });

  final String id;
  final String tripId;
  final TripMediaType type;
  final String path;
  final int createdAtMs;
}

abstract class TripMediaRepository {
  Future<List<TripMedia>> list(String tripId);
  Future<TripMedia> addFile({
    required String tripId,
    required String sourcePath,
    required TripMediaType type,
  });
  Future<void> delete(TripMedia media);
}
