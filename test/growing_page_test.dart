import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/pages/growing_page.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/motion/grow.dart';
import 'package:tutee/core/widgets/motion/tap_spot.dart';

void main() {
  Future<void> show(
    WidgetTester tester, {
    TargetPlatform platform = TargetPlatform.android,
    bool still = false,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(platform: platform),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: TapSpot(child: child!),
      ),
      home: Builder(
        builder: (context) => Scaffold(
          body: Align(
            alignment: Alignment.bottomLeft,
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
                const GrowingPage<void>(
                  child: Scaffold(body: Center(child: Text('level'))),
                ).createRoute(context),
              ),
              child: const Text('A1'),
            ),
          ),
        ),
      ),
    ),
  );

  Offset level(WidgetTester tester) => tester.getCenter(find.text('level'));

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('it grows from the tap and folds back: ${platform.name}', (
      tester,
    ) async {
      await show(tester, platform: platform);
      final button = tester.getCenter(find.text('A1'));
      await tester.tap(find.text('A1'));
      await tester.pump();
      await tester.pump(AppMotion.open ~/ 2);
      expect(tester.widget<Grow>(find.byType(Grow)).from, button);
      // Neither page slides.
      expect(level(tester), const Offset(400, 300));
      expect(tester.getCenter(find.text('A1')), button);

      await tester.pumpAndSettle();
      expect(find.text('A1'), findsNothing);
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pump();
      await tester.pump(AppMotion.close ~/ 2);
      expect(tester.getCenter(find.text('A1')), button);
      await tester.pumpAndSettle();
      expect(find.text('level'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('on an iPhone the page still follows a swipe back', (
    tester,
  ) async {
    await show(tester, platform: TargetPlatform.iOS);
    await tester.tap(find.text('A1'));
    await tester.pumpAndSettle();

    final finger = await tester.startGesture(const Offset(5, 300));
    await finger.moveBy(const Offset(60, 0));
    await finger.moveBy(const Offset(300, 0));
    await tester.pump();
    expect(level(tester).dx, greaterThan(600));
    expect(find.text('A1'), findsOneWidget);

    await finger.moveBy(const Offset(200, 0));
    await finger.up();
    await tester.pumpAndSettle();
    expect(find.text('level'), findsNothing);
  });

  testWidgets('with reduce motion on, there is no circle', (tester) async {
    await show(tester, still: true);
    await tester.tap(find.text('A1'));
    await tester.pump();
    await tester.pump(AppMotion.open ~/ 2);
    final paint = find.descendant(
      of: find.byType(Grow),
      matching: find.byType(CustomPaint),
    );
    expect(tester.widget<CustomPaint>(paint.first).painter, isNull);
    await tester.pumpAndSettle();
    expect(find.text('level'), findsOneWidget);
  });
}
