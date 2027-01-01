import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/course_providers.dart' show unlockAllProvider;
import 'package:tutee/app/providers.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/motion/grow.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/core/widgets/pompon/standing_pompon.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/domain/course/course_map.dart';
import 'package:tutee/features/dev/road_demo.dart';
import 'package:tutee/features/road/road_map.dart';
import 'package:tutee/features/road/road_shape.dart';
import 'package:tutee/features/road/road_stop.dart';
import 'package:tutee/features/road/unit_row.dart';
import 'package:tutee/features/unit/lesson_rows.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';
import 'support/written_units.dart';

/// The course as it will be once every written unit has Pompon's voice.
Future<Syllabus> _allRecorded() async {
  final syllabus = await fileContent().loadSyllabus();
  return syllabus.copyWith(
    levels: [
      for (final level in syllabus.levels)
        level.copyWith(
          units: [
            for (final unit in level.units)
              unit.copyWith(isRecorded: unit.isWritten),
          ],
        ),
    ],
  );
}

/// The course while only A1 has Pompon's voice.
Future<Syllabus> _onlyA1Recorded() async {
  final syllabus = await fileContent().loadSyllabus();
  return syllabus.copyWith(
    levels: [
      for (final level in syllabus.levels)
        level.copyWith(
          units: [
            for (final unit in level.units)
              unit.copyWith(
                isRecorded: unit.isWritten && level.level == CefrLevel.a1,
              ),
          ],
        ),
    ],
  );
}

