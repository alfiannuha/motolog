import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/ui.dart';

void main() {
  group('design system', () {
    test('dark and light tokens match MotoLog palette', () {
      expect(MotoLogTokens.dark.background, const Color(0xFF08090B));
      expect(MotoLogTokens.dark.surface, const Color(0xFF1C1C1E));
      expect(MotoLogTokens.dark.textPrimary, const Color(0xFFFFFFFF));
      expect(MotoLogTokens.dark.textSecondary, const Color(0xFF98989F));
      expect(MotoLogTokens.dark.accent, const Color(0xFF0A84FF));
      expect(MotoLogTokens.dark.filledButton, const Color(0xFF0071E3));
      expect(MotoLogTokens.dark.statusHealthy, const Color(0xFF30D158));
      expect(MotoLogTokens.dark.statusWarning, const Color(0xFFFFB340));
      expect(MotoLogTokens.dark.statusOverdue, const Color(0xFFFF6961));

      expect(MotoLogTokens.light.background, const Color(0xFFF2F2F7));
      expect(MotoLogTokens.light.surface, const Color(0xFFFFFFFF));
      expect(MotoLogTokens.light.textPrimary, const Color(0xFF111114));
      expect(MotoLogTokens.light.textSecondary, const Color(0xFF5C5C62));
      expect(MotoLogTokens.light.accent, const Color(0xFF0066D6));
      expect(MotoLogTokens.light.filledButton, const Color(0xFF0066D6));
      expect(MotoLogTokens.light.statusHealthy, const Color(0xFF047857));
      expect(MotoLogTokens.light.statusWarning, const Color(0xFF92610A));
      expect(MotoLogTokens.light.statusOverdue, const Color(0xFFB91C1C));
    });

    test('theme exposes tokens, card radius 20 and 52px pill buttons', () {
      for (final brightness in Brightness.values) {
        final theme = buildMotoLogTheme(brightness);
        expect(theme.extension<MotoLogTokens>(), isNotNull);
        final shape = theme.cardTheme.shape as RoundedRectangleBorder;
        expect(shape.borderRadius, BorderRadius.circular(20));
        expect(
          theme.filledButtonTheme.style!.minimumSize!.resolve({})!.height,
          52,
        );
        expect(
          theme.outlinedButtonTheme.style!.minimumSize!.resolve({})!.height,
          52,
        );
        expect(MotoDims.minTouch, 48);
      }
    });

    testWidgets('status badge shows color, icon and text', (tester) async {
      for (final brightness in Brightness.values) {
        final theme = buildMotoLogTheme(brightness);
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(body: StatusBadge(status: 'critical')),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Overdue'), findsOneWidget);
        expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
        final tokens = theme.extension<MotoLogTokens>()!;
        final text = tester.widget<Text>(find.text('Overdue'));
        expect(text.style?.color, tokens.statusOverdue);
      }
    });

    testWidgets('motion helper respects disableAnimations', (tester) async {
      bool? disabled;
      Duration? duration;
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Builder(
              builder: (context) {
                disabled = context.motionDisabled;
                duration = context.motionDuration(const Duration(milliseconds: 100));
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      expect(disabled, isTrue);
      expect(duration, Duration.zero);
    });

    testWidgets('odometer style uses tabular figures at 40sp', (tester) async {
      late TextStyle style;
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: Builder(
            builder: (context) {
              style = odometerTextStyle(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(style.fontSize, 40);
      expect(style.fontFeatures, isNotNull);
      expect(style.fontFeatures!.first.feature, 'tnum');
    });
  });
}
