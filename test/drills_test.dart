import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/services/sound.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/option_tile.dart';
import 'package:tutee/core/widgets/speaker_button.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/lesson/drills/build_answers.dart';
import 'package:tutee/features/lesson/drills/fix_answers.dart';
import 'package:tutee/features/lesson/drills/match_answers.dart';
import 'package:tutee/features/lesson/drills/odd_one_out_answers.dart';
import 'package:tutee/features/lesson/drills/typed_answers.dart';

import 'support/lesson_helpers.dart';

void main() {
  testWidgets('matching: a wrong pair shows, then lets go', (tester) async {
    final grades = await showDrill(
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

  testWidgets('typing: a missed accent counts, and is checked once', (
    tester,
  ) async {
    final grades = await showDrill(
      tester,
      (onAnswer) => TypedAnswers(
        exercise: const DictationExercise(id: 'd', answer: 'À bientôt'),
        onAnswer: onAnswer,
      ),
    );
    await tester.tap(find.text('Check'));
    expect(grades, isEmpty, reason: 'nothing typed yet');

    await tester.enterText(find.byType(TextField), 'a bientot');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(grades, [AnswerGrade.missedAccent]);
    expect(find.text('Check'), findsNothing);
    expect(find.text('a bientot'), findsOneWidget);
  });

  testWidgets('building: a word can be taken back', (tester) async {
    const build = BuildSentenceExercise(
      id: 'b',
      english: 'Goodbye!',
      tiles: ['revoir', 'au'],
      answer: 'Au revoir !',
    );
    final grades = await showDrill(
      tester,
      (onAnswer) =>
          BuildAnswers(exercise: build, tiles: build.tiles, onAnswer: onAnswer),
    );
    await tester.tap(bankTile('revoir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revoir')); // first word, so a capital
    await tester.pumpAndSettle();
    expect(find.text('Revoir'), findsNothing);
    for (final word in ['au', 'revoir']) {
      await tester.tap(bankTile(word));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();
    expect(grades, [AnswerGrade.correct]);
  });

  testWidgets('building: nobody waits for a word to land', (tester) async {
    const build = BuildSentenceExercise(
      id: 'b',
      english: 'Goodbye, see you soon!',
      tiles: ['bientôt', 'au', 'à', 'revoir'],
      answer: 'Au revoir, à bientôt !',
    );
    final grades = await showDrill(
      tester,
      (onAnswer) =>
          BuildAnswers(exercise: build, tiles: build.tiles, onAnswer: onAnswer),
    );
    for (final word in ['au', 'revoir', 'à', 'bientôt']) {
      await tester.tap(bankTile(word));
      await tester.pump();
    }
    expect(tester.hasRunningAnimations, isTrue);
    await tester.tap(find.text('Check'));
    await tester.pumpAndSettle();
    expect(grades, [AnswerGrade.correct]);
  });

  group('fixing', () {
    const fix = FixTheMistakeExercise(
      id: 'f',
      wrong: 'Bon journée !',
      answer: 'Bonne journée !',
      why: 'Journée is feminine.',
      options: ['Bonne', 'Bien'],
    );

    testWidgets('tapping a word that is fine says so, and still passes', (
      tester,
    ) async {
      final grades = await showDrill(
        tester,
        (onAnswer) => FixAnswers(exercise: fix, onAnswer: onAnswer),
      );
      await tester.tap(find.text('journée !'.withFrenchSpacing));
      await tester.pumpAndSettle();
      expect(find.text('That one is fine. Try another.'), findsOneWidget);
      expect(find.text('What should it be?'), findsNothing);

      await tester.tap(find.text('Bon'));
      await tester.pumpAndSettle();
      await tester.tap(tile('Bonne'));
      await tester.pumpAndSettle();
      expect(grades, [AnswerGrade.mostlyRight]);
    });

    testWidgets('a wrong pick shows the sentence put right', (tester) async {
      final grades = await showDrill(
        tester,
        (onAnswer) => FixAnswers(exercise: fix, onAnswer: onAnswer),
      );
      await tester.tap(find.text('Bon'));
      await tester.pumpAndSettle();
      await tester.tap(tile('Bien'));
      await tester.pumpAndSettle();
      expect(grades, [AnswerGrade.tryAgain]);
      expect(stateOf(tester, 'Bien'), OptionTileState.retry);
      expect(stateOf(tester, 'Bonne'), OptionTileState.correct);
      expect(find.text('Bon'), findsNothing);
    });
  });

  testWidgets('odd one out: a word Pompon has recorded is in his voice', (
    tester,
  ) async {
    await showDrill(
      tester,
      recordings: {'Salut': 'salut.mp3'},
      (onAnswer) => OddOneOutAnswers(
        exercise: const OddOneOutExercise(
          id: 'o',
          options: ['Toi', 'Salut'],
          answer: 'Toi',
        ),
        onAnswer: onAnswer,
      ),
    );
    await tester.pump();
    final sounds = tester
        .widgetList<SpeakerButton>(find.byType(SpeakerButton))
        .map((button) => button.sound);
    expect(
      sounds,
      unorderedEquals(const [
        Sound.french('Toi'),
        Sound.french('Salut', asset: 'salut.mp3'),
      ]),
    );
  });

  testWidgets('odd one out: listening to a word does not pick it', (
    tester,
  ) async {
    final audio = FakeAudio();
    final grades = await showDrill(
      audio: audio,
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
}
