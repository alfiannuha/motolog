import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/ui.dart';

void main() {
  group('design system', () {
    test('dark and light tokens match MotoLog palette', () {
      expect(MotoLogTokens.dark.background, const Color(0xFF0B0D10));
      expect(MotoLogTokens.dark.backgroundAlt, const Color(0xFF11151A));
      expect(MotoLogTokens.dark.surface, const Color(0xFF15191F));
      expect(MotoLogTokens.dark.surfaceAlt, const Color(0xFF1C222A));
      expect(MotoLogTokens.dark.textPrimary, const Color(0xFFF4F5F7));
      expect(MotoLogTokens.dark.textSecondary, const Color(0xFF9299A4));
      expect(MotoLogTokens.dark.textMuted, const Color(0xFF626B77));
      expect(MotoLogTokens.dark.accent, const Color(0xFFFF6B2C));
      expect(MotoLogTokens.dark.filledButton, const Color(0xFFFF6B2C));
      expect(MotoLogTokens.dark.statusHealthy, const Color(0xFF39C98A));
      expect(MotoLogTokens.dark.statusWarning, const Color(0xFFF5B942));
      expect(MotoLogTokens.dark.statusOverdue, const Color(0xFFF06464));
      expect(MotoLogTokens.dark.statusInfo, const Color(0xFF55A6F7));

      expect(MotoLogTokens.light.background, const Color(0xFFF4F5F7));
      expect(MotoLogTokens.light.surface, const Color(0xFFFFFFFF));
      expect(MotoLogTokens.light.textPrimary, const Color(0xFF11151A));
      expect(MotoLogTokens.light.textSecondary, const Color(0xFF5A6472));
      expect(MotoLogTokens.light.accent, const Color(0xFFC2410C));
      expect(MotoLogTokens.light.filledButton, const Color(0xFFC2410C));
      expect(MotoLogTokens.light.statusHealthy, const Color(0xFF167A53));
      expect(MotoLogTokens.light.statusWarning, const Color(0xFF8A5A00));
      expect(MotoLogTokens.light.statusOverdue, const Color(0xFFC03636));
    });

    test('theme covers tabs, chips, sheets, dialogs and navigation', () {
      for (final brightness in Brightness.values) {
        final theme = buildMotoLogTheme(brightness);
        expect(theme.navigationBarTheme.labelTextStyle, isNotNull);
        expect(theme.tabBarTheme.indicatorColor, isNotNull);
        expect(theme.chipTheme.shape, isA<StadiumBorder>());
        expect(theme.bottomSheetTheme.showDragHandle, isTrue);
        expect(theme.dialogTheme.shape, isA<RoundedRectangleBorder>());
        expect(
          theme.textTheme.headlineMedium!.fontSize,
          28,
        );
      }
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
