import '../models.dart';

class AnalyticsLogInput {
  const AnalyticsLogInput({
    required this.serviceDate,
    required this.odometer,
    required this.totalCost,
  });

  final String serviceDate;
  final int odometer;
  final num totalCost;
}

class AnalyticsItemInput {
  const AnalyticsItemInput({required this.itemType, required this.cost});

  final String itemType;
  final num cost;
}

const _monthLabels = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

const _daysPerMonth = 30.44;

String _monthKey(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}';

String _labelFor(String key) {
  final month = int.tryParse(key.substring(5, 7)) ?? 0;
  if (month < 1 || month > 12) return key;
  return _monthLabels[month - 1];
}

ExpenseSummary buildExpenseSummary({
  required List<AnalyticsLogInput> logs,
  required List<AnalyticsItemInput> items,
  required int currentOdometer,
  DateTime? now,
  int months = 6,
}) {
  final current = (now ?? DateTime.now()).toUtc();
  final lifetimeTotal = logs.fold<num>(0, (sum, log) => sum + log.totalCost);
  final partTotal = items
      .where((item) => item.itemType == 'part')
      .fold<num>(0, (sum, item) => sum + item.cost);
  final serviceFeeTotal = items
      .where((item) => item.itemType == 'service_fee')
      .fold<num>(0, (sum, item) => sum + item.cost);

  final dates =
      logs
          .map(
            (log) => log.serviceDate.length >= 10
                ? log.serviceDate.substring(0, 10)
                : log.serviceDate,
          )
          .toList()
        ..sort();
  final firstServiceDate = dates.isEmpty ? null : dates.first;

  var elapsedMonths = 1.0;
  if (firstServiceDate != null) {
    final first = DateTime.tryParse('${firstServiceDate}T00:00:00Z');
    if (first != null) {
      final days = current.difference(first).inMilliseconds / 86400000;
      elapsedMonths = days / _daysPerMonth;
      if (elapsedMonths < 1) elapsedMonths = 1;
    }
  }

  final averageMonthly = lifetimeTotal / elapsedMonths;

  var initialOdometer = 0;
  if (logs.isNotEmpty) {
    initialOdometer = logs
        .map((log) => log.odometer)
        .reduce((a, b) => a < b ? a : b);
  }
  final trackedKm = logs.isEmpty
      ? 0
      : (currentOdometer - initialOdometer < 0
            ? 0
            : currentOdometer - initialOdometer);
  final costPerKm = trackedKm > 0 ? lifetimeTotal / trackedKm : null;

  final window = months < 1 ? 1 : months;
  final buckets = <String, num>{};
  final cursor = DateTime.utc(current.year, current.month, 1);
  for (var offset = window - 1; offset >= 0; offset--) {
    final point = DateTime.utc(cursor.year, cursor.month - offset, 1);
    buckets[_monthKey(point)] = 0;
  }
  for (final log in logs) {
    final key = log.serviceDate.length >= 7
        ? log.serviceDate.substring(0, 7)
        : log.serviceDate;
    if (buckets.containsKey(key)) {
      buckets[key] = buckets[key]! + log.totalCost;
    }
  }
  final monthlyTrend = buckets.entries
      .map(
        (entry) => MonthlySpend(
          key: entry.key,
          month: _labelFor(entry.key),
          total: entry.value,
        ),
      )
      .toList();

  return ExpenseSummary(
    lifetimeTotal: lifetimeTotal,
    averageMonthly: averageMonthly,
    costPerKm: costPerKm,
    partTotal: partTotal,
    serviceFeeTotal: serviceFeeTotal,
    trackedKm: trackedKm,
    logCount: logs.length,
    monthlyTrend: monthlyTrend,
  );
}

ExpenseSummary? buildSummaryFromLogs(
  List<MaintenanceLog> logs,
  int currentOdometer, {
  DateTime? now,
  int months = 6,
}) {
  return buildExpenseSummary(
    logs: logs
        .map(
          (log) => AnalyticsLogInput(
            serviceDate: log.serviceDate,
            odometer: log.odometer,
            totalCost: log.totalCost,
          ),
        )
        .toList(),
    items: logs
        .expand((log) => log.items)
        .map(
          (item) =>
              AnalyticsItemInput(itemType: item.itemType, cost: item.cost),
        )
        .toList(),
    currentOdometer: currentOdometer,
    now: now,
    months: months,
  );
}
