import 'dart:convert';
import 'dart:math' as math;

import 'package:http/http.dart' as http;

enum NearbyCategory { workshop, tireShop, fuelStation, restArea }

extension NearbyCategoryInfo on NearbyCategory {
  String get label => switch (this) {
    NearbyCategory.workshop => 'Bengkel',
    NearbyCategory.tireShop => 'Tambal Ban',
    NearbyCategory.fuelStation => 'SPBU',
    NearbyCategory.restArea => 'Rest Area',
  };

  String get title => switch (this) {
    NearbyCategory.workshop => 'Bengkel terdekat',
    NearbyCategory.tireShop => 'Tambal ban terdekat',
    NearbyCategory.fuelStation => 'SPBU terdekat',
    NearbyCategory.restArea => 'Rest area terdekat',
  };

  /// Overpass QL body (without the `[out:json]` wrapper). Kept narrow per
  /// category so general shops are not misclassified as tyre specialists.
  String get overpassQuery => switch (this) {
    NearbyCategory.workshop =>
      'nwr["shop"~"motorcycle|motorcycle_repair"];'
          'nwr["craft"="motorcycle_repair"];',
    NearbyCategory.tireShop =>
      'nwr["shop"="tyre"];'
          'nwr["service:tire_repair"="yes"];'
          'nwr["shop"="motorcycle"]["service:vehicle:tyres"="yes"];',
    NearbyCategory.fuelStation => 'nwr["amenity"="fuel"];',
    NearbyCategory.restArea =>
      'nwr["highway"~"rest_area|services"];'
          'nwr["amenity"="rest_area"];',
  };
}

String buildOverpassQuery({
  required NearbyCategory category,
  required double lat,
  required double lon,
  required int radiusMeters,
}) {
  final r = radiusMeters.clamp(200, 20000);
  final around = '(around:$r,$lat,$lon)';
  final statements = category.overpassQuery
      .split(';')
      .where((statement) => statement.trim().isNotEmpty)
      .map((statement) => '${statement.trim()}$around;')
      .join();
  return '[out:json][timeout:20];'
      '($statements);'
      'out center;';
}

class NearbyPlace {
  NearbyPlace({
    required this.id,
    required this.category,
    required this.name,
    required this.lat,
    required this.lon,
    required this.address,
    required this.phone,
    required this.website,
    required this.openingHours,
    required this.fuelTypes,
    required this.facilities,
  });

  final String id;
  final NearbyCategory category;
  final String? name;
  final double lat;
  final double lon;
  final String? address;
  final String? phone;
  final String? website;
  final String? openingHours;
  final List<String> fuelTypes;
  final List<String> facilities;

  String get displayName => name ?? '${category.label} tanpa nama';
}

double haversineKm(double lat1, double lon1, double lat2, double lon2) {
  const earthKm = 6371.0;
  final dLat = _rad(lat2 - lat1);
  final dLon = _rad(lon2 - lon1);
  final a =
      math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_rad(lat1)) *
          math.cos(_rad(lat2)) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);
  return earthKm * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
}

double _rad(double degrees) => degrees * math.pi / 180;

String formatDistance(double km) {
  if (km < 1) return '${(km * 1000).round()} m';
  final text = km.toStringAsFixed(1).replaceAll('.', ',');
  return '$text km';
}

