import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/now_provider.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/features/lesson/drill_player.dart';
import 'package:tutee/features/practice/day_row.dart';
import 'package:tutee/features/practice/practice_tile.dart';
import 'package:tutee/features/practice/practice_words.dart';
import 'package:tutee/features/practice/week_panel.dart';
import 'package:tutee/features/streak/streak_screen.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  final monday = DateTime(2026, 3, 9, 9);
  final lessons = writtenUnit(1).lessons;
  final byId = {
    for (final lesson in lessons)
      for (final e in lesson.exercises) e.id: e,
  };

  UserProgress after(int finished) => UserProgress(
    completedLessonIds: {for (final l in lessons.take(finished)) l.id},
    streakDays: 1,
    lastStudyDate: DateTime.now().subtract(const Duration(days: 1)),
  );

  Finder choice(String title) =>
      find.byWidgetPredicate((w) => w is PracticeTile && w.title == title);

  final week = find.byTooltip("Pompon's week");
  Finder inWeek(String text) =>
      find.descendant(of: find.byType(WeekPanel), matching: find.text(text));

  /// The one day that shows its plan.
  String opened(WidgetTester tester) => tester
      .widgetList<DayRow>(find.byType(DayRow))
      .singleWhere((row) => row.isOpen)
      .day
      .name;

  Exercise onScreen(WidgetTester tester, Set<String> done) {
    final player = tester.widget<DrillPlayer>(find.byType(DrillPlayer));
    return player.lesson.exercises.firstWhere((e) => !done.contains(e.id));
  }

  /// Answers everything that isn't in [done] yet.
  Future<Set<String>> playAll(WidgetTester tester, Set<String> done) async {
    final all = tester
        .widget<DrillPlayer>(find.byType(DrillPlayer))
        .lesson
        .exercises;
    while (done.length < all.length) {
      final e = onScreen(tester, done);
      await playRight(tester, e);
      done.add(e.id);
    }
    return done;
  }

  testWidgets("practise Pompon's pick, then the streak, then it is done", (
    tester,
  ) async {
    final router = await openApp(
      tester,
      location: '/practice',
      progress: after(5),
      overrides: [nowProvider.overrideWithValue(monday)],
    );
    expect(find.text("Monday, Pompon's pick"), findsOneWidget);
    expect(find.text('Les verbes !'.withFrenchSpacing), findsOneWidget);
    expect(find.text('Verbs · about 5 minutes'), findsOneWidget);
    await tap(tester, 'Start');
    expect(router.location, '/practice/verbs');

    await playAll(tester, {});
    expect(find.text('Bien joué !'.withFrenchSpacing), findsOneWidget);
    expect(find.text('Your verbs are getting stronger.'), findsOneWidget);
    expect(find.text('15'), findsOneWidget);
    expect(find.text('Saved in My mistakes'), findsNothing);
    await tap(tester, 'Back to practice');
    expect(find.byType(StreakScreen), findsOneWidget);
    await tester.pump(AppMotion.streakTick);
    await tap(tester, 'Keep going');

    expect(router.location, '/practice');
    final saved = await ProgressRepository().loadProgress();
    expect(saved.streakDays, 2);
    expect(saved.practisedIds, hasLength(15));
    expect(saved.finishedPickOn(DateTime.now()), isTrue);
  });

  testWidgets('fixing the last mistake leaves nothing to fix', (tester) async {
    const missed = 'a1-u01-l1-e1';
    await openApp(
      tester,
      location: '/practice',
      progress: after(1).copyWith(mistakeIds: {missed}),
    );
    expect(find.text('1 to fix'), findsOneWidget);
    await tapOn(tester, choice('My mistakes'));
    await playRight(tester, byId[missed]!);
    expect(find.text('Practise my mistakes again'), findsNothing);
    await tap(tester, 'Back to practice');
    await tester.pump(AppMotion.streakTick);
    await tap(tester, 'Keep going');
    expect(find.text('Nothing to fix'), findsOneWidget);
  });

  testWidgets('a miss goes to My mistakes, even when leaving halfway', (
    tester,
  ) async {
    const missed = 'a1-u01-l1-e1';
    await openApp(
      tester,
      location: '/practice',
      progress: after(1).copyWith(mistakeIds: {missed}),
    );
    await tapOn(tester, choice('My mistakes'));
    final e = byId[missed]! as MultipleChoiceExercise;
    await tapOn(tester, tile(e.options.firstWhere((o) => o != e.answer)));
    await tap(tester, 'Next');
    await tapOn(tester, tile(e.answer));
    await tap(tester, 'Next');
    // Right the second time only, so it stays.
    expect(find.text('Saved in My mistakes'), findsOneWidget);
    await tap(tester, 'Practise my mistakes again');
    await tester.pump(AppMotion.streakTick);
    await tap(tester, 'Keep going');

    // A new round, and leaving it.
    expect(tile(e.answer), findsOneWidget);
    await tapOn(tester, find.byTooltip('Leave the lesson'));
    expect(find.text('Stop practising?'), findsOneWidget);
    await tap(tester, 'Leave for now');
    expect(find.text('1 to fix'), findsOneWidget);
  });

  testWidgets('a locked choice says what opens it', (tester) async {
    final router = await openApp(
      tester,
      location: '/practice',
      progress: after(1),
    );
    expect(find.text('Opens in lesson 2'), findsOneWidget);
    await tapOn(tester, choice('Verbs'));
    expect(find.text('Verbs open very soon'), findsOneWidget);
    await tap(tester, 'Go to lesson 2');
    expect(router.location, '/unit/a1-u01/lesson/a1-u01-l2');
  });

  testWidgets('a topic is chosen from a sheet', (tester) async {
    final router = await openApp(
      tester,
      location: '/practice',
      progress: after(4),
    );
    expect(find.text('4 topics'), findsOneWidget);
    await tapOn(tester, choice('By topic'));
    await tapOn(tester, choice('Names'));
    expect(router.state.uri.toString(), '/practice/topic?name=Names');
    final player = tester.widget<DrillPlayer>(find.byType(DrillPlayer));
    expect(player.lesson.title, 'Names');
  });

  testWidgets("Pompon's week opens on today, which starts", (tester) async {
    final router = await openApp(
      tester,
      location: '/practice',
      progress: after(5),
      overrides: [nowProvider.overrideWithValue(monday)],
    );
    await tapOn(tester, week);
    expect(opened(tester), 'Monday');
    expect(find.text('Verbs · 5 min'), findsOneWidget);
    await tapOn(tester, inWeek('Start'));
    expect(find.byType(WeekPanel), findsNothing);
    expect(router.location, '/practice/verbs');
  });

  testWidgets("another day's theme starts today", (tester) async {
    final router = await openApp(
      tester,
      location: '/practice',
      progress: after(5),
      overrides: [nowProvider.overrideWithValue(monday)],
    );
    await tapOn(tester, week);
    await tapOn(tester, inWeek('Tuesday'));
    expect(opened(tester), 'Tuesday');
    // One day at a time.
    expect(inWeek('Start'), findsOneWidget);
    await tapOn(tester, inWeek('Start'));
    expect(router.location, '/practice/listening');
  });

  testWidgets('a day that is not open yet says why', (tester) async {
    await openApp(
      tester,
      location: '/practice',
      progress: after(1),
      overrides: [nowProvider.overrideWithValue(monday)],
    );
    await tapOn(tester, week);
    await tapOn(tester, inWeek('Saturday'));
    expect(find.text('Verbs · Opens in lesson 2'), findsOneWidget);
    expect(inWeek('Start'), findsNothing);
    await tapOn(tester, inWeek('Friday'));
    expect(find.text('My mistakes · Nothing to fix'), findsOneWidget);
    expect(inWeek('Start'), findsNothing);
  });

  testWidgets("today's theme can be done again", (tester) async {
    await openApp(
      tester,
      location: '/practice',
      progress: after(5).copyWith(lastPickDate: monday),
      overrides: [nowProvider.overrideWithValue(monday)],
    );
    await tapOn(tester, week);
    expect(find.text('Verbs · Done for today'), findsOneWidget);
    expect(inWeek('Again'), findsOneWidget);
  });

  testWidgets('Home has the pick, and it opens', (tester) async {
    final router = await openApp(
      tester,
      progress: after(5),
      overrides: [nowProvider.overrideWithValue(monday)],
    );
    expect(find.text("Pompon's pick for Monday"), findsOneWidget);
    await tap(tester, 'Practise verbs');
    expect(router.location, '/practice/verbs');
  });

  testWidgets('addresses that lead nowhere are harmless', (tester) async {
    for (final path in ['/practice/nonsense', '/practice/topic']) {
      final router = await openApp(tester, location: path, progress: after(1));
      expect(router.location, '/practice', reason: path);
    }
    await openApp(tester, location: '/practice/verbs', progress: after(1));
    await tap(tester, 'Back to practice');
    expect(find.text('Practice'), findsWidgets);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await openApp(
      tester,
      location: '/practice',
      progress: after(4),
      size: const Size(320, 568),
      textScale: 2,
      overrides: [nowProvider.overrideWithValue(monday)],
    );
    expect(tester.takeException(), isNull);
    await tapOn(tester, week);
    for (final day in weekdays.reversed) {
      await tapOn(tester, inWeek(day));
      expect(opened(tester), day);
    }
    expect(tester.takeException(), isNull);
    await tapOn(tester, inWeek('Start'));
    expect(tester.takeException(), isNull);
  });
}
