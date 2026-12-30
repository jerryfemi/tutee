import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/bottom_panel.dart';
import 'package:tutee/core/widgets/feedback_panel.dart';
import 'package:tutee/core/widgets/pompon/standing_pompon.dart';
import 'package:tutee/core/widgets/speech_bubble.dart';
import 'package:tutee/core/widgets/squishy_button.dart';
import 'package:tutee/core/widgets/stage_and_panel.dart';
import 'package:tutee/core/widgets/stat_tile.dart';
import 'package:tutee/core/widgets/word_chip.dart';
import 'package:tutee/data/models/models.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

const phone = Size(440, 956);
const sideways = Size(844, 390);
const upright = Size(820, 1180);
const laptop = Size(1440, 900);

const _lesson = '/unit/a1-u01/lesson/a1-u01-l1';

void main() {
  final exercises = writtenUnit(1).lessons.first.exercises;

  /// Lesson 1 with only the exercises that pass [left] still to do.
  Future<void> openLesson(
    WidgetTester tester,
    Size size,
    bool Function(Exercise) left, {
    double textScale = 1,
  }) async {
    await openApp(
      tester,
      location: _lesson,
      size: size,
      textScale: textScale,
      progress: UserProgress(
        plan: const LearnerPlan(),
        lessonRuns: {
          'a1-u01-l1': LessonRun(
            doneIds: {
              'started',
              for (final e in exercises)
                if (!left(e)) e.id,
            },
          ),
        },
      ),
    );
  }

  Rect rect(WidgetTester tester, Finder finder) => tester.getRect(finder);
  final bubble = find.byType(SpeechBubble);
  final button = find.byType(SquishyButton);

  group('a question', () {
    testWidgets('has its answers beside Pompon on a wide screen', (
      tester,
    ) async {
      for (final size in [laptop, sideways]) {
        await openLesson(tester, size, (_) => true);
        final answer = rect(tester, tile('Please'));
        expect(answer.left, greaterThan(rect(tester, bubble).right));
        expect(find.byType(BottomPanel), findsNothing);
      }
    });

    testWidgets('has them along the bottom of an upright tablet, not '
        'stretched', (tester) async {
      await openLesson(tester, upright, (_) => true);
      expect(rect(tester, find.byType(BottomPanel)).width, upright.width);
      expect(rect(tester, tile('Please')).width, AppLayout.lesson);
      expect(rect(tester, bubble).width, AppLayout.lesson);
      expect(
        rect(tester, tile('Please')).top,
        greaterThan(rect(tester, bubble).bottom),
      );
    });

    testWidgets('uses the whole width of a large phone', (tester) async {
      await openLesson(tester, phone, (_) => true);
      expect(rect(tester, find.byType(BottomPanel)).width, phone.width);
      expect(
        rect(tester, tile('Please')).width,
        phone.width - 2 * AppSpace.phoneGutter,
      );
    });

    for (final size in [laptop, sideways]) {
      testWidgets('opens its feedback under the answers, in sight, at $size', (
        tester,
      ) async {
        await openLesson(tester, size, (_) => true);
        final pompon = rect(tester, find.byType(StandingPompon));
        await tapOn(tester, tile('Please'));
        final feedback = rect(tester, find.byType(FeedbackPanel));
        expect(feedback.left, greaterThan(rect(tester, bubble).right));
        final next = rect(tester, button);
        expect(next.bottom, lessThan(size.height));
        // He has no reason to step aside.
        expect(rect(tester, find.byType(StandingPompon)), pompon);
      });
    }
  });

  testWidgets('turning a tablet keeps a half-typed answer', (tester) async {
    await openLesson(tester, upright, (e) => e is TranslateExercise);
    await tester.enterText(find.byType(TextField), 'Merci, au');
    tester.view.physicalSize = upright.flipped;
    await tester.pumpAndSettle();
    expect(find.byType(BottomPanel), findsNothing);
    expect(find.text('Merci, au'), findsOneWidget);
  });

  testWidgets('a new word stands beside its meaning', (tester) async {
    await openLesson(tester, laptop, (e) => e is WordCardExercise);
    expect(
      rect(tester, find.text('Got it')).left,
      greaterThan(rect(tester, find.text('Bonjour')).right),
    );
  });

  testWidgets('lesson complete has the results beside Pompon', (tester) async {
    final last = exercises.whereType<WordCardExercise>().first;
    await openLesson(tester, laptop, (e) => e == last);
    await tap(tester, 'Got it');
    expect(
      rect(tester, find.byType(StatRow)).left,
      greaterThan(rect(tester, find.byType(StandingPompon)).right),
    );
    // The words of the lesson stand on both sides of him.
    final him = rect(tester, find.byType(StandingPompon));
    final words = [
      for (var i = 0; i < 6; i++) rect(tester, find.byType(WordChip).at(i)),
    ];
    expect(words.where((word) => word.right <= him.left), hasLength(3));
    expect(words.where((word) => word.left >= him.right), hasLength(3));
  });

  testWidgets('the welcome has its buttons beside Pompon', (tester) async {
    await openApp(
      tester,
      location: '/welcome',
      size: laptop,
      progress: const UserProgress(),
    );
    expect(rect(tester, button).left, greaterThan(rect(tester, bubble).right));
    // The first question has no Pompon, so it stays in one column.
    await tap(tester, 'Not now');
    expect(rect(tester, button).width, lessThanOrEqualTo(AppLayout.lesson));
    expect(rect(tester, button).center.dx, laptop.width / 2);
  });

  testWidgets('very large text keeps the panel at the bottom', (tester) async {
    await openLesson(tester, sideways, (_) => true, textScale: 2);
    expect(find.byType(BottomPanel), findsOneWidget);
  });

  // One of each kind of drill.
  final kinds = {for (final e in exercises) e.runtimeType: e};
  for (final size in [sideways, upright, const Size(1100, 640), laptop]) {
    testWidgets('every drill fits $size with large text', (tester) async {
      for (final e in kinds.values) {
        await openLesson(tester, size, (other) => other == e, textScale: 1.5);
        expect(tester.takeException(), isNull, reason: '$size ${e.id}');
        expect(find.byType(StageAndPanel), findsOneWidget);
      }
    });
  }

  for (final path in [_lesson, '/welcome']) {
    for (final size in [sideways, upright, const Size(1100, 640)]) {
      testWidgets('$path fits $size with large text', (tester) async {
        await openApp(
          tester,
          location: path,
          size: size,
          textScale: 2,
          progress: const UserProgress(),
        );
        expect(tester.takeException(), isNull);
      });
    }
  }
}
