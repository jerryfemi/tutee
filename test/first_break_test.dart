import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/widgets/app_tab.dart';
import 'package:tutee/core/widgets/lesson_progress_bar.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/lesson/pause/first_break.dart';
import 'package:tutee/features/tour/tour.dart';
import 'package:tutee/features/tour/tour_arrow.dart';
import 'package:tutee/features/tour/tour_bubble.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

const _path = '/unit/a1-u01/lesson/a1-u01-l1';
const phone = Size(390, 844);
const sideways = Size(844, 390);
const upright = Size(820, 1180);
const laptop = Size(1440, 900);

void main() {
  final lesson = writtenUnit(1).lessons.first;
  final ids = [for (final e in lesson.exercises) e.id];
  // Bars 1 and 2.
  final beforeBreak = lesson.phaseSizes[0] + lesson.phaseSizes[1];

  /// Lesson 1 on the last new word, with one tap left before the break.
  UserProgress almostThere({
    Set<String> finished = const {},
    List<String> missed = const [],
  }) => UserProgress(
    plan: const LearnerPlan(),
    completedLessonIds: finished,
    lessonRuns: {
      lesson.id: LessonRun(
        doneIds: {...ids.take(beforeBreak - 1)}..removeAll(missed),
        missedIds: missed,
      ),
    },
  );

  group('a run is at the break', () {
    bool at(LessonRun run) => run.isBreakAfter(lesson, phases: 2);

    test('only between the second bar and the third', () {
      for (var done = 0; done <= ids.length; done++) {
        expect(
          at(LessonRun(doneIds: {...ids.take(done)})),
          done == beforeBreak,
          reason: '$done done',
        );
      }
    });

    test('also when something was missed on the way', () {
      expect(
        at(
          LessonRun(
            doneIds: {...ids.take(beforeBreak).skip(1)},
            missedIds: [ids.first],
          ),
        ),
        isTrue,
      );
    });

    test('not again after a miss in the third bar', () {
      expect(
        at(
          LessonRun(
            doneIds: {...ids.take(beforeBreak)},
            missedIds: [ids[beforeBreak]],
          ),
        ),
        isFalse,
      );
    });

    test('never in a lesson without bars', () {
      expect(at(const LessonRun()), isFalse);
      expect(
        const LessonRun().isBreakAfter(
          lesson.copyWith(phaseSizes: []),
          phases: 2,
        ),
        isFalse,
      );
    });
  });

  testWidgets('the first lesson stops after bar 2, then goes on', (
    tester,
  ) async {
    final audio = FakeAudio();
    await openApp(
      tester,
      location: _path,
      progress: almostThere(),
      audio: audio,
    );
    await tap(tester, 'Got it');

    expect(find.byType(FirstBreak), findsOneWidget);
    for (final item in lesson.items) {
      expect(find.text(item.french), findsOneWidget);
    }
    expect(
      find.text('About 10 minutes left. Your place is saved.'),
      findsOneWidget,
    );
    final bar = tester.widget<LessonProgressBar>(
      find.byType(LessonProgressBar),
    );
    expect(bar.parts, [1, 1, 0, 0, 0, 0]);
    // The next question waits before it is heard.
    final heard = audio.played.length;

    await tap(tester, 'Keep going');
    expect(find.byType(FirstBreak), findsNothing);
    expect(find.text('Which one did you hear?'), findsOneWidget);
    expect(audio.played.length, heard + 1);

    await tapOn(tester, tile('Bonsoir'));
    await tap(tester, 'Next');
    expect(find.byType(FirstBreak), findsNothing);
  });

  testWidgets('coming back later goes straight on', (tester) async {
    await openApp(
      tester,
      location: _path,
      progress: UserProgress(
        plan: const LearnerPlan(),
        lessonRuns: {
          lesson.id: LessonRun(doneIds: {...ids.take(beforeBreak)}),
        },
      ),
    );
    expect(find.byType(FirstBreak), findsNothing);
    expect(find.text('Which one did you hear?'), findsOneWidget);
  });

  testWidgets('no break once a lesson was finished', (tester) async {
    await openApp(
      tester,
      location: _path,
      progress: almostThere(finished: {lesson.id}),
    );
    await tap(tester, 'Got it');
    expect(find.byType(FirstBreak), findsNothing);
    expect(find.text('Which one did you hear?'), findsOneWidget);
  });

  /// The tab that [step] talks about.
  Finder tabOf(TourStep step) => find.byWidgetPredicate(
    (w) => w is TabIcon && w.on && w.tab.label.toLowerCase() == step.name,
  );

  for (final size in [phone, sideways, upright, laptop]) {
    testWidgets('the tour points at every tab and ends in the lesson, at '
        '$size', (tester) async {
      final router = await openApp(
        tester,
        location: _path,
        progress: almostThere(),
        size: size,
      );
      await tap(tester, 'Got it');
      await tap(tester, 'Take a tour of the app');
      expect(router.location, '/');

      for (final step in TourStep.values) {
        expect(find.text(step.title), findsOneWidget);
        final tab = tester.getRect(tabOf(step));
        final arrow = tester.getRect(find.byType(TourArrow));
        final bubble = tester.getRect(find.byType(TourBubble));
        final window = Offset.zero & size;
        expect(window.contains(bubble.topLeft), isTrue, reason: '$bubble');
        expect(window.contains(bubble.bottomRight), isTrue, reason: '$bubble');
        if (size == phone) {
          expect(arrow.center.dx, moreOrLessEquals(tab.center.dx, epsilon: 1));
          expect(arrow.top, bubble.bottom);
          expect(arrow.bottom, lessThan(tab.top));
        } else {
          expect(arrow.left, greaterThan(tab.right));
          expect(arrow.right, bubble.left);
          expect(arrow.top, greaterThan(bubble.top));
          expect(arrow.bottom, lessThan(bubble.bottom));
        }
        if (!step.isLast) await tap(tester, 'Next');
      }
      expect(router.location, '/');

      await tap(tester, 'Back to my lesson');
      expect(router.location, _path);
      expect(find.text('Which one did you hear?'), findsOneWidget);
      expect(find.byType(TourBubble), findsNothing);
    });
  }

  Future<void> startTour(
    WidgetTester tester, {
    Size size = phone,
    double textScale = 1,
  }) async {
    await openApp(
      tester,
      location: _path,
      progress: almostThere(),
      size: size,
      textScale: textScale,
    );
    await tap(tester, 'Got it');
    await tap(tester, 'Take a tour of the app');
  }

  testWidgets('during the tour the page and the tabs are out of reach', (
    tester,
  ) async {
    await startTour(tester);
    await tester.tap(find.text('Road'), warnIfMissed: false);
    await tester.tap(find.text('Continue'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.text('This is Home'), findsOneWidget);
  });

  testWidgets('skipping leaves them on Home, with their place kept', (
    tester,
  ) async {
    await startTour(tester);
    await tap(tester, 'Skip');
    expect(find.byType(TourBubble), findsNothing);
    expect(find.text('10 min left'), findsOneWidget);
    // Not the greeting of someone who hasn't started.
    expect(find.textContaining('Salut'), findsOneWidget);
    await tap(tester, 'Continue');
    expect(find.text('Which one did you hear?'), findsOneWidget);
  });

  testWidgets('the back button ends the tour', (tester) async {
    await startTour(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(TourBubble), findsNothing);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('the tour follows the tabs when the window changes', (
    tester,
  ) async {
    await startTour(tester);
    tester.view.physicalSize = laptop;
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.byType(TourArrow)).left,
      greaterThan(tester.getRect(tabOf(TourStep.home)).right),
    );
  });

  for (final size in [const Size(320, 568), sideways, upright, laptop]) {
    testWidgets('fits $size with large text', (tester) async {
      await startTour(tester, size: size, textScale: 2);
      for (final step in TourStep.values) {
        expect(tester.takeException(), isNull, reason: step.name);
        if (!step.isLast) await tap(tester, 'Next');
      }
    });
  }

  test('there is a step for every tab', () {
    expect(TourStep.values.map((s) => s.name), [
      'home',
      'road',
      'practice',
      'me',
    ]);
  });
}