String? _clean(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

List<NearbyPlace> parseOverpassPlaces(
  Map<String, dynamic> json, {
  required NearbyCategory category,
}) {
  final elements = (json['elements'] as List?) ?? const [];
  final places = <NearbyPlace>[];
  for (final raw in elements) {
    if (raw is! Map) continue;
    final element = raw.cast<String, dynamic>();
    final tagsRaw = element['tags'];
    final tags = tagsRaw is Map
        ? tagsRaw.map((key, value) => MapEntry('$key', '$value'))
        : const <String, String>{};
    final lat =
        (element['lat'] as num?)?.toDouble() ??
        ((element['center'] as Map?)?['lat'] as num?)?.toDouble();
    final lon =
        (element['lon'] as num?)?.toDouble() ??
        ((element['center'] as Map?)?['lon'] as num?)?.toDouble();
    if (lat == null || lon == null) continue;

    final addressParts = <String>[
      if (_clean(tags['addr:street']) != null) tags['addr:street']!,
      if (_clean(tags['addr:city']) != null) tags['addr:city']!,
    ];
    final address =
        _clean(tags['addr:full']) ??
        (addressParts.isEmpty ? null : addressParts.join(', '));

    final fuelTypes = <String>[
      for (final entry in tags.entries)
        if (entry.key.startsWith('fuel:') && entry.value == 'yes')
          _fuelLabel(entry.key.substring(5)),
    ];

    final facilities = <String>[
      if (category == NearbyCategory.restArea) ...{
        if (tags['toilets'] == 'yes') 'Toilet',
        if (tags['prayer_room'] == 'yes' ||
            tags['amenity'] == 'place_of_worship')
          'Mushola',
        if (tags['parking'] != null && tags['parking'] != 'no') 'Parkir',
        if (tags['restaurant'] == 'yes' ||
            tags['fast_food'] == 'yes' ||
            tags['shop'] == 'convenience' ||
            tags['amenity'] == 'restaurant' ||
            tags['amenity'] == 'fast_food' ||
            tags['amenity'] == 'cafe')
          'Makanan & minuman',
      },
    ];

    places.add(
      NearbyPlace(
        id: '${element['type']}/${element['id']}',
        category: category,
        name: _clean(tags['name']),
        lat: lat,
        lon: lon,
        address: address,
        phone: _clean(tags['phone']) ?? _clean(tags['contact:phone']),
        website: _clean(tags['website']) ?? _clean(tags['contact:website']),
        openingHours: _clean(tags['opening_hours']),
        fuelTypes: fuelTypes,
        facilities: facilities,
      ),
    );
  }
  return places;
}

String _fuelLabel(String key) => switch (key) {
  'diesel' => 'Diesel',
  'octane_95' => 'Bensin 95',
  'octane_98' => 'Bensin 98',
  'octane_100' => 'Bensin 100',
  'lpg' => 'LPG',
  'cng' => 'CNG',
  'e10' => 'E10',
  _ => key.replaceAll('_', ' '),
};

class NearbyException implements Exception {
  NearbyException(this.message);
  final String message;

  @override
  String toString() => message;
}

class NearbyClient {
  NearbyClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<NearbyPlace>> search({
    required NearbyCategory category,
    required double lat,
    required double lon,
    required int radiusMeters,
    required double originLat,
    required double originLon,
  }) async {
    final query = buildOverpassQuery(
      category: category,
      lat: lat,
      lon: lon,
      radiusMeters: radiusMeters,
    );
    late http.Response response;
    try {
      response = await _client
          .post(
            Uri.parse('https://overpass-api.de/api/interpreter'),
            headers: const {
              // Overpass rejects Dart's default user agent with HTTP 406.
              'User-Agent': 'MotoLog/1.0 (app.motolog.nuha)',
              'Accept': 'application/json',
            },
            body: {'data': query},
          )
          .timeout(const Duration(seconds: 25));
    } catch (_) {
      throw NearbyException(
        'Tidak bisa memuat tempat terdekat. Periksa koneksi internet.',
      );
    }
    if (response.statusCode != 200) {
      throw NearbyException(
        'Server data tempat sedang sibuk (${response.statusCode}). Coba lagi.',
      );
    }
    try {
      final json = jsonDecode(utf8.decode(response.bodyBytes));
      if (json is! Map<String, dynamic>) throw const FormatException();
      final places = parseOverpassPlaces(json, category: category);
      places.sort(
        (a, b) => haversineKm(
          originLat,
          originLon,
          a.lat,
          a.lon,
        ).compareTo(haversineKm(originLat, originLon, b.lat, b.lon)),
      );
      return places;
    } catch (_) {
      throw NearbyException('Respons data tempat tidak valid.');
    }
  }
}

const _dayIndex = {
  'Mo': 1,
  'Tu': 2,
  'We': 3,
  'Th': 4,
  'Fr': 5,
  'Sa': 6,
  'Su': 7,
};

/// Best-effort evaluation of simple OSM `opening_hours` strings.
/// Returns null when the format is not understood so callers never show a
/// guessed open/closed status.
bool? isOpenAt(String? openingHours, DateTime now) {
  final spec = openingHours?.trim();
  if (spec == null || spec.isEmpty) return null;
  if (spec == '24/7') return true;
  var understood = false;
  for (final segment in spec.split(';')) {
    final part = segment.trim();
    if (part.isEmpty) continue;
    final match = RegExp(
      r'^([A-Za-z,\-]+)\s+(\d{1,2}:\d{2})\s*-\s*(\d{1,2}:\d{2})$',
    ).firstMatch(part);
    if (match == null) return null;
    understood = true;
    if (!_dayMatches(match.group(1)!, now.weekday)) continue;
    final start = _minutes(match.group(2)!);
    final end = _minutes(match.group(3)!);
    if (start == null || end == null) return null;
    final current = now.hour * 60 + now.minute;
    if (end >= start) {
      if (current >= start && current < end) return true;
    } else if (current >= start || current < end) {
      return true;
    }
  }
  if (!understood) return null;
  return false;
}

bool _dayMatches(String spec, int weekday) {
  for (final chunk in spec.split(',')) {
    final token = chunk.trim();
    if (token.length == 2) {
      if (_dayIndex[token] == weekday) return true;
    } else if (token.length == 5 && token[2] == '-') {
      final start = _dayIndex[token.substring(0, 2)];
      final end = _dayIndex[token.substring(3)];
      if (start == null || end == null) continue;
      if (start <= end
          ? weekday >= start && weekday <= end
          : weekday >= start || weekday <= end) {
        return true;
      }
    } else {
      return false;
    }
  }
  return false;
}

int? _minutes(String hhmm) {
  final parts = hhmm.split(':');
  if (parts.length != 2) return null;
  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour == null || minute == null || hour > 24 || minute > 59) return null;
  return hour * 60 + minute;
}
