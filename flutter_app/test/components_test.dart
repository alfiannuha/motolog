import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/components.dart';
import 'package:motolog/ui.dart';

void main() {
  group('shared components', () {
    testWidgets('Pressable scales to 0.97, restores and fires light haptic',
        (tester) async {
      final calls = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
        calls.add(call);
        return null;
      });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null),
      );

      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: Scaffold(
            body: Center(
              child: Pressable(
                onTap: () => tapped = true,
                child: const SizedBox(
                  width: 120,
                  height: 120,
                  child: Center(child: Text('Tekan')),
                ),
              ),
            ),
          ),
        ),
      );
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Tekan')),
      );
      await tester.pump();
      expect(
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
        0.97,
      );
      await gesture.up();
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
      expect(
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
        1.0,
      );
      expect(
        calls.any(
          (call) =>
              call.method == 'HapticFeedback.vibrate' &&
              call.arguments == 'HapticFeedbackType.lightImpact',
        ),
        isTrue,
      );
    });

    testWidgets('MotoCard passes taps and PillButton is 52px tall',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.light),
          home: Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 300,
                    child: MotoCard(
                      onTap: () => tapped = true,
                      padding: const EdgeInsets.all(16),
                      child: const Text('Kartu'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  PillButton(label: 'Simpan', onPressed: () {}),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Kartu'));
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
      expect(tester.getSize(find.byType(FilledButton)).height, 52);
    });

    testWidgets('segmented control slides indicator for 250ms', (tester) async {
      var selected = 0;
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => Center(
                child: SizedBox(
                  width: 300,
                  child: MotoSegmentedControl(
                    labels: const ['Komponen', 'Perawatan', 'Dokumen'],
                    selectedIndex: selected,
                    onChanged: (value) => setState(() => selected = value),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Perawatan'));
      await tester.pump();
      final indicator = tester.widget<AnimatedPositioned>(
        find.byType(AnimatedPositioned),
      );
      expect(indicator.left, 100);
      expect(indicator.duration, MotoMotion.standard);
      expect(selected, 1);
    });

    testWidgets('segmented control and skeleton honor disableAnimations',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Scaffold(
              body: Column(
                children: [
                  MotoSegmentedControl(
                    labels: const ['A', 'B'],
                    selectedIndex: 0,
                    onChanged: (_) {},
                  ),
                  const SkeletonBox(width: 120),
                ],
              ),
            ),
          ),
        ),
      );
      expect(
        tester
            .widget<AnimatedPositioned>(find.byType(AnimatedPositioned))
            .duration,
        Duration.zero,
      );
      expect(find.byType(ShaderMask), findsNothing);
    });

    testWidgets('skeleton shimmer paints and disposes cleanly', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: const Scaffold(body: SkeletonBox(width: 120)),
        ),
      );
      expect(find.byType(ShaderMask), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('entrance fades and rises once, max 8 staggered', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.light),
          home: const Scaffold(
            body: EntranceItem(
              key: ValueKey('entrance-0'),
              index: 0,
              child: Text('Masuk'),
            ),
          ),
        ),
      );
      expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0);
      await tester.pumpAndSettle();
      expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 1);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.light),
          home: const Scaffold(
            body: EntranceItem(
              key: ValueKey('entrance-8'),
              index: 8,
              child: Text('Tanpa animasi'),
            ),
          ),
        ),
      );
      expect(find.byType(Opacity), findsNothing);
      expect(find.text('Tanpa animasi'), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.light),
          home: const MediaQuery(
            data: MediaQueryData(disableAnimations: true),
            child: Scaffold(
              body: EntranceItem(
                key: ValueKey('entrance-static'),
                index: 0,
                child: Text('Statis'),
              ),
            ),
          ),
        ),
      );
      expect(find.byType(Opacity), findsNothing);
    });

    testWidgets('section header, stat tile, empty state, skeleton render cleanly',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: Scaffold(
            body: ListView(
              children: [
                SectionHeader(title: 'Ringkasan', actionLabel: 'Lihat', onAction: () {}),
                const StatTile(label: 'Odometer', value: '12.345', unit: 'km', emphasized: true),
                EmptyState(
                  icon: Icons.two_wheeler_outlined,
                  title: 'Belum ada data',
                  message: 'Tambahkan catatan pertama.',
                  actionLabel: 'Tambah',
                  onAction: () {},
                ),
              ],
            ),
          ),
        ),
      );
      expect(find.text('Ringkasan'), findsOneWidget);
      expect(find.text('12.345'), findsOneWidget);
      expect(find.text('Belum ada data'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.light),
          home: const Scaffold(body: ListSkeleton(count: 2)),
        ),
      );
      expect(find.byType(SkeletonBox), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('components survive 200% text scale', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.light),
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 320,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MotoSegmentedControl(
                        labels: const ['Komponen', 'Perawatan', 'Dokumen'],
                        selectedIndex: 0,
                        onChanged: (_) {},
                      ),
                      const SizedBox(height: 8),
                      PillButton(label: 'Simpan perubahan', onPressed: () {}),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
