import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/logic/format.dart';
import 'package:motolog/logic/fuel.dart';
import 'package:motolog/logic/health.dart';
import 'package:motolog/logic/nearby.dart';
import 'package:motolog/logic/trip.dart';
import 'package:motolog/logic/troubleshooting.dart';
import 'package:motolog/models.dart';

void main() {
  group('health', () {
    test('flags overdue, warning and healthy parts', () {
      final rule = HealthRuleInput(
        ruleId: 'r1',
        partName: 'Oli',
        intervalKm: 2000,
        intervalMonths: 6,
        lastServiceOdometer: 1000,
        lastServiceDate: '2026-01-01',
      );
      final now = DateTime.utc(2026, 1, 10);
      final healthy = calculatePartStatus(rule, 1500, now: now);
      expect(healthy.status, 'healthy');
      expect(healthy.remainingKm, 1500);

      final warning = calculatePartStatus(rule, 2600, now: now);
      expect(warning.status, 'warning');
      expect(warning.remainingKm, 400);

      final critical = calculatePartStatus(rule, 3000, now: now);
      expect(critical.status, 'critical');
      expect(critical.remainingKm, 0);
      expect(critical.percentageRemaining, 0);
    });

    test('unconfigured when both intervals missing', () {
      final rule = HealthRuleInput(
        ruleId: 'r',
        partName: 'Aki',
        intervalKm: null,
        intervalMonths: null,
        lastServiceOdometer: null,
        lastServiceDate: null,
      );
      final status = calculatePartStatus(rule, 1000);
      expect(status.status, 'unconfigured');
      expect(status.remainingKm, null);
      expect(status.remainingDays, null);
      expect(status.percentageRemaining, 0);
    });

    test('sorts most urgent first', () {
      PartStatus make(String status, int percent) => PartStatus(
            rule: HealthRuleInput(
              ruleId: status,
              partName: status,
              intervalKm: null,
              intervalMonths: null,
              lastServiceOdometer: null,
              lastServiceDate: null,
            ),
            status: status,
            remainingKm: null,
            remainingDays: null,
            percentageRemaining: percent,
          );
      final sorted = sortByUrgency([
        make('unconfigured', 0),
        make('healthy', 80),
        make('warning', 30),
        make('healthy', 20),
      ]);
      expect(
        sorted.map((part) => part.status).toList(),
        ['warning', 'healthy', 'healthy', 'unconfigured'],
      );
      expect(sorted[1].percentageRemaining, 20);
      expect(sorted[2].percentageRemaining, 80);
    });
  });

  group('fuel', () {
    FuelLogInput log(int odo, double liters, bool full, String date) =>
        FuelLogInput(
          odometer: odo,
          liters: liters,
          totalCost: liters * 10000,
          isFullTank: full,
          logDate: date,
        );

    test('full-to-full segments and weighted average', () {
      final stats = buildFuelStats([
        log(1000, 5, true, '2026-01-01'),
        log(1300, 2, false, '2026-01-10'),
        log(1500, 4, true, '2026-01-20'),
        log(1800, 5, true, '2026-02-01'),
      ]);
      expect(stats.entries, 4);
      expect(stats.totalLiters, 16);
      expect(stats.totalCost, 160000);
      expect(stats.trackedKm, 800);
      expect(stats.costPerKm, 200);
      expect(stats.segments.length, 2);
      expect(stats.segments[0].liters, 6);
      expect(stats.averageKmPerLiter, 72.73);
      expect(stats.lastKmPerLiter, 60);
      expect(stats.bestKmPerLiter, 83.33);
      expect(stats.worstKmPerLiter, 60);
    });

    test('empty and single logs do not divide by zero', () {
      final empty = buildFuelStats([]);
      expect(empty.averageKmPerLiter, null);
      expect(empty.costPerKm, null);
      expect(empty.bestKmPerLiter, null);

      final single = buildFuelStats([log(1000, 5, true, '2026-01-01')]);
      expect(single.averageKmPerLiter, null);
      expect(single.trackedKm, 0);
      expect(single.costPerKm, null);
    });

    test('partials without second full tank yield no segment', () {
      final stats = buildFuelStats([
        log(1000, 5, true, '2026-01-01'),
        log(1100, 2, false, '2026-01-05'),
        log(1200, 2, false, '2026-01-12'),
      ]);
      expect(stats.segments, isEmpty);
    });
  });

  group('trip', () {
    GpsPoint point(double lat, double lng, int ts, {double? accuracy}) =>
        GpsPoint(lat: lat, lng: lng, accuracy: accuracy, timestampMs: ts);

    test('filters inaccurate and teleporting fixes', () {
      final track = filterGpsTrack([
        point(-6.2, 106.8, 0, accuracy: 5),
        point(-6.2001, 106.8001, 1000, accuracy: 50),
        point(-6.3, 107.0, 2000, accuracy: 5),
        point(-6.2002, 106.8002, 3000, accuracy: 5),
      ]);
      expect(track.points.length, 2);
      expect(track.gaps, isEmpty);
    });

    test('detects gap, trims privacy and formats stats', () {
      final raw = [
        point(-6.2000, 106.8000, 0),
        point(-6.2010, 106.8000, 10000),
        point(-6.2010, 106.8010, 100000),
      ];
      final track = filterGpsTrack(raw);
      expect(track.points.length, 3);
      expect(track.gaps.length, 1);
      final stats = calculateTripStats(track, 0, 100000);
      expect(stats.durationS, 100);
      expect(stats.distanceM, greaterThan(100));
      expect(stats.maxSpeedKmh, greaterThan(0));
      expect(splitRouteSegments(track.points).length, 2);
      expect(privacyTrimRoute(track.points, 50).length, 1);
    });

    test('privacy trim drops short routes', () {
      expect(
        privacyTrimRoute([point(-6.2, 106.8, 0), point(-6.2001, 106.8001, 1000)], 200),
        isEmpty,
      );
    });

    test('formats duration, distance and speed', () {
      expect(formatTripDuration(45), '45 d');
      expect(formatTripDuration(125), '2 m 5 d');
      expect(formatTripDuration(3725), '1 j 2 m');
      expect(formatTripDistance(450), '450 m');
      expect(formatTripDistance(1250), '1,3 km');
      expect(formatTripSpeed(31.6), '32 km/j');
    });
  });

  group('nearby', () {
    test('parses Overpass elements with center and honest missing fields', () {
      final places = parseOverpassPlaces({
        'elements': [
          {
            'type': 'node',
            'id': 1,
            'lat': -6.2,
            'lon': 106.8,
            'tags': {
              'name': 'Bengkel Jaya',
              'phone': '0812',
              'opening_hours': 'Mo-Sa 08:00-17:00',
              'addr:street': 'Jl. Merdeka',
            },
          },
          {
            'type': 'way',
            'id': 2,
            'center': {'lat': -6.21, 'lon': 106.81},
            'tags': {
              'amenity': 'fuel',
              'fuel:diesel': 'yes',
              'fuel:octane_95': 'yes',
            },
          },
        ],
      }, category: NearbyCategory.workshop);
      expect(places, hasLength(2));
      expect(places[0].name, 'Bengkel Jaya');
      expect(places[0].phone, '0812');
      expect(places[0].openingHours, 'Mo-Sa 08:00-17:00');
      expect(places[0].address, 'Jl. Merdeka');
      expect(places[1].name, isNull);
      expect(places[1].phone, isNull);
      expect(places[1].fuelTypes, containsAll(['Diesel', 'Bensin 95']));
      expect(places[1].id, 'way/2');
    });

    test('tire query stays separate from general workshops', () {
      final tire = buildOverpassQuery(
        category: NearbyCategory.tireShop,
        lat: 0,
        lon: 0,
        radiusMeters: 3000,
      );
      expect(tire, contains('shop"="tyre'));
      expect(tire, isNot(contains('motorcycle_repair')));
      final workshop = buildOverpassQuery(
        category: NearbyCategory.workshop,
        lat: 0,
        lon: 0,
        radiusMeters: 3000,
      );
      expect(workshop, contains('motorcycle_repair'));
      expect(workshop, contains('out center'));
    });

    test('distance and formatting', () {
      final d = haversineKm(-6.2, 106.8, -6.2, 106.809);
      expect(d, closeTo(1.0, 0.05));
      expect(formatDistance(0.35), '350 m');
      expect(formatDistance(2.44), '2,4 km');
    });

    test('open hours parser is conservative', () {
      final wed = DateTime(2026, 12, 30, 10, 0);
      expect(isOpenAt('24/7', wed), isTrue);
      expect(isOpenAt('Mo-Sa 08:00-17:00', wed), isTrue);
      expect(isOpenAt('Mo-Sa 08:00-17:00', DateTime(2026, 12, 30, 19, 0)), isFalse);
      expect(isOpenAt('Su 08:00-12:00', wed), isFalse);
      expect(isOpenAt('buka kalau ramai', wed), isNull);
      expect(isOpenAt(null, wed), isNull);
    });
  });

  group('troubleshooting', () {
    test('provides 8 flows with safety warnings and steps', () {
      final flows = buildTroubleshootingFlows();
      expect(flows, hasLength(8));
      for (final flow in flows) {
        expect(flow.safety, isNotEmpty, reason: flow.id);
        expect(flow.causes, isNotEmpty, reason: flow.id);
        expect(flow.steps, isNotEmpty, reason: flow.id);
        expect(flow.recommended, isNotNull, reason: flow.id);
      }
    });

    test('hazard prompts exist on fire/fuel/overheat flows', () {
      final flows = buildTroubleshootingFlows();
      for (final id in ['overheating', 'out_of_fuel', 'engine_stops']) {
        final flow = flows.firstWhere((item) => item.id == id);
        expect(flow.steps.first.hazardPrompt, isNotNull, reason: id);
      }
    });

    test('start guidance adapts to transmission type', () {
      final matic = buildTroubleshootingFlows(transmission: 'matic')
          .firstWhere((flow) => flow.id == 'wont_start');
      final manual = buildTroubleshootingFlows(transmission: 'manual')
          .firstWhere((flow) => flow.id == 'wont_start');
      final maticDetail = matic.steps.map((step) => step.detail).join(' ');
      final manualDetail = manual.steps.map((step) => step.detail).join(' ');
      expect(maticDetail, contains('stand samping'));
      expect(manualDetail, contains('gigi netral'));
    });
  });

  group('format', () {
    test('rupiah and km use Indonesian separators', () {
      expect(Format.rupiah(125000), 'Rp125.000');
      expect(Format.km(12000), '12.000 km');
      expect(Format.km(1234.5), '1.234,5 km');
      expect(Format.date('2026-01-05'), '5 Jan 2026');
      expect(Format.fullDate(DateTime(2026, 12, 28)), 'Senin, 28 Desember 2026');
    });

    test('parses analytics expense summary', () {
      final summary = ExpenseSummary.fromJson({
        'lifetimeTotal': 600000,
        'averageMonthly': 300000,
        'costPerKm': 75,
        'partTotal': 400000,
        'serviceFeeTotal': 200000,
        'trackedKm': 8000,
        'logCount': 3,
        'monthlyTrend': [
          {'key': '2026-08', 'month': 'Agu', 'total': 300000},
        ],
      });
      expect(summary.lifetimeTotal, 600000);
      expect(summary.costPerKm, 75);
      expect(summary.monthlyTrend.single.month, 'Agu');
      expect(summary.monthlyTrend.single.total, 300000);
    });
  });
}
