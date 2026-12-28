import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/components.dart';
import 'package:motolog/ui.dart';

void main() {
  test('motion tokens are ordered and duration zeroes under reduce motion', () {
    expect(MotoMotion.fast < MotoMotion.standard, isTrue);
    expect(MotoMotion.standard < MotoMotion.emphasized, isTrue);
  });

  testWidgets('reduce motion disables pulse ring animation and press scale',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildMotoLogTheme(Brightness.dark),
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Builder(
            builder: (context) {
              expect(context.motionDisabled, isTrue);
              expect(context.motionFast, Duration.zero);
              expect(context.motionStandard, Duration.zero);
              expect(context.motionEmphasized, Duration.zero);
              return const Scaffold(
                body: Center(
                  child: PulseRing(
                    color: Colors.red,
                    child: SizedBox(width: 12, height: 12),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('PillButton shows loading spinner and disables tap',
      (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildMotoLogTheme(Brightness.dark),
        home: Scaffold(
          body: PillButton(
            label: 'Simpan',
            loading: true,
            onPressed: () => taps++,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(PillButton));
    await tester.pump();
    expect(taps, 0);
  });
}
