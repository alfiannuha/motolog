import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:motolog/api.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/features/garage/data/vehicle_repository.dart';

Map<String, dynamic> _vehicleJson(String id, String name) => {
  'id': id,
  'name': name,
  'license_plate': 'B 1234 XYZ',
  'vehicle_type': 'motorcycle',
  'transmission_type': 'matic',
  'manufacture_year': 2023,
  'current_odometer': 12345,
  'estimated_odometer': 13000.5,
  'tax_due_date': '2027-01-01',
  'plate_due_date': '2030-01-01',
  'last_service_date': '2026-12-01',
  'last_total_cost': 150000,
  'log_count': 3,
  'created_at': '2026-01-01T00:00:00Z',
  'updated_at': '2026-12-01T00:00:00Z',
};

MockClient _apiReturning(List<Map<String, dynamic>> vehicles) {
  return MockClient((request) async {
    expect(request.url.path, '/api/mobile');
    return http.Response(
      jsonEncode({'ok': true, 'data': vehicles}),
      200,
      headers: {'content-type': 'application/json'},
    );
  });
}

MockClient _offlineClient() {
  return MockClient((request) async => throw Exception('offline'));
}

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test(
    'refresh caches vehicles locally and cached() reads them offline',
    () async {
      final online = DriftVehicleRepository(
        db,
        Api(
          client: _apiReturning([_vehicleJson('v1', 'Vario')]),
          readToken: () async => null,
        ),
      );
      final fresh = await online.refresh();
      expect(fresh.single.name, 'Vario');
      expect(fresh.single.estimatedOdometer, 13000.5);
      expect(fresh.single.logCount, 3);

      final offline = DriftVehicleRepository(
        db,
        Api(client: _offlineClient(), readToken: () async => null),
      );
      expect(() => offline.refresh(), throwsA(isA<ApiException>()));
      final cached = await offline.cached();
      expect(cached.single.id, 'v1');
      expect(cached.single.licensePlate, 'B 1234 XYZ');
    },
  );

  test('refresh soft-deletes vehicles missing from the server list', () async {
    await DriftVehicleRepository(
      db,
      Api(
        client: _apiReturning([
          _vehicleJson('v1', 'Vario'),
          _vehicleJson('v2', 'NMAX'),
        ]),
        readToken: () async => null,
      ),
    ).refresh();

    final repo = DriftVehicleRepository(
      db,
      Api(
        client: _apiReturning([_vehicleJson('v2', 'NMAX')]),
        readToken: () async => null,
      ),
    );
    final after = await repo.refresh();
    expect(after.map((v) => v.id), ['v2']);
    expect((await repo.cached()).map((v) => v.id), ['v2']);
  });
}
