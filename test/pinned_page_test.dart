import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/practice/pick_card.dart';
import 'package:tutee/features/practice/practice_choices.dart';
import 'package:tutee/features/road/can_do_list.dart';
import 'package:tutee/features/road/level_hero.dart';
import 'package:tutee/features/unit/lesson_rows.dart';
import 'package:tutee/features/unit/unit_intro.dart';

import 'support/app_helpers.dart';

/// An ordinary laptop with the browser's own bars taken off.
const browser = Size(1280, 607);
const progress = UserProgress(completedLessonIds: {'a1-u01-l1'});

void main() {
  Future<void> wheel(WidgetTester tester, Offset at, double by) async {
    final mouse = TestPointer(1, PointerDeviceKind.mouse)..hover(at);
    await tester.sendEventToBinding(mouse.scroll(Offset(0, by)));
    await tester.pumpAndSettle();
  }

  void expectBeside(WidgetTester tester, Finder left, Finder right) {
    expect(tester.getRect(right).left, greaterThan(tester.getRect(left).right));
  }

  for (final level in ['a1', 'a2', 'b1', 'b2', 'c1', 'c2']) {
    testWidgets('$level stays on the left while its units scroll', (
      tester,
    ) async {
      await openApp(tester, location: '/road/$level', size: browser);
      final hero = find.byType(LevelHero);
      final list = find.byType(CanDoList);
      expectBeside(tester, hero, list);

      await wheel(tester, tester.getCenter(hero), 200);
      final heroTop = tester.getTopLeft(hero).dy;
      final listTop = tester.getTopLeft(list).dy;
      await wheel(tester, tester.getCenter(hero), 60);
      expect(tester.getTopLeft(hero).dy, heroTop);
      expect(tester.getTopLeft(list).dy, listTop - 60);
      expect(tester.getRect(hero).top, greaterThan(0));
      expect(tester.getRect(hero).bottom, lessThan(browser.height));
    });
  }

  testWidgets('Practice shows every choice beside the pick', (tester) async {
    await openApp(
      tester,
      location: '/practice',
      size: browser,
      progress: progress,
      cards: waitingCards(),
    );
    final choices = find.byType(PracticeChoices);
    expectBeside(tester, find.byType(PickCard), choices);
    expect(tester.getRect(choices).bottom, lessThan(browser.height));
  });

  testWidgets('a unit has its lessons beside it', (tester) async {
    await openApp(
      tester,
      location: '/unit/a1-u01',
      size: browser,
      progress: progress,
    );
    expectBeside(
      tester,
      find.byType(UnitIntro),
      find.byType(CurrentLessonCard),
    );
  });

  for (final size in const [Size(390, 844), Size(820, 1180), Size(956, 440)]) {
    testWidgets('one column fills a window of $size', (tester) async {
      await openApp(tester, location: '/road/a1', size: size);
      final hero = tester.getRect(find.byType(LevelHero));
      final list = tester.getRect(find.byType(CanDoList, skipOffstage: false));
      expect(list.top, greaterThan(hero.bottom));
      expect(list.width, hero.width);
      expect(hero.left, size.width - hero.right);
      expect(hero.left, lessThanOrEqualTo(32));
    });
  }

  for (final path in ['/road/a1', '/road/b1', '/unit/a1-u01']) {
    for (final size in const [Size(390, 844), browser, Size(1920, 1080)]) {
      testWidgets('$path fits $size with large text', (tester) async {
        await openApp(
          tester,
          location: path,
          size: size,
          textScale: 2,
          progress: progress,
        );
        expect(tester.takeException(), isNull);
      });
    }
  }
}
