import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/services/sound.dart';
import 'package:tutee/core/widgets/speaker_button.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/course_map.dart';
import 'package:tutee/domain/course/lesson_name.dart';
import 'package:tutee/domain/course/next_lesson.dart';
import 'package:tutee/features/lesson/drill_answers.dart';
import 'package:tutee/features/lesson/drill_player.dart';
import 'package:tutee/features/lesson/drills/sound_card.dart';
import 'package:tutee/features/lesson/drills/speaking/speaking_drill.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

UserProgress _done(Iterable<int> lessons) => UserProgress(
  completedLessonIds: {for (final i in lessons) 'a1-u01-l$i'},
);

void main() {
  final unit = writtenUnit(1);
  final stop = unit.lessons.firstWhere((l) => l.isSoundStop);

  group('its place in the unit', () {
    test('it has no number, and the others keep theirs', () {
      expect(unit.titleOf(stop), 'Sound stop');
      expect(unit.nameOf(stop), 'the sound stop');
      expect(unit.numberedLessons, hasLength(5));
      expect(unit.titleOf(unit.lessons.last), 'Lesson 5');
    });

    test('it comes after lesson 4', () {
      final next = NextLesson.find([unit], _done([1, 2, 3, 4]))!;
      expect(next.lesson, stop);
      expect(next.name, 'the sound stop');
    });

    test('a learner who is past it is not sent back', () {
      final progress = _done([1, 2, 3, 4, 5]);
      expect(unit.isSkipped(stop, progress), isTrue);
      expect(unit.isDoneIn(progress), isTrue);
      expect(NextLesson.find([unit], progress), isNull);
      expect(
        NextLesson.find([unit, writtenUnit(2)], progress)!.lesson.id,
        'a1-u02-l1',
      );
    });

    testWidgets('a learner who is past it can still open it', (tester) async {
      final router = await openApp(
        tester,
        location: '/unit/a1-u01',
        progress: _done([1, 2, 3, 4, 5]),
      );
      expect(find.text('5 of 5 lessons'), findsOneWidget);
      await tap(tester, stop.title);
      expect(router.location, '/unit/a1-u01/lesson/${stop.id}');
      expect(find.text('Sound stop'), findsOneWidget);
    });
  });

  test('each word to tell apart is one Pompon has recorded', () {
    final units = [writtenUnit(1), writtenUnit(2)];
    final recorded = {
      for (final unit in units)
        for (final item in unit.allItems)
          if (item.audio != null) item.french,
    };
    for (final unit in units) {
      final stop = unit.lessons.firstWhere((l) => l.isSoundStop);
      for (final drill in stop.exercises.whereType<OddOneOutExercise>()) {
        expect(recorded, containsAll(drill.options), reason: drill.id);
      }
    }
  });

  testWidgets('a dictation is heard again in the same recording', (
    tester,
  ) async {
    final dictation = stop.exercises.whereType<DictationExercise>().first;
    await showDrill(
      tester,
      (_) => DrillPlayer(
        lesson: stop.copyWith(exercises: [dictation]),
        saved: const LessonRun(),
        leaving: (title: '', message: ''),
        onLeave: () {},
        onAnswered: (_) {},
        end: (_) => const SizedBox.shrink(),
      ),
    );
    await tester.enterText(find.byType(TextField), dictation.answer);
    await tester.pumpAndSettle();
    await tap(tester, 'Check');
    final again = tester.widget<SpeakerButton>(
      find.ancestor(
        of: find.byTooltip('Hear it'),
        matching: find.byType(SpeakerButton),
      ),
    );
    expect(
      again.sound,
      Sound.french(dictation.answer, asset: dictation.audio),
    );
    await tester.pumpAndSettle();
  });

  const pair = SoundAlikeExercise(
    id: 's',
    answer: 'bon',
    options: [
      SoundOption(word: 'bon', english: 'good', french: "C'est bon."),
      SoundOption(word: 'beau', english: 'beautiful', french: "C'est beau."),
    ],
  );

  testWidgets('sound-alikes: once answered, both can be heard', (tester) async {
    final audio = FakeAudio();
    final grades = await showDrill(
      tester,
      audio: audio,
      (onAnswer) => DrillAnswers(
        exercise: pair,
        answered: false,
        sound: null,
        onAnswer: onAnswer,
      ),
    );
    expect(find.text('beautiful'), findsNothing);
    expect(find.byTooltip('Hear bon'), findsNothing);

    await tapOn(tester, tile('beau'));
    expect(grades, [AnswerGrade.tryAgain]);
    expect(stateOf(tester, 'bon').name, 'correct');
    expect(stateOf(tester, 'beau').name, 'retry');
    expect(find.text('good'), findsOneWidget);
    expect(find.text('beautiful'), findsOneWidget);

    await tester.tap(find.byTooltip('Hear bon'));
    await tester.tap(find.byTooltip('Hear beau'));
    expect(audio.played.map((p) => p.$1), ["C'est bon.", "C'est beau."]);
  });

  testWidgets('a sound card shows how to make the sound', (tester) async {
    var done = false;
    await showDrill(
      tester,
      (_) => SoundCard(
        exercise: stop.exercises.first as SoundCardExercise,
        onDone: () => done = true,
      ),
    );
    expect(find.text('as in bon'), findsOneWidget);
    expect(find.textContaining('small and round'), findsOneWidget);
    await tap(tester, 'Got it');
    expect(done, isTrue);
  });

  testWidgets('after speaking, Pompon says what to listen for', (tester) async {
    await showDrill(
      tester,
      (_) => SpeakingDrill(
        exercise: const ShadowingExercise(
          id: 'x',
          french: "C'est bon.",
          hint: 'Does yours stop before the n?',
        ),
        item: null,
        onDone: () {},
        onSkip: () {},
      ),
    );
    await tapMic(tester, 'Start recording');
    await tapMic(tester, 'Stop recording');
    expect(
      find.text('Hear Pompon, then you. Does yours stop before the n?'),
      findsOneWidget,
    );
  });
}
