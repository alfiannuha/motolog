import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/screens/pin_screen.dart';
import 'package:motolog/ui.dart';

void main() {
  testWidgets('PIN screen accepts digits, backspace, and survives 200% text',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: buildMotoLogTheme(Brightness.dark),
        home: const MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(2)),
          child: PinScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('MotoLog'), findsOneWidget);
    expect(find.text('Masukkan PIN 6 angka'), findsOneWidget);

    await tester.tap(find.text('1'));
    await tester.tap(find.text('2'));
    await tester.pump();
    expect(tester.takeException(), isNull);

    await tester.tap(find.bySemanticsLabel('Hapus angka'));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
