import '../models.dart';

class DocumentDue {
  const DocumentDue({
    required this.label,
    required this.date,
    required this.daysLeft,
  });

  final String label;
  final String date;
  final int daysLeft;

  bool get overdue => daysLeft < 0;
  bool get dueToday => daysLeft == 0;
  bool get urgent => daysLeft <= 30;

  String get statusLabel {
    if (overdue) return 'lewat ${daysLeft.abs()} hari';
    if (dueToday) return 'jatuh tempo hari ini';
    return '$daysLeft hari lagi';
  }
}

List<DocumentDue> documentReminders(Vehicle vehicle, {DateTime? now}) {
  final current = now ?? DateTime.now();
  final today = DateTime.utc(current.year, current.month, current.day);
  final entries = <(String, String?)>[
    ('Pajak tahunan (STNK)', vehicle.taxDueDate),
    ('Ganti plat (5 tahunan)', vehicle.plateDueDate),
    ('Asuransi', vehicle.insuranceDueDate),
    ('Uji emisi', vehicle.emissionDueDate),
    ('SIM', vehicle.simDueDate),
  ];
  final result = <DocumentDue>[];
  for (final (label, raw) in entries) {
    if (raw == null || raw.isEmpty) continue;
    final trimmed = raw.length >= 10 ? raw.substring(0, 10) : raw;
    final parsed = DateTime.tryParse('${trimmed}T00:00:00Z');
    if (parsed == null) continue;
    result.add(
      DocumentDue(
        label: label,
        date: trimmed,
        daysLeft: parsed.difference(today).inDays,
      ),
    );
  }
  result.sort((a, b) => a.daysLeft.compareTo(b.daysLeft));
  return result;
}
