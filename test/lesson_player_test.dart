import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/services/audio_service.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/feedback_panel.dart';
import 'package:tutee/core/widgets/lesson_progress_bar.dart';
import 'package:tutee/core/widgets/option_tile.dart';
import 'package:tutee/core/widgets/word_pick_tile.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';
import 'package:tutee/features/lesson/drills/match_answers.dart';
import 'package:tutee/features/lesson/drills/odd_one_out_answers.dart';
import 'package:tutee/features/lesson/drills/word_flash.dart';
import 'package:tutee/features/lesson/lesson_screen.dart';

const _lessonId = 'a1-u01-l1';

/// Remembers what was played instead of playing it.
class _FakeAudio extends Fake implements AudioService {
  final played = <(String, {bool slow})>[];

  @override
  Future<void> play({
    required String french,
    String? assetPath,
    bool slow = false,
  }) async =>
      played.add((french, slow: slow));

  @override
  Future<void> stop() async {}

  @override
  Future<void> dispose() async {}
}

void main() {
  final unit = Unit.fromJson(jsonDecode(
          File('assets/content/a1/unit_01.json').readAsStringSync()) as Json);
  final lesson = unit.lessons.firstWhere((l) => l.id == _lessonId);

  late _FakeAudio audio;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    audio = _FakeAudio();
  });

  /// A unit page that opens the lesson. A new scope each time, so only what
  /// was saved on the device carries over, as after a restart.
  Future<void> openLesson(
    WidgetTester tester, {
    String id = _lessonId,
    Size size = const Size(390, 844),
    double textScale = 1,
  }) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view
      ..physicalSize = size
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
      overrides: [
        unitProvider(unit.id).overrideWith((_) async => unit),
        audioServiceProvider.overrideWithValue(audio),
      ],
      child: MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
    ));
    await tester.tap(find.text('Unit page'));
    await tester.pumpAndSettle();
  }

  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String text) =>
      tapOn(tester, find.text(text));

  /// An answer to tap, in any of the drills.
  Finder tile(String text) => find.byWidgetPredicate((w) =>
      (w is OptionTile && w.text == text) ||
      (w is WordPickTile && w.word == text));

  /// Answers [e] right and goes on to the next one.
  Future<void> playRight(WidgetTester tester, Exercise e) async {
    switch (e) {
      case WordCardExercise():
        return tap(tester, 'Got it');
      case ShadowingExercise():
        return tap(tester, 'Next');
      case MultipleChoiceExercise(:final answer) ||
            ListenAndChooseExercise(:final answer) ||
            OddOneOutExercise(:final answer):
        await tapOn(tester, tile(answer));
      case MatchExercise(:final pairs):
        for (final MapEntry(:key, :value) in pairs.entries) {
          await tapOn(tester, tile(key));
          await tapOn(tester, tile(value));
        }
      case SpeedRoundExercise(:final pairs):
        await tap(tester, 'No timer'); // settling would run it out
        await tap(tester, 'Start');
        for (var i = 0; i < pairs.length; i++) {
          final word = pairs.keys.firstWhere(
              (w) => find.text(w.withFrenchSpacing).evaluate().isNotEmpty);
          await tapOn(tester, tile(pairs[word]!));
          await tester.pump(AppMotion.flashRight);
          await tester.pumpAndSettle();
        }
      default:
        await tap(tester, 'I got it');
    }
    expect(find.text('Perfect!'), findsOneWidget, reason: e.id);
    await tap(tester, 'Next');
  }

  double progress(WidgetTester tester) =>
      tester.widget<LessonProgressBar>(find.byType(LessonProgressBar)).value;

  testWidgets('Lesson 1 plays from start to finish, and a miss returns',
      (tester) async {
    await openLesson(tester);

    // The very first exercise is missed.
    final first = lesson.exercises.first as MultipleChoiceExercise;
    await tapOn(
        tester, tile(first.options.firstWhere((o) => o != first.answer)));
    expect(find.text('Almost!'), findsOneWidget);
    expect(progress(tester), 0);
    await tap(tester, 'Next');

    for (final e in lesson.exercises.skip(1)) {
      await playRight(tester, e);
    }

    // Everything else is done, so the missed one is back.
    expect(find.text('Lesson done.'), findsNothing);
    expect(progress(tester), lessThan(1));
    await tapOn(tester, tile(first.answer));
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

  testWidgets('every drill fits a small phone with large text',
      (tester) async {
    await openLesson(tester, size: const Size(320, 568), textScale: 1.6);
    for (final e in lesson.exercises) {
      await playRight(tester, e);
      expect(tester.takeException(), isNull, reason: e.id);
    }
    expect(find.text('Lesson done.'), findsOneWidget);
  });

  testWidgets('new words and listening drills are heard, and can be slower',
      (tester) async {
    await openLesson(tester);
    await playRight(tester, lesson.exercises[0]);
    await playRight(tester, lesson.exercises[1]);

    // The third is a listening drill, the fourth the first new word.
    await tap(tester, 'Play it slower');
    expect(audio.played,
        [('Au revoir', slow: false), ('Au revoir', slow: true)]);
    await playRight(tester, lesson.exercises[2]);
    expect(find.text('New word · 1 of 9'), findsOneWidget);
    await tap(tester, 'Slower');
    expect(audio.played.skip(2),
        [('Bonjour', slow: false), ('Bonjour', slow: true)]);
  });

  group('one drill', () {
    Future<List<AnswerGrade>> show(
      WidgetTester tester,
      Widget Function(ValueChanged<AnswerGrade>) drill,
    ) async {
      final grades = <AnswerGrade>[];
      await tester.pumpWidget(ProviderScope(
        overrides: [audioServiceProvider.overrideWithValue(audio)],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: drill(grades.add)),
        ),
      ));
      return grades;
    }

    OptionTileState stateOf(WidgetTester tester, String text) =>
        tester.widget<OptionTile>(tile(text)).state;

    testWidgets('matching: a wrong pair shows, then lets go', (tester) async {
      final grades = await show(
        tester,
        (onAnswer) => MatchAnswers(
          exercise: const MatchExercise(
            id: 'm',
            prompt: '',
            pairs: {'Merci': 'Thank you', 'Salut': 'Hi'},
          ),
          onAnswer: onAnswer,
        ),
      );
      // The English side can come first.
      await tester.tap(tile('Hi'));
      await tester.pump();
      expect(stateOf(tester, 'Hi'), OptionTileState.selected);
      await tester.tap(tile('Merci'));
      await tester.pump();
      expect(stateOf(tester, 'Hi'), OptionTileState.retry);
      expect(stateOf(tester, 'Merci'), OptionTileState.retry);
      await tester.pump(AppMotion.missedPair);
      expect(stateOf(tester, 'Hi'), OptionTileState.idle);

      for (final word in ['Merci', 'Thank you', 'Salut', 'Hi']) {
        await tester.tap(tile(word));
        await tester.pump();
      }
      expect(stateOf(tester, 'Merci'), OptionTileState.matched);
      expect(grades, [AnswerGrade.mostlyRight]);
      await tester.pumpAndSettle();
    });

    group('word flash', () {
      const pairs = {'Merci': 'Thank you', 'Salut': 'Hi', 'Oui': 'Yes'};
      const flash =
          SpeedRoundExercise(id: 's', pairs: pairs, secondsPerWord: 3);
      const almost = Duration(milliseconds: 2900);
      const rest = Duration(milliseconds: 200);

      Future<List<AnswerGrade>> start(WidgetTester tester) async {
        final grades = await show(
            tester, (onAnswer) => WordFlash(exercise: flash, onAnswer: onAnswer));
        await tester.pump();
        // Nothing runs before Start.
        await tester.pump(const Duration(seconds: 10));
        await tester.tap(find.text('Start'));
        await tester.pump();
        return grades;
      }

      String word(WidgetTester tester) =>
          pairs.keys.firstWhere((w) => find.text(w).evaluate().isNotEmpty);

      bool misses(WidgetTester tester) => tester
          .widgetList<OptionTile>(find.byType(OptionTile))
          .any((t) => t.state != OptionTileState.idle);

      testWidgets('running out of time shows the answer, then moves on',
          (tester) async {
        final grades = await start(tester);
        for (var i = 1; i <= 3; i++) {
          final current = word(tester);
          await tester.pump(almost);
          expect(misses(tester), isFalse);
          await tester.pump(rest);
          await tester.pump();
          expect(stateOf(tester, pairs[current]!), OptionTileState.correct);
          await tester.pump(AppMotion.flashMiss);
          await tester.pump();
        }
        expect(grades, [AnswerGrade.tryAgain]);
        expect(find.text('0 / 3'), findsOneWidget);
        expect(find.text('Merci · Thank you'), findsOneWidget);
        await tester.pumpAndSettle();
      });

      testWidgets('a wrong pick shows both, and the streak starts again',
          (tester) async {
        final grades = await start(tester);
        for (var i = 0; i < 2; i++) {
          await tester.tap(tile(pairs[word(tester)]!));
          await tester.pump();
          await tester.pump(AppMotion.flashRight);
          await tester.pump();
        }
        expect(find.text('2 in a row'), findsOneWidget);
        final right = pairs[word(tester)]!;
        final wrong = pairs.values.firstWhere((v) => v != right);
        await tester.tap(tile(wrong));
        await tester.pump();
        expect(stateOf(tester, wrong), OptionTileState.retry);
        expect(stateOf(tester, right), OptionTileState.correct);
        expect(find.text('2 in a row'), findsNothing);
        await tester.pump(AppMotion.flashMiss);
        await tester.pumpAndSettle();
        expect(grades, [AnswerGrade.mostlyRight]);
      });

      testWidgets('without the timer a word waits, and that is remembered',
          (tester) async {
        await start(tester);
        await tester.tap(find.text('No timer'));
        await tester.pumpAndSettle();
        await tester.pump(const Duration(minutes: 2));
        expect(misses(tester), isFalse);
        expect(find.text('1 of 3'), findsOneWidget);
        final saved = await ProgressRepository().loadProgress();
        expect(saved.untimedWordFlash, isTrue);
      });

      testWidgets('a word waits while something covers the lesson',
          (tester) async {
        await start(tester);
        final context = tester.element(find.byType(WordFlash));
        showDialog<void>(
            context: context, builder: (_) => const Text('Leave?'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 30));
        expect(misses(tester), isFalse);

        Navigator.of(context).pop();
        await tester.pump();
        await tester.pump(almost);
        expect(misses(tester), isFalse, reason: 'full time again');
        await tester.pump(rest);
        await tester.pump();
        expect(misses(tester), isTrue);
        await tester.pump(AppMotion.flashMiss);
      });

      testWidgets('there is no countdown with a screen reader on',
          (tester) async {
        tester.platformDispatcher.accessibilityFeaturesTestValue =
            const FakeAccessibilityFeatures(accessibleNavigation: true);
        addTearDown(
            tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
        await start(tester);
        await tester.pump(const Duration(minutes: 1));
        expect(misses(tester), isFalse);
        expect(find.text('No timer'), findsNothing);
      });
    });

    testWidgets('odd one out: listening to a word does not pick it',
        (tester) async {
      final grades = await show(
        tester,
        (onAnswer) => OddOneOutAnswers(
          exercise: const OddOneOutExercise(
            id: 'o',
            options: ['Bonjour', 'Salut', 'Merci'],
            answer: 'Merci',
          ),
          onAnswer: onAnswer,
        ),
      );
      await tester.tap(find.byTooltip('Hear Salut'));
      await tester.pump();
      expect(audio.played, [('Salut', slow: false)]);
      expect(grades, isEmpty);

      await tester.tap(find.text('Salut'));
      await tester.pump();
      expect(grades, [AnswerGrade.tryAgain]);
      expect(find.bySemanticsLabel('Merci, correct'), findsOneWidget);
      expect(find.bySemanticsLabel('Salut, not this one'), findsOneWidget);
      await tester.pumpAndSettle();
    });
  });

  testWidgets('leaving asks first, and the place is kept', (tester) async {
    await openLesson(tester);
    await playRight(tester, lesson.exercises.first);
    // Answered, but Next not pressed: still counts.
    await tapOn(tester,
        tile((lesson.exercises[1] as MultipleChoiceExercise).answer));
    final before = progress(tester);

    await tester.tap(find.byTooltip('Leave the lesson'));
    await tester.pumpAndSettle();
    await tap(tester, 'Keep going');
    expect(find.byType(LessonProgressBar), findsOneWidget);

    // The phone's back button asks too.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tap(tester, 'Leave for now');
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
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: FeedbackPanel(grade: AnswerGrade.tryAgain, onNext: () {}),
      ),
    ));
    expect(find.text('This one will come back.'), findsOneWidget);
    expect(find.text('The answer is:'), findsNothing);
  });

  testWidgets('the progress bar jumps when motion is reduced', (tester) async {
    Widget bar(double value) => MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Center(child: LessonProgressBar(value: value)),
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
