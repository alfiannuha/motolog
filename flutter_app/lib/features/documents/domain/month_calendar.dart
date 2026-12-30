/// Calendar-date helpers. All stored document dates are plain calendar dates
/// (`yyyy-MM-dd`) represented as UTC midnights to avoid DST drift.
library;

DateTime dateOnly(DateTime value) => DateTime.utc(value.year, value.month, value.day);

DateTime? parseDateOnly(String? value) {
  if (value == null) return null;
  final trimmed = value.trim();
  if (trimmed.length < 10) return null;
  final parts = trimmed.substring(0, 10).split('-');
  if (parts.length != 3) return null;
  final year = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final day = int.tryParse(parts[2]);
  if (year == null || month == null || day == null) return null;
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  final date = DateTime.utc(year, month, day);
  if (date.month != month || date.day != day) return null;
  return date;
}

String formatDateOnly(DateTime value) {
  final year = value.year.toString().padLeft(4, '0');
  final month = value.month.toString().padLeft(2, '0');
  final day = value.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

String? normalizeDateString(String? value) {
  final parsed = parseDateOnly(value);
  return parsed == null ? null : formatDateOnly(parsed);
}

/// Adds calendar months, clamping the day to the last valid day of the target
/// month. Always computed from [base]'s original day, so repeated calls never
/// accumulate month-end drift (31 Jan + 1 month = 28/29 Feb, + 2 months = 31 Mar).
DateTime addCalendarMonths(DateTime base, int months) {
  final total = (base.year * 12 + (base.month - 1)) + months;
  final year = total ~/ 12;
  final month = total % 12 + 1;
  final lastDay = DateTime.utc(year, month + 1, 0).day;
  final day = base.day > lastDay ? lastDay : base.day;
  return DateTime.utc(year, month, day);
}

DateTime addCalendarDays(DateTime base, int days) =>
    DateTime.utc(base.year, base.month, base.day + days);

int calendarDaysBetween(DateTime from, DateTime to) =>
    dateOnly(to).difference(dateOnly(from)).inDays;

String formatReminderTime(DateTime value) {
  final hour = value.hour.toString().padLeft(2, '0');
  final minute = value.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

({int hour, int minute}) parseReminderTime(String? value) {
  final parts = (value ?? '').split(':');
  if (parts.length != 2) return (hour: 9, minute: 0);
  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour == null || minute == null) return (hour: 9, minute: 0);
  return (hour: hour.clamp(0, 23), minute: minute.clamp(0, 59));
}
