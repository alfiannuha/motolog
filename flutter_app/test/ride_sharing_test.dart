import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:motolog/api.dart';
import 'package:motolog/app/app_providers.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/features/ride_sharing/data/ride_sharing_repository.dart';
import 'package:motolog/features/ride_sharing/domain/gpx.dart';
import 'package:motolog/features/ride_sharing/domain/ride_sharing_repository.dart';
import 'package:motolog/logic/trip.dart';
import 'package:motolog/models.dart';
import 'package:motolog/screens/shared_route_screen.dart';

List<GpsPoint> _route() {
  final start = DateTime.utc(2026, 12, 1).millisecondsSinceEpoch;
  return [
    GpsPoint(lat: -6.2000, lng: 106.8000, timestampMs: start),
    GpsPoint(lat: -6.2100, lng: 106.8100, timestampMs: start + 60000),
    GpsPoint(lat: -6.2200, lng: 106.8200, timestampMs: start + 120000),
    GpsPoint(lat: -6.2300, lng: 106.8300, timestampMs: start + 180000),
    GpsPoint(lat: -6.2400, lng: 106.8400, timestampMs: start + 240000),
  ];
}

Map<String, dynamic> _shareJson({
  String id = 'share-1',
  String token = 'tok_abcdefghijklmnopqrstuvwxyz',
  bool isPublic = true,
  bool hideEndpoints = true,
  String? expiresAt,
  String? revokedAt,
}) => {
  'id': id,
  'trip_id': 'trip-1',
  'token': token,
  'title': 'Trip <Malam>',
  'is_public': isPublic,
  'hide_endpoints': hideEndpoints,
  'expires_at': expiresAt,
  'revoked_at': revokedAt,
  'route_points': _route().take(3).map((p) => p.toJson()).toList(),
  'distance_m': 12500,
  'duration_s': 1800,
  'avg_speed_kmh': 25.0,
  'max_speed_kmh': 62.5,
  'started_at': '2026-12-01T10:00:00.000Z',
  'ended_at': '2026-12-01T10:30:00.000Z',
  'created_at': '2026-12-01T11:00:00.000Z',
};

Map<String, dynamic> _publicJson() => Map.of(_shareJson())
  ..remove('id')
  ..remove('trip_id')
  ..remove('token')
  ..remove('revoked_at');

