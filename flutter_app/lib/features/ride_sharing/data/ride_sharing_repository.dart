import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../api.dart';
import '../../../core/database/app_database.dart';
import '../../../logic/trip.dart';
import '../../../models.dart';
import '../domain/ride_sharing_repository.dart';

class DriftRideSharingRepository implements RideSharingRepository {
  DriftRideSharingRepository(this._db, this._api);

  final AppDatabase _db;
  final Api _api;

  @override
  Future<List<RideShare>> cached(String tripId) async {
    final rows =
        await (_db.select(_db.rideShares)
              ..where((row) => row.tripId.equals(tripId))
              ..orderBy([(row) => OrderingTerm.desc(row.createdAt)]))
            .get();
    return rows.map(_toModel).toList();
  }

  @override
  Future<List<RideShare>> list(String tripId) async {
    final raw = await _api.call('shares.list', {'tripId': tripId});
    final maps = ((raw as List?) ?? const [])
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .toList();
    final shares = maps.map(RideShare.fromJson).toList();
    await _db.transaction(() async {
      await (_db.delete(
        _db.rideShares,
      )..where((row) => row.tripId.equals(tripId))).go();
      for (final map in maps) {
        await _cache(map);
      }
    });
    return shares;
  }

  @override
  Future<RideShare> create({
    required String tripId,
    required String title,
    required bool isPublic,
    required bool hideEndpoints,
    DateTime? expiresAt,
  }) async {
    final raw = await _api.call('shares.create', {
      'tripId': tripId,
      'title': title,
      'isPublic': isPublic,
      'hideEndpoints': hideEndpoints,
      'expiresAt': expiresAt?.toUtc().toIso8601String(),
    });
    final map = (raw as Map).cast<String, dynamic>();
    await _cache(map);
    return RideShare.fromJson(map);
  }

  @override
  Future<RideShare> update({
    required String shareId,
    required String title,
    required bool isPublic,
    required bool hideEndpoints,
    DateTime? expiresAt,
  }) async {
    final raw = await _api.call('shares.update', {
      'shareId': shareId,
      'title': title,
      'isPublic': isPublic,
      'hideEndpoints': hideEndpoints,
      'expiresAt': expiresAt?.toUtc().toIso8601String(),
    });
    final map = (raw as Map).cast<String, dynamic>();
    await _cache(map);
    return RideShare.fromJson(map);
  }

  @override
  Future<RideShare> revoke(String shareId) async {
    final raw = await _api.call('shares.revoke', {'shareId': shareId});
    final map = (raw as Map).cast<String, dynamic>();
    await _cache(map);
    return RideShare.fromJson(map);
  }

  @override
  Future<SharedRide> fetchPublic(String token) async {
    final raw = await _api.getPublic('/s/$token?format=json');
    return SharedRide.fromJson((raw as Map).cast<String, dynamic>());
  }

  Future<void> _cache(Map<String, dynamic> map) async {
    final share = RideShare.fromJson(map);
    if (share.id.isEmpty) return;
    await _db
        .into(_db.rideShares)
        .insertOnConflictUpdate(
          RideSharesCompanion(
            id: Value(share.id),
            tripId: Value(share.tripId),
            token: Value(share.token),
            title: Value(share.title),
            isPublic: Value(share.isPublic),
            hideEndpoints: Value(share.hideEndpoints),
            expiresAt: Value(share.expiresAt),
            revokedAt: Value(share.revokedAt),
            routePointsJson: Value(
              jsonEncode(share.routePoints.map((p) => p.toJson()).toList()),
            ),
            distanceM: Value(share.distanceM.toDouble()),
            durationS: Value(share.durationS),
            avgSpeedKmh: Value(share.avgSpeedKmh),
            maxSpeedKmh: Value(share.maxSpeedKmh),
            startedAt: Value(share.startedAt),
            endedAt: Value(share.endedAt),
            createdAt: Value(share.createdAt),
          ),
        );
  }

  RideShare _toModel(RideShareRow row) {
    List<GpsPoint> points = const [];
    try {
      points = ((jsonDecode(row.routePointsJson) as List?) ?? const [])
          .whereType<Map>()
          .map((item) => GpsPoint.fromJson(item.cast<String, dynamic>()))
          .toList();
    } catch (_) {
      points = const [];
    }
    return RideShare(
      id: row.id,
      tripId: row.tripId,
      token: row.token,
      title: row.title,
      isPublic: row.isPublic,
      hideEndpoints: row.hideEndpoints,
      routePoints: points,
      distanceM: row.distanceM.round(),
      durationS: row.durationS,
      avgSpeedKmh: row.avgSpeedKmh,
      maxSpeedKmh: row.maxSpeedKmh,
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      expiresAt: row.expiresAt,
      revokedAt: row.revokedAt,
      createdAt: row.createdAt,
    );
  }
}
