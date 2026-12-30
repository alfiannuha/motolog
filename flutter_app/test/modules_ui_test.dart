import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/features/components/domain/component_due.dart';
import 'package:motolog/features/components/domain/component_models.dart';
import 'package:motolog/features/components/presentation/component_ui.dart';
import 'package:motolog/features/documents/domain/document_models.dart';
import 'package:motolog/features/documents/domain/document_status.dart';
import 'package:motolog/features/documents/presentation/document_ui.dart';
import 'package:motolog/screens/document_reminders_screen.dart';
import 'package:motolog/screens/vehicle_components_screen.dart';
import 'package:motolog/ui.dart';

Widget _host(Widget child) => MaterialApp(
  theme: buildMotoLogTheme(Brightness.dark),
  home: Scaffold(
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: SizedBox(width: 360, child: child),
    ),
  ),
);

void main() {
  testWidgets('DocumentReminderCard shows non-color status, expiry and next action',
      (tester) async {
    final now = DateTime.utc(2026, 12, 28);
    final summary = summarizeDocument(
      const DocumentRecord(
        id: 'd1',
        vehicleId: 'v1',
        name: 'STNK Vario',
        expirationDate: '2026-12-20',
        reminderLeadMonths: 3,
        reminderRepeatMonths: 1,
        additionalReminderDays: [7, 1],
      ),
      now: now,
    );
    await tester.pumpWidget(
      _host(
        DocumentReminderCard(
          summary: summary,
          vehicleName: 'Vario 125',
          typeName: 'STNK',
        ),
      ),
    );
    expect(find.text('STNK Vario'), findsOneWidget);
    expect(find.text('Vario 125 · STNK'), findsOneWidget);
    expect(find.text('Kedaluwarsa'), findsOneWidget);
    expect(find.text('Lewat 8 hari'), findsOneWidget);
    expect(find.text('Berlaku s.d. 2026-12-20'), findsOneWidget);
    expect(find.text('Perpanjang sekarang'), findsOneWidget);
    expect(
      find.textContaining('Pengingat berikutnya: -'),
      findsOneWidget,
    );
  });

  testWidgets('DocumentReminderCard handles no expiration and disabled reminder',
      (tester) async {
    final now = DateTime.utc(2026, 12, 28);
    await tester.pumpWidget(
      _host(
        Column(
          children: [
            DocumentReminderCard(
              summary: summarizeDocument(
                const DocumentRecord(id: 'b', vehicleId: 'v1', name: 'BPKB'),
                now: now,
              ),
            ),
            DocumentReminderCard(
              summary: summarizeDocument(
                const DocumentRecord(
                  id: 'd',
                  vehicleId: 'v1',
                  name: 'Asuransi',
                  expirationDate: '2027-02-01',
                  reminderEnabled: false,
                ),
                now: now,
              ),
            ),
          ],
        ),
      ),
    );
    expect(find.text('Tanpa masa berlaku'), findsOneWidget);
    expect(find.text('Pengingat nonaktif'), findsOneWidget);
    expect(find.text('Aktifkan pengingat'), findsOneWidget);
    expect(find.text('Tanpa tanggal berlaku'), findsOneWidget);
  });

  testWidgets('ComponentCard shows condition, due summary and missing odometer',
      (tester) async {
    const component = VehicleComponent(
      id: 'c1',
      vehicleId: 'v1',
      name: 'Oli Mesin',
      category: 'Pelumas',
      brand: 'Yamalube',
      condition: 'fair',
      installationOdometer: 1000,
      replacementIntervalKm: 3000,
    );
    final due = computeComponentDue(
      component,
      currentOdometer: 4500,
      now: DateTime.utc(2026, 12, 28),
    );
    expect(due.status, 'overdue');

    await tester.pumpWidget(
      _host(ComponentCard(component: component, due: due)),
    );
    expect(find.text('Oli Mesin'), findsOneWidget);
    expect(find.text('Pelumas'), findsOneWidget);
    expect(find.text('Cukup'), findsOneWidget);
    expect(find.text('Terlambat'), findsOneWidget);
    expect(find.text('Oli Mesin'), findsOneWidget);

    final missing = computeComponentDue(
      component,
      currentOdometer: null,
      now: DateTime.utc(2026, 12, 28),
    );
    await tester.pumpWidget(
      _host(ComponentCard(component: component, due: missing)),
    );
    expect(
      find.text('Odometer belum tersedia untuk menghitung jadwal km'),
      findsOneWidget,
    );
    expect(find.text('Odometer tidak tersedia'), findsOneWidget);
  });

  test('presentation helpers format labels and rupiah', () {
    expect(formatRupiah(1250000), 'Rp 1.250.000');
    expect(formatRupiah(null), '-');
    expect(componentDueSummary(
      const ComponentDue(
        status: 'ok',
        nextOdometer: 4000,
        nextDate: null,
        remainingKm: 1500,
        remainingDays: null,
        odometerAvailable: true,
        mileageScheduled: true,
        timeScheduled: false,
      ),
    ), 'sisa 1.500 km');
    expect(
      componentIntervalLabel(
        const VehicleComponent(
          id: 'c1',
          vehicleId: 'v1',
          name: 'Oli',
          category: 'Pelumas',
          replacementIntervalKm: 3000,
          replacementIntervalMonths: 3,
        ),
      ),
      '3.000 km / 3 bulan',
    );
    expect(componentDueLabel('dueSoon'), 'Segera diganti');
    expect(nextReminderLabel(null), '-');
    expect(reminderKindLabel(ReminderKind.lead), isNotEmpty);
  });
}
