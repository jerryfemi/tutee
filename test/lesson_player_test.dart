import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/feedback_panel.dart';
import 'package:tutee/core/widgets/lesson_progress_bar.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/features/lesson/lesson_screen.dart';

const _lessonId = 'a1-u01-l1';

void main() {
  final unit = Unit.fromJson(jsonDecode(
          File('assets/content/a1/unit_01.json').readAsStringSync()) as Json);
  final lesson = unit.lessons.firstWhere((l) => l.id == _lessonId);

  setUp(() => SharedPreferences.setMockInitialValues({}));

  /// A unit page that opens the lesson. A new scope each time, so only what
  /// was saved on the device carries over, as after a restart.
  Future<void> openLesson(WidgetTester tester, {String id = _lessonId}) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => TextButton(
          onPressed: () => context.push('/lesson'),
          child: const Text('Unit page'),
        ),
      ),
      GoRoute(
        path: '/lesson',
        builder: (_, _) => LessonScreen(unitId: unit.id, lessonId: id),
      ),
    ]);
    await tester.pumpWidget(ProviderScope(
      key: UniqueKey(),
      overrides: [unitProvider(unit.id).overrideWith((_) async => unit)],
      child: MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
    ));
    await tester.tap(find.text('Unit page'));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  double progress(WidgetTester tester) =>
      tester.widget<LessonProgressBar>(find.byType(LessonProgressBar)).value;

  bool isCard(Exercise e) => e is WordCardExercise || e is ShadowingExercise;

  testWidgets('Lesson 1 plays from start to finish, and a miss returns',
      (tester) async {
    await openLesson(tester);

    // The very first exercise is missed.
    await tap(tester, 'I missed it');
    expect(find.text('Almost!'), findsOneWidget);
    expect(progress(tester), 0);
    await tap(tester, 'Next');

    for (final e in lesson.exercises.skip(1)) {
      if (!isCard(e)) await tap(tester, 'I got it');
      await tap(tester, 'Next');
    }

    // Everything else is done, so the missed one is back.
    expect(find.text('Lesson done.'), findsNothing);
    expect(progress(tester), lessThan(1));
    await tap(tester, 'I got it');
    expect(progress(tester), 1);
    await tap(tester, 'Next');

    expect(find.text('Lesson done.'), findsOneWidget);
    final saved = await ProgressRepository().loadProgress();
    expect(saved.completedLessonIds, {_lessonId});
    expect(saved.lessonRuns, isEmpty);
    expect(saved.streakDays, 1);
    final cards = await ProgressRepository().loadCards();
    expect(cards.map((c) => c.id), lesson.items.map((i) => i.id));

    await tap(tester, 'Back to the unit');
    expect(find.text('Unit page'), findsOneWidget);
  });

  testWidgets('leaving asks first, and the place is kept', (tester) async {
    await openLesson(tester);
    await tap(tester, 'I got it');
    await tap(tester, 'Next');
    // Answered, but Next not pressed: still counts.
    await tap(tester, 'I got it');
    final before = progress(tester);

    await tester.tap(find.byTooltip('Leave the lesson'));
    await tester.pumpAndSettle();
    await tap(tester, 'Keep going');
    expect(find.byType(LessonProgressBar), findsOneWidget);

    // The phone's back button asks too.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tap(tester, 'Leave');
    expect(find.text('Unit page'), findsOneWidget);

    await openLesson(tester);
    expect(progress(tester), before);
    expect(before, closeTo(2 / lesson.exercises.length, 0.001));
  });

  testWidgets('a lesson that does not exist offers the way back',
      (tester) async {
    await openLesson(tester, id: 'nope');
    await tap(tester, 'Back to the unit');
    expect(find.text('Unit page'), findsOneWidget);
  });

  testWidgets('a miss with no single answer says it will come back',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: FeedbackPanel(grade: AnswerGrade.tryAgain)),
    ));
    expect(find.text('This one will come back.'), findsOneWidget);
    expect(find.text('The answer is:'), findsNothing);
  });

  testWidgets('the progress bar jumps when motion is reduced', (tester) async {
    Widget bar(double value) => MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Center(child: LessonProgressBar(value)),
          ),
        );
    await tester.pumpWidget(bar(0));
    await tester.pumpWidget(bar(1));
    await tester.pump();
    final fill = find.descendant(
      of: find.byType(AnimatedFractionallySizedBox),
      matching: find.byType(DecoratedBox),
    );
    expect(tester.getSize(fill).width,
        tester.getSize(find.byType(LessonProgressBar)).width);
  });
}
