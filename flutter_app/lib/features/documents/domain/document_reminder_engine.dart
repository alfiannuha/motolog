import 'document_models.dart';
import 'month_calendar.dart';

/// Pure calendar-month reminder engine.
///
/// Rules:
/// - Lead reminders: offsets -leadMonths, -leadMonths+repeat, ... strictly
///   before expiration, each computed from the ORIGINAL expiration day
///   (month-end clamps to the target month's last day, no drift).
/// - Additional reminders: `additionalReminderDays` before expiration.
/// - Optional after-expiration reminders: `afterExpirationDays` after expiry.
/// - A manual `nextReminderOverride` replaces the computed schedule.
/// - One occurrence per calendar date; earlier kinds win (lead > additional >
///   after expiration), so duplicates are structurally impossible.
List<DocumentReminderOccurrence> computeDocumentReminders(
  DocumentRecord document,
) {
  if (!document.reminderEnabled) return const [];
  final expiration = parseDateOnly(document.expirationDate);
  if (expiration == null) return const [];

  final override = parseDateOnly(document.nextReminderOverride);
  if (override != null) {
    return [DocumentReminderOccurrence(date: override, kind: ReminderKind.override)];
  }

  final byDate = <DateTime, ReminderKind>{};

  final lead = document.reminderLeadMonths;
  if (lead > 0) {
    final repeat = document.reminderRepeatMonths;
    final step = repeat > 0 ? repeat : lead;
    for (var offset = -lead; offset < 0; offset += step) {
      final date = addCalendarMonths(expiration, offset);
      byDate.putIfAbsent(date, () => ReminderKind.lead);
    }
  }

  for (final days in document.additionalReminderDays) {
    if (days <= 0) continue;
    final date = addCalendarDays(expiration, -days);
    byDate.putIfAbsent(date, () => ReminderKind.additional);
  }

  for (final days in document.afterExpirationDays) {
    if (days <= 0) continue;
    final date = addCalendarDays(expiration, days);
    byDate.putIfAbsent(date, () => ReminderKind.afterExpiration);
  }

  final dates = byDate.keys.toList()..sort();
  return [
    for (final date in dates)
      DocumentReminderOccurrence(date: date, kind: byDate[date]!),
  ];
}

/// Next occurrence on or after [today] (defaults to now's calendar date).
DocumentReminderOccurrence? nextDocumentReminder(
  DocumentRecord document, {
  DateTime? today,
}) {
  final day = dateOnly(today ?? DateTime.now());
  for (final occurrence in computeDocumentReminders(document)) {
    if (!occurrence.date.isBefore(day)) return occurrence;
  }
  return null;
}