void main() {
  Finder stop(CefrLevel level) =>
      find.byWidgetPredicate((w) => w is RoadStop && w.level.code == level);

  testWidgets('a locked level says what opens it, and can be looked at', (
    tester,
  ) async {
    final router = await openApp(
      tester,
      location: '/road',
      overrides: [syllabusProvider.overrideWith((_) => _allRecorded())],
    );
    await tapOn(tester, stop(CefrLevel.a2));
    expect(
      find.text('A2 opens after A1. You have 10 units to go.'),
      findsOneWidget,
    );
    await tap(tester, 'Look inside A2');
    expect(router.location, '/road/a2');
    expect(find.text('Coming up'), findsOneWidget);
    expect(find.text('Describe a trip'), findsOneWidget);
  });

  group('a level that is not recorded yet', () {
    // A1 is done, so nothing but the recordings is in the way of A2.
    final afterA1 = UserProgress(
      plan: const LearnerPlan(),
      completedLessonIds: {
        for (final unit in writtenUnits)
          if (unit.level == CefrLevel.a1)
            for (final lesson in unit.lessons) lesson.id,
      },
      lastRoadPlace: 1,
    );

    testWidgets('says Soon on the road, and why', (tester) async {
      final router = await openApp(
        tester,
        location: '/road',
        overrides: [syllabusProvider.overrideWith((_) => _onlyA1Recorded())],
      );
      // Every level after A1, except the one marked as the goal.
      expect(find.text('Soon'), findsNWidgets(4));
      await tapOn(tester, stop(CefrLevel.a2));
      expect(
        find.text('Pompon is still recording A2. You can look inside already.'),
        findsOneWidget,
      );
      await tap(tester, 'Look inside A2');
      expect(router.location, '/road/a2');
      expect(find.text('Coming soon'), findsOneWidget);
      expect(find.text('Locked'), findsNothing);
    });

    testWidgets('stays closed when the learner gets there', (tester) async {
      final router = await openApp(
        tester,
        location: '/road/a2',
        progress: afterA1,
        overrides: [syllabusProvider.overrideWith((_) => _onlyA1Recorded())],
      );
      expect(find.text("You're here"), findsOneWidget);
      expect(
        find.text('Pompon is still recording this level.'),
        findsOneWidget,
      );
      expect(find.text('Continue'), findsNothing);
      await tapOn(tester, find.text('Last weekend').last);
      expect(router.location, '/road/a2');
    });

    for (final path in ['/unit/a2-u01', '/unit/a2-u01/lesson/a2-u01-l1']) {
      testWidgets('$path does not play either', (tester) async {
        await openApp(
          tester,
          location: path,
          progress: afterA1,
          overrides: [syllabusProvider.overrideWith((_) => _onlyA1Recorded())],
        );
        expect(find.textContaining('Bientôt'), findsOneWidget);
      });
    }
  });

  testWidgets('a test build opens every recorded unit and lesson', (
    tester,
  ) async {
    final router = await openApp(
      tester,
      location: '/road',
      progress: const UserProgress(completedLessonIds: {'a1-u01-l1'}),
      overrides: [
        syllabusProvider.overrideWith((_) => _allRecorded()),
        unlockAllProvider.overrideWithValue(true),
      ],
    );
    router.go('/road/a2');
    await tester.pumpAndSettle();
    expect(find.text('Locked'), findsNothing);
    await tapOn(tester, find.byType(UnitRow).first);
    expect(router.location, '/unit/a2-u01');
    await tester.tap(find.byType(OpenLessonRow).at(0));
    await tester.pumpAndSettle();
    expect(router.location, startsWith('/unit/a2-u01/lesson/a2-u01-'));
  });

  testWidgets('the current level leads to its lesson and unit', (tester) async {
    final router = await openApp(tester, location: '/road');
    await tapOn(tester, stop(CefrLevel.a1));
    expect(router.location, '/road/a1');
    await tapOn(tester, find.text('Bonjour !').last);
    expect(router.location, '/unit/a1-u01');
  });

  testWidgets('only a level grows out of the road', (tester) async {
    for (final (path, grows) in [
      ('/road/a1', true),
      ('/unit/a1-u01', false),
      ('/unit/a1-u01/lesson/a1-u01-l1', false),
      ('/practice/verbs', false),
      ('/review', false),
    ]) {
      final router = await openApp(tester, location: '/road');
      unawaited(router.push(path));
      await tester.pumpAndSettle();
      expect(router.location, path);
      expect(
        find.byType(Grow),
        grows ? findsOneWidget : findsNothing,
        reason: path,
      );
    }
  });

  testWidgets('an unknown level goes back to the road', (tester) async {
    final router = await openApp(tester, location: '/road/z9');
    expect(router.location, '/road');
  });

  testWidgets('the first visit is remembered, without a celebration', (
    tester,
  ) async {
    await openApp(tester, location: '/road');
    expect(
      tester.widget<Pompon>(find.byType(Pompon)).reaction,
      PomponReaction.none,
    );
    final saved = await ProgressRepository().loadProgress();
    expect(saved.lastRoadPlace, 0);
  });

  testWidgets('he takes a step for a lesson done since the last visit', (
    tester,
  ) async {
    await openApp(
      tester,
      location: '/road',
      progress: const UserProgress(
        completedLessonIds: {'a1-u01-l1'},
        lastRoadPlace: 0,
      ),
    );
    await tester.pumpAndSettle();
    final saved = await ProgressRepository().loadProgress();
    expect(saved.lastRoadPlace, inExclusiveRange(0, 0.1));
  });

  test('a level saved by an older version is still known', () {
    final old = UserProgress.fromJson({'lastSeenLevel': 'b1'});
    expect(old.lastRoadPlace, 2);
    expect(UserProgress.fromJson(old.toJson()), old);
  });

  test('on a phone he never covers the names', () {
    const size = 74.0;
    const shape = RoadUp(width: 390, stops: 6, step: 100, gutter: 20, here: 1);
    for (var done = 0.0; done <= 1; done += 0.05) {
      final him = Rect.fromCircle(
        center: shape.walker(1 + done, reach: 71, size: size),
        radius: size / 2,
      ).deflate(8); // he is round
      for (final stop in [1, 2]) {
        // Two lines of text in the middle of their box.
        final name = shape.nameBox(stop, gap: 58);
        final words = Rect.fromCenter(
          center: name.center,
          width: name.width,
          height: 44,
        );
        expect(him.overlaps(words), isFalse, reason: '$done, stop $stop');
      }
    }
  });

  group('moving up', () {
    Future<void> show(
      WidgetTester tester, {
      required VoidCallback onArrived,
      int lessons = 8,
      double from = 1,
      bool still = false,
    }) => tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still),
          child: child!,
        ),
        home: Scaffold(
          body: SingleChildScrollView(
            child: RoadMap(
              course: roadAfter(lessons),
              from: from,
              onLevel: (_) {},
              onArrived: onArrived,
            ),
          ),
        ),
      ),
    );
    CourseState b1(WidgetTester tester) =>
        tester.widget<RoadStop>(stop(CefrLevel.b1)).state;

    testWidgets('the new level lights up when Pompon gets there', (
      tester,
    ) async {
      var arrived = 0;
      await show(tester, onArrived: () => arrived++);
      await tester.pump(AppMotion.levelUp ~/ 2);
      expect(b1(tester), CourseState.later);
      await tester.pumpAndSettle();
      expect(b1(tester), CourseState.now);
      expect(arrived, 1);
      expect(
        tester.widget<Pompon>(find.byType(Pompon)).reaction,
        PomponReaction.happy,
      );
    });

    testWidgets('after a lesson he takes a step, without a celebration', (
      tester,
    ) async {
      var arrived = 0;
      double along() => tester.getCenter(find.byType(StandingPompon)).dx;

      await show(tester, onArrived: () => arrived++, lessons: 6, from: 1.25);
      expect(
        tester.widget<RoadStop>(stop(CefrLevel.a2)).state,
        CourseState.now,
      );
      final before = along();
      await tester.pumpAndSettle();
      expect(along(), greaterThan(before));
      expect(arrived, 1);
      expect(
        tester.widget<Pompon>(find.byType(Pompon)).reaction,
        PomponReaction.none,
      );
    });

    testWidgets('with reduced motion he is there at once', (tester) async {
      var arrived = 0;
      await show(tester, onArrived: () => arrived++, still: true);
      await tester.pump();
      expect(b1(tester), CourseState.now);
      expect(arrived, 1);
    });
  });

  for (final path in ['/road', '/road/a1', '/road/b1', '/unit/a1-u01']) {
    testWidgets('$path fits a small phone with large text', (tester) async {
      await openApp(
        tester,
        location: path,
        size: const Size(320, 568),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
