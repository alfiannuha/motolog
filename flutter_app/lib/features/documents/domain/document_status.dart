import 'document_models.dart';
import 'document_reminder_engine.dart';
import 'month_calendar.dart';

enum DocumentStatus {
  active,
  upcomingExpiration,
  expired,
  noExpirationDate,
  reminderDisabled,
}

extension DocumentStatusX on DocumentStatus {
  String get label => switch (this) {
    DocumentStatus.active => 'Aktif',
    DocumentStatus.upcomingExpiration => 'Mendekati masa berlaku',
    DocumentStatus.expired => 'Kedaluwarsa',
    DocumentStatus.noExpirationDate => 'Tanpa masa berlaku',
    DocumentStatus.reminderDisabled => 'Pengingat nonaktif',
  };

  /// Urgency rank used by the reminder page: expired, expiring soon,
  /// requiring attention, then active.
  int get urgencyRank => switch (this) {
    DocumentStatus.expired => 0,
    DocumentStatus.upcomingExpiration => 1,
    DocumentStatus.reminderDisabled => 2,
    DocumentStatus.noExpirationDate => 2,
    DocumentStatus.active => 3,
  };
}

/// Status precedence: no expiration date, expired, reminder disabled,
/// upcoming (within lead window, minimum 1 calendar month), active.
DocumentStatus evaluateDocumentStatus(
  DocumentRecord document, {
  required DateTime now,
}) {
  final expiration = parseDateOnly(document.expirationDate);
  if (expiration == null) return DocumentStatus.noExpirationDate;
  final today = dateOnly(now);
  if (expiration.isBefore(today)) return DocumentStatus.expired;
  if (!document.reminderEnabled) return DocumentStatus.reminderDisabled;
  final effectiveLead = document.reminderLeadMonths > 0
      ? document.reminderLeadMonths
      : 1;
  final windowStart = addCalendarMonths(expiration, -effectiveLead);
  if (!today.isBefore(windowStart)) {
    return DocumentStatus.upcomingExpiration;
  }
  return DocumentStatus.active;
}

class DocumentSummary {
  const DocumentSummary({
    required this.document,
    required this.status,
    required this.daysLeft,
    required this.nextReminder,
  });

  final DocumentRecord document;
  final DocumentStatus status;

  /// Negative when already expired; null when no expiration date.
  final int? daysLeft;
  final DocumentReminderOccurrence? nextReminder;

  String get actionLabel => switch (status) {
    DocumentStatus.expired => 'Perpanjang sekarang',
    DocumentStatus.upcomingExpiration => 'Siapkan perpanjangan',
    DocumentStatus.reminderDisabled => 'Aktifkan pengingat',
    DocumentStatus.noExpirationDate =>
      document.expirationDate == null ? 'Tidak memerlukan masa berlaku' : '',
    DocumentStatus.active => 'Tidak ada tindakan',
  };
}

DocumentSummary summarizeDocument(
  DocumentRecord document, {
  required DateTime now,
}) {
  final status = evaluateDocumentStatus(document, now: now);
  final expiration = parseDateOnly(document.expirationDate);
  final daysLeft = expiration == null
      ? null
      : calendarDaysBetween(now, expiration);
  return DocumentSummary(
    document: document,
    status: status,
    daysLeft: daysLeft,
    nextReminder: nextDocumentReminder(document, today: now),
  );
}

String documentDaysLabel(DocumentSummary summary) {
  final days = summary.daysLeft;
  if (days == null) return 'Tanpa tanggal berlaku';
  if (days < 0) return 'Lewat ${days.abs()} hari';
  if (days == 0) return 'Berakhir hari ini';
  return '$days hari lagi';
}

/// Sorted by urgency: expired, expiring soon, needs attention, active.
List<DocumentSummary> sortDocumentSummaries(
  List<DocumentSummary> summaries,
) {
  final sorted = [...summaries];
  sorted.sort((a, b) {
    final rank = a.status.urgencyRank.compareTo(b.status.urgencyRank);
    if (rank != 0) return rank;
    final aExp = parseDateOnly(a.document.expirationDate);
    final bExp = parseDateOnly(b.document.expirationDate);
    if (aExp != null && bExp != null) {
      final byDate = aExp.compareTo(bExp);
      if (byDate != 0) return byDate;
    } else if (aExp != null || bExp != null) {
      return aExp == null ? 1 : -1;
    }
    final byName = a.document.name.toLowerCase().compareTo(
      b.document.name.toLowerCase(),
    );
    if (byName != 0) return byName;
    return a.document.id.compareTo(b.document.id);
  });
  return sorted;
}
