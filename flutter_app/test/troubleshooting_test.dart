import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/logic/troubleshooting.dart';
import 'package:motolog/screens/troubleshooting_screen.dart';
import 'package:motolog/ui.dart';

void main() {
  testWidgets('wizard moves forward, back, and branches to hazard state',
      (tester) async {
    final flow = buildTroubleshootingFlows().first;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildMotoLogTheme(Brightness.dark),
        home: TroubleshootingWizardScreen(flow: flow),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Langkah 1 dari ${flow.steps.length}'), findsOneWidget);
    await tester.tap(find.text('Tidak'));
    await tester.pumpAndSettle();
    expect(find.text('Langkah 2 dari ${flow.steps.length}'), findsOneWidget);

    await tester.tap(find.text('Kembali'));
    await tester.pumpAndSettle();
    expect(find.text('Langkah 1 dari ${flow.steps.length}'), findsOneWidget);

    await tester.tap(find.text('Ya'));
    await tester.pumpAndSettle();
    expect(find.text(hazardTitle), findsOneWidget);
    expect(find.text('Buka SOS'), findsOneWidget);
  });

  testWidgets('wizard reaches completion state', (tester) async {
    final flow = buildTroubleshootingFlows()
        .firstWhere((item) => item.id == 'flat_tire');
    await tester.pumpWidget(
      MaterialApp(
        theme: buildMotoLogTheme(Brightness.dark),
        home: TroubleshootingWizardScreen(flow: flow),
      ),
    );
    await tester.pumpAndSettle();
    for (var i = 1; i < flow.steps.length; i++) {
      await tester.tap(find.text('Lanjut'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Panduan selesai'), findsOneWidget);
    expect(find.text('Cari tambal ban terdekat'), findsOneWidget);
  });
}
