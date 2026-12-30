import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/components/animated_nav_bar.dart';
import 'package:motolog/ui.dart';

const _destinations = [
  AnimatedNavDestination(
    label: 'Home',
    iconAsset: 'assets/icons/navigation/home.svg',
  ),
  AnimatedNavDestination(
    label: 'Garasi',
    iconAsset: 'assets/icons/navigation/garage.svg',
  ),
  AnimatedNavDestination(
    label: 'Rides',
    iconAsset: 'assets/icons/navigation/rides.svg',
  ),
  AnimatedNavDestination(
    label: 'Service',
    iconAsset: 'assets/icons/navigation/service.svg',
  ),
  AnimatedNavDestination(
    label: 'Insights',
    iconAsset: 'assets/icons/navigation/insights.svg',
  ),
];

class _Harness extends StatefulWidget {
  const _Harness({this.reduceMotion = false});

  final bool reduceMotion;

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  int index = 0;

  void rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildMotoLogTheme(Brightness.dark),
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: widget.reduceMotion),
        child: Scaffold(
          body: const SizedBox.expand(),
          bottomNavigationBar: AnimatedNavBar(
            destinations: _destinations,
            selectedIndex: index,
            onSelected: (value) => setState(() => index = value),
          ),
        ),
      ),
    );
  }
}

void main() {
  testWidgets('renders all destinations with SVG icons and selects on tap', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness());
    await tester.pumpAndSettle();
    expect(find.byType(AnimatedNavItem), findsNWidgets(5));
    expect(find.byType(SvgPicture), findsNWidgets(5));
    for (final destination in _destinations) {
      expect(find.text(destination.label), findsOneWidget);
    }
    var items = tester
        .widgetList<AnimatedNavItem>(find.byType(AnimatedNavItem))
        .toList();
    expect(items[0].selected, isTrue);
    expect(items[1].selected, isFalse);

    await tester.tap(find.text('Garasi'));
    await tester.pump();
    items = tester
        .widgetList<AnimatedNavItem>(find.byType(AnimatedNavItem))
        .toList();
    expect(items[1].selected, isTrue);
    expect(items[0].selected, isFalse);
    await tester.pumpAndSettle();
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets(
    'selection animates color and scale then settles without replay',
    (tester) async {
      await tester.pumpWidget(const _Harness());
      await tester.pumpAndSettle();
      final tokens = MotoLogTokens.dark;
      final garage = find.byKey(
        const ValueKey('assets/icons/navigation/garage.svg'),
      );
      ColorFilter filterFor(Finder item) {
        final filtered = tester.widget<ColorFiltered>(
          find.descendant(of: item, matching: find.byType(ColorFiltered)).first,
        );
        return filtered.colorFilter;
      }

      expect(
        filterFor(garage),
        ColorFilter.mode(tokens.textSecondary, BlendMode.srcIn),
      );

      final state = tester.state<_HarnessState>(find.byType(_Harness));
      await tester.tap(find.text('Garasi'));
      await tester.pump();
      expect(tester.binding.transientCallbackCount, greaterThan(0));
      await tester.pump(const Duration(milliseconds: 150));
      expect(tester.binding.transientCallbackCount, greaterThan(0));
      final midFilter = filterFor(garage);
      expect(
        midFilter,
        isNot(ColorFilter.mode(tokens.accent, BlendMode.srcIn)),
      );
      expect(
        midFilter,
        isNot(ColorFilter.mode(tokens.textSecondary, BlendMode.srcIn)),
      );
      await tester.pumpAndSettle();
      expect(
        filterFor(garage),
        ColorFilter.mode(tokens.accent, BlendMode.srcIn),
      );
      expect(
        filterFor(
          find.byKey(const ValueKey('assets/icons/navigation/home.svg')),
        ),
        ColorFilter.mode(tokens.textSecondary, BlendMode.srcIn),
      );

      // Parent rebuild with unchanged selection must not restart the animation.
      state.rebuild();
      await tester.pump();
      expect(
        filterFor(garage),
        ColorFilter.mode(tokens.accent, BlendMode.srcIn),
      );
    },
  );

  testWidgets('reduced motion jumps directly to the selected state', (
    tester,
  ) async {
    await tester.pumpWidget(const _Harness(reduceMotion: true));
    await tester.pumpAndSettle();
    final insights = find.byKey(
      const ValueKey('assets/icons/navigation/insights.svg'),
    );
    final item = tester.widget<AnimatedNavItem>(
      find.byType(AnimatedNavItem).at(4),
    );
    item.onTap();
    await tester.pump();
    expect(
      tester
          .widget<AnimatedNavItem>(find.byType(AnimatedNavItem).at(4))
          .selected,
      isTrue,
    );
    final filtered = tester.widget<ColorFiltered>(
      find.descendant(of: insights, matching: find.byType(ColorFiltered)).first,
    );
    expect(
      filtered.colorFilter,
      ColorFilter.mode(MotoLogTokens.dark.accent, BlendMode.srcIn),
    );
  });

  testWidgets('items expose accessible labels, selected state and tap action', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(const _Harness());
    await tester.pumpAndSettle();
    final home = tester.getSemantics(find.bySemanticsLabel('Home').first);
    expect(
      home,
      matchesSemantics(
        label: 'Home',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    final garage = tester.getSemantics(find.bySemanticsLabel('Garasi').first);
    expect(
      garage,
      matchesSemantics(
        label: 'Garasi',
        isButton: true,
        hasSelectedState: true,
        hasTapAction: true,
      ),
    );
    final size = tester.getSize(find.byType(AnimatedNavItem).at(1));
    expect(size.height, greaterThanOrEqualTo(MotoDims.minTouch));
    expect(size.width, greaterThanOrEqualTo(MotoDims.minTouch));
    handle.dispose();
  });
}
