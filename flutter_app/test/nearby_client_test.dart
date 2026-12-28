import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:motolog/logic/nearby.dart';

void main() {
  test('NearbyClient sends Overpass user agent and parses results', () async {
    late Map<String, String> headers;
    late Map<String, String> body;
    final client = MockClient((request) async {
      headers = request.headers;
      body = request.bodyFields;
      return http.Response(
        jsonEncode({
          'elements': [
            {
              'type': 'node',
              'id': 1,
              'lat': -6.2,
              'lon': 106.8,
              'tags': {'name': 'SPBU Test', 'amenity': 'fuel'},
            },
          ],
        }),
        200,
      );
    });
    final places = await NearbyClient(client: client).search(
      category: NearbyCategory.fuelStation,
      lat: -6.2,
      lon: 106.8,
      radiusMeters: 10000,
      originLat: -6.2,
      originLon: 106.8,
    );
    expect(headers['User-Agent'], startsWith('MotoLog/'));
    expect(body['data'], contains('amenity'));
    expect(places.single.displayName, 'SPBU Test');
  });
}
