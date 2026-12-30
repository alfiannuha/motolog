import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/logic/odometer.dart';

void main() {
  OdometerRecord record(String date, int km, [String? id]) =>
      OdometerRecord(id: id, date: date, odometer: km);

  test('rejects readings below the previous or above the next odo', () {
    final existing = [
      record('2026-01-01', 1000, 'a'),
      record('2026-01-10', 2000, 'b'),
    ];
    expect(
      validateOdometerReading(
        date: '2026-01-05',
        odometer: 900,
        existing: existing,
      ).error,
      isNotNull,
    );
    expect(
      validateOdometerReading(
        date: '2026-01-05',
        odometer: 2100,
        existing: existing,
      ).error,
      isNotNull,
    );
    expect(
      validateOdometerReading(
        date: '2026-01-05',
        odometer: 1500,
        existing: existing,
      ).ok,
      isTrue,
    );
  });

  test(
    'excludes the edited log and asks to confirm spikes over 1.000 km/day',
    () {
      final existing = [
        record('2026-01-01', 1000, 'a'),
        record('2026-01-02', 5000, 'b'),
      ];
      expect(
        validateOdometerReading(
          date: '2026-01-02',
          odometer: 5000,
          existing: existing,
          excludeId: 'b',
        ).requiresConfirmation,
        isTrue,
      );
      final exact = validateOdometerReading(
        date: '2026-01-02',
        odometer: 2000,
        existing: [record('2026-01-01', 1000)],
      );
      expect(exact.ok && !exact.requiresConfirmation, isTrue);
    },
  );
}
