import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/domain/course/course_map.dart';
import 'package:tutee/features/dev/road_demo.dart';
import 'package:tutee/features/road/road_map.dart';
import 'package:tutee/features/road/road_stop.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  Finder stop(CefrLevel level) => find.byWidgetPredicate(
    (w) => w is RoadStop && w.level.code == level,
  );

  testWidgets('a locked level says what opens it, and can be looked at', (
    tester,
  ) async {
    final router = await openApp(tester, location: '/road');
    await tapOn(tester, stop(CefrLevel.a2));
    expect(
      find.text('A2 opens after A1. You have 11 units to go.'),
      findsOneWidget,
    );
    await tap(tester, 'Look inside A2');
    expect(router.location, '/road/a2');
    expect(find.text('Coming up'), findsOneWidget);
    expect(find.text('Describe a trip'), findsOneWidget);
  });

  testWidgets('the current level leads to its lesson and unit', (tester) async {
    final router = await openApp(tester, location: '/road');
    await tapOn(tester, stop(CefrLevel.a1));
    expect(router.location, '/road/a1');
    await tapOn(tester, find.text('Bonjour !').last);
    expect(router.location, '/unit/a1-u01');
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
    expect(saved.lastSeenLevel, CefrLevel.a1);
  });

  group('moving up', () {
    Future<void> show(
      WidgetTester tester, {
      required VoidCallback onArrived,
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
              course: roadAt(2),
              from: 1,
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
