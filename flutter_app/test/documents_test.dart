import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/logic/documents.dart';
import 'package:motolog/models.dart';

Vehicle _vehicle({
  String? tax,
  String? plate,
  String? insurance,
  String? emission,
  String? sim,
}) => Vehicle(
  id: 'v1',
  name: 'Vario',
  licensePlate: 'B 1',
  vehicleType: 'motorcycle',
  transmissionType: 'matic',
  manufactureYear: 2023,
  currentOdometer: 1000,
  estimatedOdometer: null,
  taxDueDate: tax,
  plateDueDate: plate,
  insuranceDueDate: insurance,
  emissionDueDate: emission,
  simDueDate: sim,
  lastServiceDate: null,
  lastTotalCost: 0,
  logCount: 0,
);

void main() {
  final now = DateTime.utc(2026, 12, 28);

  test('sorts reminders by urgency and labels overdue/due today', () {
    final reminders = documentReminders(
      _vehicle(
        tax: '2027-01-10',
        plate: '2026-12-20',
        insurance: '2026-12-28',
        sim: null,
      ),
      now: now,
    );
    expect(reminders.map((d) => d.label), [
      'Ganti plat (5 tahunan)',
      'Asuransi',
      'Pajak tahunan (STNK)',
    ]);
    expect(reminders[0].overdue, isTrue);
    expect(reminders[0].statusLabel, 'lewat 8 hari');
    expect(reminders[1].dueToday, isTrue);
    expect(reminders[1].statusLabel, 'jatuh tempo hari ini');
    expect(reminders[2].statusLabel, '13 hari lagi');
    expect(reminders[2].urgent, isTrue);
  });

  test('skips missing or malformed dates', () {
    final reminders = documentReminders(
      _vehicle(tax: '', plate: 'bukan-tanggal', emission: '2027-06-01'),
      now: now,
    );
    expect(reminders.map((d) => d.label), ['Uji emisi']);
    expect(reminders.single.urgent, isFalse);
  });
}
