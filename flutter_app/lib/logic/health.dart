class HealthRuleInput {
  HealthRuleInput({
    required this.ruleId,
    required this.partName,
    required this.intervalKm,
    required this.intervalMonths,
    required this.lastServiceOdometer,
    required this.lastServiceDate,
    this.syncStatus = 'synced',
  });

  final String ruleId;
  final String partName;
  final int? intervalKm;
  final int? intervalMonths;
  final int? lastServiceOdometer;
  final String? lastServiceDate;
  final String syncStatus;

  factory HealthRuleInput.fromJson(Map<String, dynamic> json) =>
      HealthRuleInput(
        ruleId: json['ruleId'] as String,
        partName: json['partName'] as String,
        intervalKm: (json['intervalKm'] as num?)?.toInt(),
        intervalMonths: (json['intervalMonths'] as num?)?.toInt(),
        lastServiceOdometer: (json['lastServiceOdometer'] as num?)?.toInt(),
        lastServiceDate: json['lastServiceDate'] as String?,
        syncStatus: json['syncStatus'] as String? ?? 'synced',
      );
}

class PartStatus {
  PartStatus({
    required this.rule,
    required this.status,
    required this.remainingKm,
    required this.remainingDays,
    required this.percentageRemaining,
  });

  final HealthRuleInput rule;
  final String status;
  final int? remainingKm;
  final int? remainingDays;
  final int percentageRemaining;

  String get ruleId => rule.ruleId;
  String get partName => rule.partName;

  factory PartStatus.fromJson(Map<String, dynamic> json) {
    final rule = HealthRuleInput(
      ruleId: json['ruleId'] as String,
      partName: json['partName'] as String,
      intervalKm: (json['intervalKm'] as num?)?.toInt(),
      intervalMonths: (json['intervalMonths'] as num?)?.toInt(),
      lastServiceOdometer: (json['lastServiceOdometer'] as num?)?.toInt(),
      lastServiceDate: json['lastServiceDate'] as String?,
      syncStatus: json['syncStatus'] as String? ?? 'synced',
    );
    return PartStatus(
      rule: rule,
      status: json['status'] as String,
      remainingKm: (json['remainingKm'] as num?)?.toInt(),
      remainingDays: (json['remainingDays'] as num?)?.toInt(),
      percentageRemaining: ((json['percentageRemaining'] as num?) ?? 0).toInt(),
    );
  }
}

const _dayMs = 86400000;
const _warningKm = 500;
const _warningDays = 14;
const _sizeOfDaysPerMonth = 30;

int? _parseDateOnly(String? value) {
  if (value == null || value.length < 10) return null;
  final parts = value.substring(0, 10).split('-').map(int.tryParse).toList();
  if (parts.length != 3 || parts.any((part) => part == null)) return null;
  return DateTime.utc(
    parts[0]!,
    parts[1]! - 1,
    parts[2]!,
  ).millisecondsSinceEpoch;
}

int _addMonths(int fromMs, int months) {
  final date = DateTime.fromMillisecondsSinceEpoch(fromMs, isUtc: true);
  final originalDay = date.day;
  var targetMonth = date.month - 1 + months;
  final year = date.year + targetMonth ~/ 12;
  targetMonth %= 12;
  final lastDay = DateTime.utc(year, targetMonth + 2, 0).day;
  final day = originalDay > lastDay ? lastDay : originalDay;
  return DateTime.utc(year, targetMonth + 1, day).millisecondsSinceEpoch;
}

int _todayUtc(DateTime now) =>
    DateTime.utc(now.year, now.month, now.day).millisecondsSinceEpoch;

PartStatus calculatePartStatus(
  HealthRuleInput rule,
  int currentOdometer, {
  DateTime? now,
}) {
  final current = now ?? DateTime.now();
  final remainingKm =
      rule.intervalKm != null && rule.lastServiceOdometer != null
      ? rule.lastServiceOdometer! + rule.intervalKm! - currentOdometer
      : null;
  final lastMs = _parseDateOnly(rule.lastServiceDate);
  final remainingDays = rule.intervalMonths != null && lastMs != null
      ? ((_addMonths(lastMs, rule.intervalMonths!) - _todayUtc(current)) /
                _dayMs)
            .ceil()
      : null;

  final String status;
  if (remainingKm == null && remainingDays == null) {
    status = 'unconfigured';
  } else if ((remainingKm != null && remainingKm <= 0) ||
      (remainingDays != null && remainingDays <= 0)) {
    status = 'critical';
  } else if ((remainingKm != null && remainingKm <= _warningKm) ||
      (remainingDays != null && remainingDays <= _warningDays)) {
    status = 'warning';
  } else {
    status = 'healthy';
  }

  final ratios = <double>[];
  if (remainingKm != null && rule.intervalKm != null && rule.intervalKm! != 0) {
    ratios.add(remainingKm / rule.intervalKm!);
  }
  if (remainingDays != null &&
      rule.intervalMonths != null &&
      rule.intervalMonths! != 0) {
    ratios.add(remainingDays / (rule.intervalMonths! * _sizeOfDaysPerMonth));
  }
  final percentage = ratios.isEmpty
      ? 0
      : (ratios.reduce((a, b) => a < b ? a : b) * 100).round().clamp(0, 100);

  return PartStatus(
    rule: rule,
    status: status,
    remainingKm: remainingKm,
    remainingDays: remainingDays,
    percentageRemaining: percentage,
  );
}

const _severity = {
  'critical': 0,
  'warning': 1,
  'healthy': 2,
  'unconfigured': 3,
};

List<PartStatus> sortByUrgency(List<PartStatus> parts) {
  final sorted = [...parts];
  sorted.sort((a, b) {
    final byStatus = (_severity[a.status] ?? 9) - (_severity[b.status] ?? 9);
    if (byStatus != 0) return byStatus;
    return a.percentageRemaining - b.percentageRemaining;
  });
  return sorted;
}
