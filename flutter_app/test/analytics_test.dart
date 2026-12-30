import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/logic/analytics.dart';

void main() {
  test('buildExpenseSummary mirrors server analytics', () {
    final summary = buildExpenseSummary(
      logs: const [
        AnalyticsLogInput(
          serviceDate: '2026-04-10',
          odometer: 10000,
          totalCost: 100000,
        ),
        AnalyticsLogInput(
          serviceDate: '2026-05-10',
          odometer: 12000,
          totalCost: 200000,
        ),
        AnalyticsLogInput(
          serviceDate: '2026-08-10',
          odometer: 16000,
          totalCost: 300000,
        ),
      ],
      items: const [
        AnalyticsItemInput(itemType: 'part', cost: 400000),
        AnalyticsItemInput(itemType: 'service_fee', cost: 200000),
      ],
      currentOdometer: 18000,
      now: DateTime.utc(2026, 9, 15),
      months: 6,
    );
    expect(summary.lifetimeTotal, 600000);
    expect(summary.logCount, 3);
    expect(summary.partTotal, 400000);
    expect(summary.serviceFeeTotal, 200000);
    expect(summary.trackedKm, 8000);
    expect(summary.costPerKm, 75);
    expect(summary.monthlyTrend.map((p) => p.key), [
      '2026-04',
      '2026-05',
      '2026-06',
      '2026-07',
      '2026-08',
      '2026-09',
    ]);
    expect(summary.monthlyTrend.map((p) => p.total), [
      100000,
      200000,
      0,
      0,
      300000,
      0,
    ]);
    expect(summary.monthlyTrend.first.month, 'Apr');
  });

  test('buildExpenseSummary handles empty logs safely', () {
    final summary = buildExpenseSummary(
      logs: const [],
      items: const [],
      currentOdometer: 5000,
      now: DateTime.utc(2026, 9, 15),
    );
    expect(summary.lifetimeTotal, 0);
    expect(summary.costPerKm, isNull);
    expect(summary.trackedKm, 0);
    expect(summary.monthlyTrend, hasLength(6));
    expect(summary.averageMonthly, 0);
  });
}
