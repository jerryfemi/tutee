import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/app_side_bar.dart';
import 'package:tutee/core/widgets/app_tab_bar.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/core/widgets/squishy_button.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/home/continue_card.dart';
import 'package:tutee/features/home/side_cards.dart';
import 'package:tutee/features/road/here_card.dart';
import 'package:tutee/features/road/road_shape.dart';
import 'package:tutee/features/road/road_stop.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

const phone = Size(440, 956);
const sideways = Size(956, 440);
const upright = Size(820, 1180);
const laptop = Size(1440, 900);
const monitor = Size(1920, 1080);

void main() {
  Finder item(String label) =>
      find.descendant(of: find.byType(AppSideBar), matching: find.text(label));

  testWidgets('the width of the window decides the size', (tester) async {
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1;
    for (final (width, expected) in [
      (599.0, ScreenSize.phone),
      (600.0, ScreenSize.tablet),
      (1099.0, ScreenSize.tablet),
      (1100.0, ScreenSize.desktop),
    ]) {
      tester.view.physicalSize = Size(width, 800);
      late ScreenSize size;
      await tester.pumpWidget(
        MediaQuery.fromView(
          view: tester.view,
          child: Builder(
            builder: (context) {
              size = ScreenSize.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(size, expected, reason: '$width');
    }
  });

  group('navigation', () {
    testWidgets('a phone has the bar, wider screens the sidebar', (
      tester,
    ) async {
      for (final (size, slim) in [
        (phone, null),
        (sideways, true),
        (upright, true),
        (laptop, false),
      ]) {
        await openApp(tester, size: size);
        final sideBar = find.byType(AppSideBar);
        expect(
          find.byType(AppTabBar),
          slim == null ? findsOneWidget : findsNothing,
        );
        if (slim == null) {
          expect(sideBar, findsNothing);
        } else {
          expect(tester.widget<AppSideBar>(sideBar).slim, slim);
          expect(tester.getSize(sideBar).height, size.height);
        }
      }
    });

    testWidgets('each item opens its screen', (tester) async {
      final semantics = tester.ensureSemantics();
      final router = await openApp(
        tester,
        size: laptop,
        cards: waitingCards(),
      );
      expect(
        tester.getSemantics(item('Practice')),
        isSemantics(value: '9 words to review', isSelected: false),
      );
      for (final (label, path) in [
        ('Road', '/road'),
        ('Practice', '/practice'),
        ('Me', '/me'),
        ('Home', '/'),
      ]) {
        await tapOn(tester, item(label));
        expect(router.location, path);
        expect(
          tester.getSemantics(item(label)),
          isSemantics(isSelected: true),
        );
      }
      semantics.dispose();
    });

    testWidgets('an item clicked with a mouse turns blue, never black', (
      tester,
    ) async {
      await openApp(tester, size: laptop);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      final road = tester.getCenter(item('Road'));
      await mouse.moveTo(road);
      await tester.pumpAndSettle();
      await mouse.down(road);
      await mouse.up();

      final ink = find.ancestor(
        of: item('Road'),
        matching: find.byType(Material),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
        expect(ink.first, isNot(paints..rrect(color: Colors.black)));
      }
      expect(ink.first, paints..rrect(color: AppColors.primary));
    });

    testWidgets('resizing the window keeps the open tab', (tester) async {
      final router = await openApp(tester, size: laptop);
      await tapOn(tester, item('Road'));
      tester.view.physicalSize = phone;
      await tester.pumpAndSettle();
      expect(router.location, '/road');
      expect(find.byType(AppTabBar), findsOneWidget);
      expect(find.text('Road to C2'), findsOneWidget);
    });

    testWidgets('a lesson covers the sidebar', (tester) async {
      await openApp(tester, size: laptop);
      await tap(tester, 'Start lesson 1');
      expect(find.byType(AppSideBar), findsNothing);
    });
  });

  group('home', () {
    Rect rect(WidgetTester tester, Type type) =>
        tester.getRect(find.byType(type));

    testWidgets('the cards stand beside the lesson on a desktop', (
      tester,
    ) async {
      await openApp(tester, size: laptop);
      final lesson = rect(tester, ContinueCard);
      final week = rect(tester, WeekCard);
      expect(week.left, greaterThan(lesson.right));
      expect(week.top, lesson.top);
      expect(rect(tester, WordsCard).top, greaterThan(week.bottom));
    });

    testWidgets('next to each other below the plan on a tablet', (
      tester,
    ) async {
      await openApp(tester, size: upright);
      final week = rect(tester, WeekCard);
      expect(week.top, greaterThan(rect(tester, ContinueCard).bottom));
      expect(rect(tester, WordsCard).top, week.top);
      expect(rect(tester, WordsCard).height, week.height);
    });

    testWidgets('one below the other on a phone, using its whole width', (
      tester,
    ) async {
      await openApp(tester, size: phone);
      final week = rect(tester, WeekCard);
      expect(week.width, phone.width - 2 * AppSpace.phoneGutter);
      expect(rect(tester, WordsCard).top, greaterThan(week.bottom));
    });

    testWidgets('content stops growing on a large monitor', (tester) async {
      await openApp(tester, size: monitor);
      final content = rect(
        tester,
        ContinueCard,
      ).expandToInclude(rect(tester, WeekCard));
      expect(
        content.width,
        AppLayout.desktopMaxContent - 2 * ScreenSize.desktop.gutter,
      );
    });

    testWidgets('there is one Pompon at every size', (tester) async {
      for (final size in [phone, upright, laptop]) {
        await openApp(tester, size: size);
        expect(find.byType(Pompon), findsOneWidget, reason: '$size');
      }
    });

    testWidgets('says how many words there are, and wait', (tester) async {
      await openApp(tester, cards: waitingCards(), size: laptop);
      expect(find.text('9 to review'), findsOneWidget);
    });

    testWidgets('says where words come from before there are any', (
      tester,
    ) async {
      await openApp(tester, size: laptop);
      expect(find.text('Your first ones come with lesson 1.'), findsOneWidget);
    });
  });

  group('road', () {
    Offset stop(WidgetTester tester, CefrLevel level) => tester.getCenter(
      find.byWidgetPredicate((w) => w is RoadStop && w.level.code == level),
    );

    testWidgets('runs up a phone and across anything wider', (tester) async {
      await openApp(tester, location: '/road', size: phone);
      expect(
        stop(tester, CefrLevel.c2).dy,
        lessThan(stop(tester, CefrLevel.b1).dy),
      );
      expect(find.byType(HereCard), findsNothing);

      for (final size in [upright, laptop]) {
        await openApp(tester, location: '/road', size: size);
        for (final (i, level) in CefrLevel.values.skip(1).indexed) {
          expect(
            stop(tester, level).dx,
            greaterThan(stop(tester, CefrLevel.values[i]).dx),
          );
        }
      }
    });

    testWidgets('the card leads to the level and the lesson', (tester) async {
      final router = await openApp(tester, location: '/road', size: laptop);
      await tap(tester, 'Look inside A1');
      expect(router.location, '/road/a1');
      router.pop();
      await tester.pumpAndSettle();
      await tap(tester, 'Continue');
      expect(router.location, '/unit/a1-u01/lesson/a1-u01-l1');
    });

    testWidgets('its buttons stand below each other when short of room', (
      tester,
    ) async {
      Future<List<Rect>> buttons(Size size, {double textScale = 1}) async {
        await openApp(
          tester,
          location: '/road',
          size: size,
          textScale: textScale,
        );
        final found = find.descendant(
          of: find.byType(HereCard),
          matching: find.byType(SquishyButton),
        );
        return [tester.getRect(found.first), tester.getRect(found.last)];
      }

      var [look, go] = await buttons(upright);
      expect(go.left, greaterThan(look.right));
      for (final (size, textScale) in [
        (const Size(600, 900), 1.0),
        (upright, 2.0),
      ]) {
        [look, go] = await buttons(size, textScale: textScale);
        expect(go.top, greaterThan(look.bottom));
        expect(go.width, look.width);
      }
    });

    test('names across never touch each other or the edge', () {
      for (final width in [600.0, 672.0, 1240.0]) {
        final road = RoadAcross(width: width, stops: 6, nameHeight: 76);
        final boxes = [for (var i = 0; i < 6; i++) road.nameBox(i, gap: 58)];
        for (var i = 0; i < 6; i++) {
          expect(boxes[i].left, greaterThanOrEqualTo(0));
          expect(boxes[i].right, lessThanOrEqualTo(width));
          expect(boxes[i].width, greaterThan(110));
          if (i > 1) expect(boxes[i].overlaps(boxes[i - 2]), isFalse);
        }
      }
    });
  });

  for (final path in ['/', '/road', '/practice', '/me']) {
    for (final size in [
      const Size(600, 700),
      sideways,
      upright,
      const Size(1100, 700),
      monitor,
    ]) {
      testWidgets('$path fits $size with large text', (tester) async {
        await openApp(
          tester,
          location: path,
          size: size,
          textScale: 2,
          progress: const UserProgress(completedLessonIds: {'a1-u01-l1'}),
          cards: waitingCards(),
        );
        expect(tester.takeException(), isNull);
      });
    }
  }
}
