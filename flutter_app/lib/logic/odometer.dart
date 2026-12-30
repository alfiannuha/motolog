const _dayMs = 86400000;
const _spikeKmPerDay = 1000;

class OdometerRecord {
  OdometerRecord({this.id, required this.date, required this.odometer});

  final String? id;
  final String date;
  final int odometer;
}

class OdometerCheck {
  const OdometerCheck.ok()
    : error = null,
      requiresConfirmation = false,
      message = null;
  const OdometerCheck.error(this.error)
    : requiresConfirmation = false,
      message = null;
  const OdometerCheck.confirm(this.message)
    : error = null,
      requiresConfirmation = true;

  final String? error;
  final bool requiresConfirmation;
  final String? message;

  bool get ok => error == null;
}

int? _parseDay(String date) {
  final parts = date
      .substring(0, date.length < 10 ? date.length : 10)
      .split('-');
  if (parts.length != 3) return null;
  final year = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final day = int.tryParse(parts[2]);
  if (year == null || month == null || day == null) return null;
  return DateTime.utc(year, month - 1, day).millisecondsSinceEpoch;
}

String _formatKm(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// Mirrors `validateOdometerReading` in the Next.js backend so offline saves
/// accept and reject the same readings.
OdometerCheck validateOdometerReading({
  required String date,
  required int odometer,
  required List<OdometerRecord> existing,
  String? excludeId,
}) {
  if (odometer < 0) {
    return const OdometerCheck.error('Odometer tidak boleh negatif');
  }
  final day = _parseDay(date);
  if (day == null) return const OdometerCheck.error('Tanggal tidak valid');
  final others = existing
      .where((item) => !(excludeId != null && item.id == excludeId))
      .map((item) {
        final itemDay = _parseDay(item.date);
        return itemDay == null ? null : (item: item, day: itemDay);
      })
      .whereType<({OdometerRecord item, int day})>()
      .toList();
  final before = others.where((entry) => entry.day < day).toList()
    ..sort(
      (a, b) => a.day != b.day
          ? a.day.compareTo(b.day)
          : a.item.odometer.compareTo(b.item.odometer),
    );
  final after = others.where((entry) => entry.day > day).toList()
    ..sort(
      (a, b) => a.day != b.day
          ? a.day.compareTo(b.day)
          : a.item.odometer.compareTo(b.item.odometer),
    );
  if (before.isNotEmpty) {
    final prev = before.last.item;
    if (odometer < prev.odometer) {
      return OdometerCheck.error(
        'Odometer tidak boleh lebih kecil dari ${_formatKm(prev.odometer)} km '
        '(catatan ${prev.date})',
      );
    }
  }
  if (after.isNotEmpty) {
    final next = after.first.item;
    if (odometer > next.odometer) {
      return OdometerCheck.error(
        'Odometer tidak boleh lebih besar dari ${_formatKm(next.odometer)} km '
        '(catatan ${next.date})',
      );
    }
  }
  if (before.isNotEmpty) {
    final prev = before.last;
    final days = (day - prev.day) ~/ _dayMs;
    final safeDays = days < 1 ? 1 : days;
    final delta = odometer - prev.item.odometer;
    if (delta > safeDays * _spikeKmPerDay) {
      return OdometerCheck.confirm(
        'Kenaikan ${_formatKm(delta)} km dalam $safeDays hari melebihi '
        '1.000 km/hari. Konfirmasi untuk tetap menyimpan.',
      );
    }
  }
  return const OdometerCheck.ok();
}

class OdometerCorrectionCheck {
  const OdometerCorrectionCheck.ok({
    required this.correctedOdometer,
    required this.reason,
  }) : error = null;
  const OdometerCorrectionCheck.error(this.error)
    : correctedOdometer = 0,
      reason = '';

  final String? error;
  final int correctedOdometer;
  final String reason;

  bool get ok => error == null;
}

/// Mirrors `validateOdometerCorrection` in the Next.js backend.
OdometerCorrectionCheck validateOdometerCorrection({
  required int correctedOdometer,
  required String reason,
}) {
  final trimmed = reason.trim();
  if (trimmed.isEmpty) {
    return const OdometerCorrectionCheck.error('Alasan koreksi wajib diisi');
  }
  if (correctedOdometer < 0) {
    return const OdometerCorrectionCheck.error('Odometer tidak boleh negatif');
  }
  return OdometerCorrectionCheck.ok(
    correctedOdometer: correctedOdometer,
    reason: trimmed,
  );
}
