import '../../../logic/trip.dart';
import '../../../models.dart';

class TripsResult {
  const TripsResult(this.trips, {this.ready = true});
  final List<TripRecord> trips;
  final bool ready;
}

class RecordingSession {
  const RecordingSession({
    required this.id,
    required this.vehicleId,
    required this.startedAtMs,
    required this.points,
  });

  final String id;
  final String vehicleId;
  final int startedAtMs;
  final List<GpsPoint> points;
}

abstract class TripRepository {
  Future<String> startRecording({
    required String vehicleId,
    required int startedAtMs,
  });
  Future<void> addPoint(String sessionId, int sequence, GpsPoint point);
  Future<void> discardRecording(String sessionId);
  Future<TripRecord> finishRecording({
    required String sessionId,
    required String vehicleId,
    required int startedAtMs,
    required int endedAtMs,
    required List<GpsPoint> points,
  });
  Future<RecordingSession?> unfinishedRecording();
  Future<TripsResult> cached();
  Future<TripsResult> refresh();
}
