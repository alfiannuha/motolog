import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/logic/format.dart';
import 'package:motolog/logic/fuel.dart';
import 'package:motolog/logic/health.dart';
import 'package:motolog/logic/trip.dart';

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

  group('format', () {
    test('rupiah and km use Indonesian separators', () {
      expect(Format.rupiah(125000), 'Rp125.000');
      expect(Format.km(12000), '12.000 km');
      expect(Format.km(1234.5), '1.234,5 km');
      expect(Format.date('2026-01-05'), '5 Jan 2026');
    });
  });
}