void main() {
  test(
    'GPX export contains valid track points, segments and escaped title',
    () {
      final start = DateTime.utc(2026, 12, 1).millisecondsSinceEpoch;
      final points = [
        GpsPoint(lat: -6.2, lng: 106.8, timestampMs: start),
        GpsPoint(lat: -6.21, lng: 106.81, timestampMs: start + 30000),
        // Gap > 60s starts a new segment.
        GpsPoint(lat: -6.22, lng: 106.82, timestampMs: start + 180000),
        // Invalid coordinate is dropped.
        GpsPoint(lat: 95, lng: 106.82, timestampMs: start + 200000),
      ];
      final gpx = buildRideGpx(title: 'Ride & <Fun>', points: points);
      expect(gpx, contains('<?xml version="1.0" encoding="UTF-8"?>'));
      expect(gpx, contains('<name>Ride &amp; &lt;Fun&gt;</name>'));
      expect('<trkseg>'.allMatches(gpx).length, 2);
      expect('<trkpt '.allMatches(gpx).length, 3);
      expect(gpx, contains('lat="-6.200000" lon="106.800000"'));
      expect(gpx, contains('<time>2026-12-01T00:00:00.000Z</time>'));
    },
  );

  test(
    'sharedRoutePoints trims endpoints and hideEndpoints trims one more layer',
    () {
      final points = _route();
      final visible = sharedRoutePoints(points, hideEndpoints: false);
      final hidden = sharedRoutePoints(points, hideEndpoints: true);
      expect(visible.length, lessThan(points.length));
      expect(hidden.length, lessThanOrEqualTo(visible.length));
    },
  );

  test('RideShare status respects private, public, expired and revoked', () {
    final now = DateTime.utc(2026, 12, 2);
    final privateShare = RideShare.fromJson(_shareJson(isPublic: false));
    expect(privateShare.statusAt(now), 'private');
    final publicShare = RideShare.fromJson(_shareJson());
    expect(publicShare.statusAt(now), 'public');
    final expired = RideShare.fromJson(
      _shareJson(expiresAt: '2026-12-01T12:00:00.000Z'),
    );
    expect(expired.statusAt(now), 'expired');
    final revoked = RideShare.fromJson(
      _shareJson(revokedAt: '2026-12-01T12:00:00.000Z'),
    );
    expect(revoked.statusAt(now), 'revoked');
  });

  test(
    'repository creates, caches, lists, revokes and fetches public share',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final calls = <String>[];
      final api = Api(
        readToken: () async => 'pin',
        client: MockClient((request) async {
          if (request.method == 'GET') {
            calls.add('GET ${request.url.path}');
            if (request.url.queryParameters['format'] != 'json') {
              return http.Response('not json', 200);
            }
            return http.Response(
              jsonEncode({'ok': true, 'data': _publicJson()}),
              200,
              headers: {'content-type': 'application/json'},
            );
          }
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final method = body['method'] as String;
          calls.add(method);
          return switch (method) {
            'shares.create' => http.Response(
              jsonEncode({'ok': true, 'data': _shareJson()}),
              200,
            ),
            'shares.list' => http.Response(
              jsonEncode({
                'ok': true,
                'data': [_shareJson()],
              }),
              200,
            ),
            'shares.revoke' => http.Response(
              jsonEncode({
                'ok': true,
                'data': _shareJson(revokedAt: '2026-12-01T12:00:00.000Z'),
              }),
              200,
            ),
            _ => http.Response(
              jsonEncode({'ok': false, 'error': 'unknown'}),
              400,
            ),
          };
        }),
      );
      final repo = DriftRideSharingRepository(db, api);
      expect(await repo.cached('trip-1'), isEmpty);

      final created = await repo.create(
        tripId: 'trip-1',
        title: 'Trip <Malam>',
        isPublic: true,
        hideEndpoints: true,
        expiresAt: DateTime.utc(2026, 12, 31),
      );
      expect(created.token, 'tok_abcdefghijklmnopqrstuvwxyz');
      expect((await repo.cached('trip-1')).single.id, 'share-1');

      final listed = await repo.list('trip-1');
      expect(listed.single.title, 'Trip <Malam>');
      expect(listed.single.routePoints.length, 3);

      final revoked = await repo.revoke('share-1');
      expect(revoked.statusAt(DateTime.now()), 'revoked');
      expect((await repo.cached('trip-1')).single.revokedAt, isNotNull);

      final shared = await repo.fetchPublic('tok_abcdefghijklmnopqrstuvwxyz');
      expect(shared.distanceM, 12500);
      expect(shared.hideEndpoints, isTrue);
      expect(calls, [
        'shares.create',
        'shares.list',
        'shares.revoke',
        'GET /s/tok_abcdefghijklmnopqrstuvwxyz',
      ]);
    },
  );

  test('public fetch maps revoked/expired links to clear errors', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final api = Api(
      readToken: () async => 'pin',
      client: MockClient(
        (_) async => http.Response(
          jsonEncode({'ok': false, 'error': 'revoked'}),
          410,
          headers: {'content-type': 'application/json'},
        ),
      ),
    );
    final repo = DriftRideSharingRepository(db, api);
    await expectLater(
      repo.fetchPublic('tok_abcdefghijklmnopqrstuvwxyz'),
      throwsA(
        isA<ApiException>().having(
          (error) => error.message,
          'message',
          'Tautan sudah dicabut.',
        ),
      ),
    );
  });

  testWidgets('SharedRouteScreen shows route stats from public link', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          rideSharingRepositoryProvider.overrideWithValue(_FakePublicRepo()),
        ],
        child: const MaterialApp(home: SharedRouteScreen(token: 'token-1')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Rute Dibagikan'), findsOneWidget);
    expect(find.text('Trip Malam'), findsOneWidget);
    expect(find.text('12,5 km'), findsOneWidget);
    expect(find.text('30 m 0 d'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SharedRouteScreen shows revoked link error', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          rideSharingRepositoryProvider.overrideWithValue(
            _FakePublicRepo(error: true),
          ),
        ],
        child: const MaterialApp(home: SharedRouteScreen(token: 'token-1')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Tautan sudah dicabut.'), findsOneWidget);
    expect(find.text('Coba lagi'), findsOneWidget);
  });
}

class _FakePublicRepo implements RideSharingRepository {
  _FakePublicRepo({this.error = false});
  final bool error;

  @override
  Future<SharedRide> fetchPublic(String token) async {
    if (error) throw ApiException('Tautan sudah dicabut.');
    return SharedRide(
      title: 'Trip Malam',
      hideEndpoints: true,
      routePoints: _route().take(3).toList(),
      distanceM: 12500,
      durationS: 1800,
      avgSpeedKmh: 25,
      maxSpeedKmh: 62.5,
      startedAt: '2026-12-01T10:00:00.000Z',
      endedAt: '2026-12-01T10:30:00.000Z',
    );
  }

  @override
  Future<List<RideShare>> cached(String tripId) async => const [];
  @override
  Future<List<RideShare>> list(String tripId) async => const [];
  @override
  Future<RideShare> create({
    required String tripId,
    required String title,
    required bool isPublic,
    required bool hideEndpoints,
    DateTime? expiresAt,
  }) => throw UnimplementedError();
  @override
  Future<RideShare> update({
    required String shareId,
    required String title,
    required bool isPublic,
    required bool hideEndpoints,
    DateTime? expiresAt,
  }) => throw UnimplementedError();
  @override
  Future<RideShare> revoke(String shareId) => throw UnimplementedError();
}
