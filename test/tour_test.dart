import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:tutee/core/widgets/app_tab.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/home/continue_card.dart';
import 'package:tutee/features/tour/tour.dart';
import 'package:tutee/features/tour/tour_arrow.dart';
import 'package:tutee/features/tour/tour_bubble.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

const _lesson = '/unit/a1-u01/lesson/a1-u01-l1';
const phone = Size(390, 844);
const small = Size(320, 568);
const sideways = Size(844, 390);
const upright = Size(820, 1180);
const laptop = Size(1440, 900);

void main() {
  /// Goes through the welcome on a phone, then turns the window to [size].
  Future<GoRouter> startTour(
    WidgetTester tester, {
    Size size = phone,
    double textScale = 1,
  }) async {
    final router = await openApp(tester, progress: const UserProgress());
    await tap(tester, 'Not now');
    await tap(tester, "I'd rather not say");
    await tap(tester, 'Build my plan');
    tester.view.physicalSize = size;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    await tester.pumpAndSettle();
    await tap(tester, "Let's go");
    return router;
  }

  Future<void> toLastStep(WidgetTester tester) async {
    for (final _ in TourStep.values.skip(1)) {
      await tap(tester, 'Next');
    }
  }

  /// The tab called [name], when it is lit.
  Finder litTab(String name) => find.byWidgetPredicate(
    (w) => w is TabIcon && w.on && w.tab.label.toLowerCase() == name,
  );

  Rect arrow(WidgetTester tester) => tester.getRect(find.byType(TourArrow));
  Rect bubble(WidgetTester tester) => tester.getRect(find.byType(TourBubble));

  void expectInside(Size size, Rect rect) {
    final window = Offset.zero & size;
    expect(window.contains(rect.topLeft), isTrue, reason: '$rect');
    expect(window.contains(rect.bottomRight), isTrue, reason: '$rect');
  }

  test('it goes Home, Road, Practice, Me, and ends at the first lesson', () {
    expect(TourStep.values.map((s) => s.name), [
      'home',
      'road',
      'practice',
      'me',
      'start',
    ]);
  });

  for (final size in [phone, small, sideways, upright, laptop]) {
    testWidgets('points at every tab, then at the lesson, at $size', (
      tester,
    ) async {
      final router = await startTour(tester, size: size);
      expect(router.location, '/');

      for (final step in TourStep.values.where((s) => !s.isLast)) {
        expect(find.text(step.title), findsOneWidget);
        final tab = tester.getRect(litTab(step.name));
        expectInside(size, bubble(tester));
        if (size.width < 600) {
          expect(
            arrow(tester).center.dx,
            moreOrLessEquals(tab.center.dx, epsilon: 1),
          );
          expect(arrow(tester).top, bubble(tester).bottom);
          expect(arrow(tester).bottom, lessThan(tab.top));
        } else {
          expect(arrow(tester).left, greaterThan(tab.right));
          expect(arrow(tester).right, bubble(tester).left);
          expect(arrow(tester).top, greaterThan(bubble(tester).top));
          expect(arrow(tester).bottom, lessThan(bubble(tester).bottom));
        }
        await tap(tester, 'Next');
      }

      expect(find.text('Start here'), findsOneWidget);
      expect(find.text('Next'), findsNothing);
      expect(litTab('home'), findsOneWidget);
      // The bright copy lies exactly over the dimmed one.
      final cards = find.byType(ContinueCard);
      expect(cards, findsNWidgets(2));
      final card = tester.getRect(cards.last);
      expect(card, tester.getRect(cards.first));
      // On a small screen the top of the card may be off it, never its button.
      final start = find.text('Start lesson 1').last;
      expectInside(size, tester.getRect(start));
      if (size.height > 800) expectInside(size, card);
      expectInside(size, bubble(tester));
      expect(arrow(tester).top, greaterThan(card.bottom));
      expect(arrow(tester).bottom, bubble(tester).top);

      await tester.tap(start);
      await tester.pumpAndSettle();
      expect(router.location, _lesson);
      expect(find.text('Start lesson'), findsOneWidget);

      // Coming back, the tour is over.
      router.pop();
      await tester.pumpAndSettle();
      expect(router.location, '/');
      expect(find.byType(TourBubble), findsNothing);
      expect(cards, findsOneWidget);
    });
  }

  testWidgets('the page and the tabs are out of reach', (tester) async {
    final router = await startTour(tester);
    await tester.tap(find.text('Road'), warnIfMissed: false);
    await tester.tap(find.text('Start lesson 1'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(router.location, '/');
    expect(find.text('This is Home'), findsOneWidget);

    await toLastStep(tester);
    await tester.tap(find.text('Road'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(router.location, '/');
    expect(find.text('Start here'), findsOneWidget);
  });

  testWidgets('a screen reader finds one Start button at the end', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await startTour(tester);
    expect(find.bySemanticsLabel('Start lesson 1'), findsNothing);
    await toLastStep(tester);
    expect(find.bySemanticsLabel('Start lesson 1'), findsOneWidget);
    semantics.dispose();
  });

  for (final last in [false, true]) {
    testWidgets('Skip on the ${last ? 'last' : 'first'} step stays on Home', (
      tester,
    ) async {
      final router = await startTour(tester);
      if (last) await toLastStep(tester);
      await tap(tester, 'Skip');
      expect(find.byType(TourBubble), findsNothing);
      expect(router.location, '/');
      await tap(tester, 'Start lesson 1');
      expect(router.location, _lesson);
    });
  }

  testWidgets('the back button ends it', (tester) async {
    await startTour(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(TourBubble), findsNothing);
    expect(find.text('Start lesson 1'), findsOneWidget);
  });

  testWidgets('it follows when the window changes', (tester) async {
    await startTour(tester);
    tester.view.physicalSize = laptop;
    await tester.pumpAndSettle();
    expect(
      arrow(tester).left,
      greaterThan(tester.getRect(litTab('home')).right),
    );

    await toLastStep(tester);
    tester.view.physicalSize = phone;
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final cards = find.byType(ContinueCard);
    expect(tester.getRect(cards.last), tester.getRect(cards.first));
    expect(arrow(tester).top, greaterThan(tester.getRect(cards.last).bottom));
  });

  testWidgets('it is only for those who come from the welcome', (tester) async {
    await openApp(tester);
    expect(find.byType(TourBubble), findsNothing);
  });

  for (final size in [small, sideways, upright, laptop]) {
    testWidgets('fits $size with large text', (tester) async {
      await startTour(tester, size: size, textScale: 2);
      for (final step in TourStep.values) {
        expect(tester.takeException(), isNull, reason: step.name);
        expect(bubble(tester).height, greaterThan(100), reason: step.name);
        if (!step.isLast) await tap(tester, 'Next');
      }
      final start = find.text('Start lesson 1').last;
      expect(start.hitTestable(), findsOneWidget);
    });
  }
}
