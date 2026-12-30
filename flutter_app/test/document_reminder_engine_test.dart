import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/features/documents/domain/document_models.dart';
import 'package:motolog/features/documents/domain/document_reminder_engine.dart';
import 'package:motolog/features/documents/domain/document_status.dart';
import 'package:motolog/features/documents/domain/document_types.dart';
import 'package:motolog/features/documents/domain/month_calendar.dart';

DocumentRecord _doc({
  String name = 'STNK Vario',
  String? expirationDate,
  bool reminderEnabled = true,
  int lead = 3,
  int repeat = 1,
  List<int> additional = const [7, 1],
  List<int> afterExpiration = const [],
  String? override,
  bool isActive = true,
}) => DocumentRecord(
  id: 'doc1',
  vehicleId: 'v1',
  name: name,
  typeId: 'doctype_stnk',
  expirationDate: expirationDate,
  reminderEnabled: reminderEnabled,
  reminderLeadMonths: lead,
  reminderRepeatMonths: repeat,
  additionalReminderDays: additional,
  afterExpirationDays: afterExpiration,
  nextReminderOverride: override,
  isActive: isActive,
);

List<String> _dates(DocumentRecord doc) =>
    computeDocumentReminders(doc).map((item) => item.dueDate).toList();

void main() {
  group('calendar dates', () {
    test('clamps month-end without drift', () {
      final jan31 = DateTime.utc(2026, 1, 31);
      expect(formatDateOnly(addCalendarMonths(jan31, 1)), '2026-02-28');
      expect(formatDateOnly(addCalendarMonths(jan31, 2)), '2026-03-31');
      expect(formatDateOnly(addCalendarMonths(jan31, 3)), '2026-04-30');
      expect(formatDateOnly(addCalendarMonths(jan31, 13)), '2027-02-28');
      final leap = DateTime.utc(2028, 1, 31);
      expect(formatDateOnly(addCalendarMonths(leap, 1)), '2028-02-29');
    });

    test('handles year boundaries backwards', () {
      final mar15 = DateTime.utc(2027, 3, 15);
      expect(formatDateOnly(addCalendarMonths(mar15, -3)), '2026-12-15');
      expect(formatDateOnly(addCalendarMonths(mar15, -4)), '2026-11-15');
      expect(formatDateOnly(addCalendarMonths(mar15, -15)), '2025-12-15');
    });

    test('parses and rejects malformed dates', () {
      expect(parseDateOnly('2027-02-29'), isNull);
      expect(formatDateOnly(parseDateOnly('2027-03-15')!), '2027-03-15');
      expect(parseDateOnly('bukan'), isNull);
      expect(parseReminderTime('18:45'), (hour: 18, minute: 45));
      expect(parseReminderTime(''), (hour: 9, minute: 0));
    });
  });

  group('monthly reminder engine', () {
    test('example schedule: 15 Mar 2027 lead 3 repeat 1 additional 7,1', () {
      final doc = _doc(expirationDate: '2027-03-15');
      final occurrences = computeDocumentReminders(doc);
      expect(occurrences.map((o) => o.dueDate), [
        '2026-12-15',
        '2027-01-15',
        '2027-02-15',
        '2027-03-08',
        '2027-03-14',
      ]);
      expect(occurrences.map((o) => o.kind), [
        ReminderKind.lead,
        ReminderKind.lead,
        ReminderKind.lead,
        ReminderKind.additional,
        ReminderKind.additional,
      ]);
    });

    test('deduplicates additional reminder on same date as monthly', () {
      // 28 days before 15 Mar 2027 is 15 Feb 2027 (already a lead reminder).
      final doc = _doc(
        expirationDate: '2027-03-15',
        additional: const [28, 7, 1, 1],
      );
      final occurrences = computeDocumentReminders(doc);
      expect(occurrences.map((o) => o.dueDate).toList(), [
        '2026-12-15',
        '2027-01-15',
        '2027-02-15',
        '2027-03-08',
        '2027-03-14',
      ]);
      expect(
        occurrences.where((o) => o.dueDate == '2027-02-15').single.kind,
        ReminderKind.lead,
      );
    });

    test('month-end expiration clamps each occurrence from original day', () {
      final doc = _doc(expirationDate: '2027-01-31', additional: const []);
      expect(_dates(doc), ['2026-10-31', '2026-11-30', '2026-12-31']);
    });

    test('supports custom repeat interval and after-expiration reminders', () {
      final doc = _doc(
        expirationDate: '2027-03-15',
        lead: 6,
        repeat: 2,
        additional: const [],
        afterExpiration: const [1, 7],
      );
      expect(_dates(doc), [
        '2026-09-15',
        '2026-11-15',
        '2027-01-15',
        '2027-03-16',
        '2027-03-22',
      ]);
    });

    test('manual override replaces computed schedule', () {
      final doc = _doc(
        expirationDate: '2027-03-15',
        override: '2027-01-02',
      );
      final occurrences = computeDocumentReminders(doc);
      expect(occurrences.single.dueDate, '2027-01-02');
      expect(occurrences.single.kind, ReminderKind.override);
    });

    test('disabled reminder or missing expiration yields no occurrences', () {
      expect(_dates(_doc(expirationDate: '2027-03-15', reminderEnabled: false)),
          isEmpty);
      expect(_dates(_doc(expirationDate: null)), isEmpty);
    });

    test('zero repeat falls back to single lead reminder', () {
      final doc = _doc(expirationDate: '2027-03-15', repeat: 0);
      expect(_dates(doc), ['2026-12-15', '2027-03-08', '2027-03-14']);
    });

    test('notification ids are deterministic and distinct per date', () {
      expect(
        reminderNotificationId('doc1', '2027-01-15'),
        reminderNotificationId('doc1', '2027-01-15'),
      );
      expect(
        reminderNotificationId('doc1', '2027-01-15'),
        isNot(reminderNotificationId('doc1', '2027-02-15')),
      );
      final occurrences = computeDocumentReminders(
        _doc(expirationDate: '2027-03-15'),
      );
      final ids = occurrences
          .map((o) => reminderNotificationId('doc1', o.dueDate))
          .toSet();
      expect(ids.length, occurrences.length);
    });

    test('next reminder picks first occurrence on or after today', () {
      final doc = _doc(expirationDate: '2027-03-15');
      expect(
        nextDocumentReminder(doc, today: DateTime.utc(2026, 12, 28))?.dueDate,
        '2027-01-15',
      );
      expect(
        nextDocumentReminder(doc, today: DateTime.utc(2027, 3, 15)),
        isNull,
      );
    });
  });

  group('document status', () {
    final now = DateTime.utc(2026, 12, 28);

    test('classifies active, upcoming, expired, disabled, no expiry', () {
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2027-06-15'),
          now: now,
        ),
        DocumentStatus.active,
      );
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2027-03-15'),
          now: now,
        ),
        DocumentStatus.upcomingExpiration,
      );
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2026-12-27'),
          now: now,
        ),
        DocumentStatus.expired,
      );
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2027-03-15', reminderEnabled: false),
          now: now,
        ),
        DocumentStatus.reminderDisabled,
      );
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: null),
          now: now,
        ),
        DocumentStatus.noExpirationDate,
      );
    });

    test('expired wins over reminder disabled', () {
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2026-12-01', reminderEnabled: false),
          now: now,
        ),
        DocumentStatus.expired,
      );
    });

    test('upcoming window uses calendar months, minimum one month', () {
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2027-01-20', lead: 0),
          now: now,
        ),
        DocumentStatus.upcomingExpiration,
      );
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2027-02-20', lead: 0),
          now: now,
        ),
        DocumentStatus.active,
      );
      // Lead 3 months from 15 Mar 2027 starts 15 Dec 2026.
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2027-03-15', lead: 3),
          now: DateTime.utc(2026, 12, 14),
        ),
        DocumentStatus.active,
      );
      expect(
        evaluateDocumentStatus(
          _doc(expirationDate: '2027-03-15', lead: 3),
          now: DateTime.utc(2026, 12, 15),
        ),
        DocumentStatus.upcomingExpiration,
      );
    });

    test('days label and summary', () {
      final expired = summarizeDocument(
        _doc(expirationDate: '2026-12-20'),
        now: now,
      );
      expect(expired.daysLeft, -8);
      expect(documentDaysLabel(expired), 'Lewat 8 hari');
      expect(expired.actionLabel, 'Perpanjang sekarang');
      final upcoming = summarizeDocument(
        _doc(expirationDate: '2026-12-28'),
        now: now,
      );
      expect(documentDaysLabel(upcoming), 'Berakhir hari ini');
      final noExpiry = summarizeDocument(_doc(expirationDate: null), now: now);
      expect(documentDaysLabel(noExpiry), 'Tanpa tanggal berlaku');
    });

    test('sorts by urgency: expired, upcoming, attention, active', () {
      final summaries = [
        summarizeDocument(_doc(expirationDate: '2027-09-01'), now: now),
        summarizeDocument(
          _doc(expirationDate: '2027-01-10', name: 'Plat Nomor'),
          now: now,
        ),
        summarizeDocument(
          _doc(expirationDate: null, name: 'BPKB'),
          now: now,
        ),
        summarizeDocument(
          _doc(expirationDate: '2026-11-01', name: 'Asuransi'),
          now: now,
        ),
      ].map((summary) {
        return summary;
      }).toList();
      final sorted = sortDocumentSummaries(summaries);
      expect(sorted.map((s) => s.document.name).toList(), [
        'Asuransi',
        'Plat Nomor',
        'BPKB',
        'STNK Vario',
      ]);
      expect(sorted.first.status, DocumentStatus.expired);
      expect(sorted.last.status, DocumentStatus.active);
    });
  });

  group('built-in types', () {
    test('covers required defaults and is extensible', () {
      final names = builtInDocumentTypes.map((t) => t.name).toList();
      expect(
        names,
        containsAll([
          'STNK',
          'Plat Nomor',
          'SIM',
          'Asuransi Kendaraan',
          'Sertifikat Uji Emisi',
          'BPKB',
          'Dokumen Lain',
        ]),
      );
      final bpkb = builtInDocumentTypes.firstWhere((t) => t.id == 'doctype_bpkb');
      expect(bpkb.allowsExpiration, isFalse);
      final sim = builtInDocumentTypes.firstWhere((t) => t.id == 'doctype_sim');
      expect(sim.fields.any((f) => f.key == 'license_category'), isTrue);
    });
  });
}
