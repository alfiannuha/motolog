import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:motolog/api.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/core/sync/sync_queue_service.dart';
import 'package:motolog/features/garage/data/vehicle_repository.dart';
import 'package:motolog/features/overview/data/overview_repository.dart';
import 'package:motolog/features/service/data/fuel_repository.dart';
import 'package:motolog/features/service/data/maintenance_repository.dart';

Map<String, dynamic> _json(String id, String date, int odometer, num cost) => {
  'id': id,
  'vehicle_id': 'v1',
  'service_date': date,
  'odometer': odometer,
  'workshop_name': 'Bengkel',
  'total_cost': cost,
  'notes': null,
  'receipt_image_url': null,
  'created_at': '${date}T00:00:00Z',
  'maintenance_log_items': [
    {
      'id': 'item-$id',
      'rule_id': null,
      'item_name': 'Oli',
      'item_type': 'part',
      'cost': cost,
    },
  ],
};

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('analytics failure falls back to a locally computed summary', () async {
    final api = Api(
      client: MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final method = body['method'] as String;
        if (method == 'analytics.summary') {
          return http.Response(
            jsonEncode({'ok': false, 'error': 'Analytics sedang gangguan'}),
            500,
            headers: {'content-type': 'application/json'},
          );
        }
        final dynamic data = switch (method) {
          'vehicles.detail' => {
            'vehicle': {
              'id': 'v1',
              'name': 'Vario',
              'license_plate': 'B 1',
              'vehicle_type': 'motorcycle',
              'transmission_type': 'matic',
              'manufacture_year': 2023,
              'current_odometer': 12000,
              'created_at': '2026-01-01T00:00:00Z',
              'updated_at': '2026-12-01T00:00:00Z',
            },
            'parts': [],
          },
          'maintenance.history' => [_json('log-1', '2026-11-01', 11000, 50000)],
          'fuel.list' => [],
          _ => null,
        };
        return http.Response(
          jsonEncode({'ok': true, 'data': data}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
      readToken: () async => null,
    );
    final sync = SyncQueueService(db, api);
    final repo = DriftOverviewRepository(
      DriftVehicleRepository(db, api, sync),
      DriftMaintenanceRepository(db, api, sync),
      DriftFuelRepository(db, api, sync),
      api,
    );

    final overview = await repo.refresh('v1');
    expect(overview.history, hasLength(1));
    expect(overview.summary, isNotNull);
    expect(overview.summary!.lifetimeTotal, 50000);
    expect(overview.summary!.logCount, 1);
    expect(overview.summary!.trackedKm, 1000);
  });

  test('unauthorized analytics error still surfaces', () async {
    final api = Api(
      client: MockClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final method = body['method'] as String;
        if (method == 'analytics.summary') {
          return http.Response(
            jsonEncode({'ok': false, 'error': 'Token kedaluwarsa'}),
            401,
            headers: {'content-type': 'application/json'},
          );
        }
        final dynamic data = switch (method) {
          'vehicles.detail' => {
            'vehicle': {
              'id': 'v1',
              'name': 'Vario',
              'license_plate': 'B 1',
              'vehicle_type': 'motorcycle',
              'transmission_type': 'matic',
              'manufacture_year': 2023,
              'current_odometer': 12000,
              'created_at': '2026-01-01T00:00:00Z',
              'updated_at': '2026-12-01T00:00:00Z',
            },
            'parts': [],
          },
          'maintenance.history' => [],
          'fuel.list' => [],
          _ => null,
        };
        return http.Response(
          jsonEncode({'ok': true, 'data': data}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
      readToken: () async => null,
    );
    final sync = SyncQueueService(db, api);
    final repo = DriftOverviewRepository(
      DriftVehicleRepository(db, api, sync),
      DriftMaintenanceRepository(db, api, sync),
      DriftFuelRepository(db, api, sync),
      api,
    );

    await expectLater(
      repo.refresh('v1'),
      throwsA(
        isA<ApiException>().having((e) => e.unauthorized, 'unauthorized', true),
      ),
    );
  });
}
