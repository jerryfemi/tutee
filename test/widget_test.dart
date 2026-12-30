import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/icons/app_icons.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/phrase_card.dart';
import 'package:tutee/core/widgets/word_chip.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/srs/sm2.dart';
import 'package:tutee/features/dev/answer_pieces_demo.dart';

import 'support/lesson_helpers.dart';

Json _readJson(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Json;

void main() {
  group('Content files', () {
    test('syllabus.json parses and has all six levels', () {
      final syllabus =
          Syllabus.fromJson(_readJson('assets/content/syllabus.json'));
      expect(syllabus.levels.map((l) => l.level), CefrLevel.values);
      expect(syllabus.findUnit('a1-u01')?.isAvailable, isTrue);
    });

    test('every unit listed in the syllabus parses and its answers are valid',
        () {
      final syllabus =
          Syllabus.fromJson(_readJson('assets/content/syllabus.json'));
      final written = [
        for (final level in syllabus.levels)
          for (final unit in level.units) ?unit.contentPath,
      ];
      expect(written, isNotEmpty);

      // A unit can bring back words from the ones before it.
      final itemIds = <String>{};
      for (final path in written) {
        final unit = Unit.fromJson(_readJson(path));
        itemIds.addAll(unit.allItems.map((i) => i.id));
        for (final lesson in unit.lessons) {
          for (final e in lesson.exercises) {
            if (e.itemId != null) {
              expect(itemIds, contains(e.itemId), reason: e.id);
            }
            if (e
                case MultipleChoiceExercise(:final options, :final answer) ||
                    ListenAndChooseExercise(:final options, :final answer)) {
              expect(options, contains(answer), reason: e.id);
            }
          }
        }
      }
    });
  });

  test('every icon has a solid and a two-tone file', () {
    for (final icon in AppIcons.values) {
      expect(File(icon.solidAsset).existsSync(), isTrue, reason: icon.name);
      expect(File(icon.duotoneAsset).existsSync(), isTrue, reason: icon.name);
    }
  });

  test('French punctuation never wraps onto its own line', () {
    expect('Ça va ?'.withFrenchSpacing, 'Ça va\u00A0?');
    expect('« Salut ! »'.withFrenchSpacing, '«\u00A0Salut\u00A0!\u00A0»');
    expect('Je suis là.'.withFrenchSpacing, 'Je suis là.');
  });

  testWidgets('a long phrase and its chips fit a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProviderScope(
      child: MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                PhraseCard(
                  french: 'Est-ce que vous pouvez répéter plus lentement ?',
                  pronunciation: 'ess kuh voo poo-vay ray-pay-tay',
                  english: 'Can you repeat more slowly?',
                ),
                WordChip('répéter', state: WordChipState.retry),
              ],
            ),
          ),
        ),
      ),
    ));

    expect(tester.takeException(), isNull);
    expect(find.byTooltip('Listen'), findsOneWidget);
    expect(find.bySemanticsLabel('répéter, try again'), findsOneWidget);
  });

  testWidgets('answer pieces: pick, type with accents, and build', (tester) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(ProviderScope(
      overrides: [audioServiceProvider.overrideWithValue(FakeAudio())],
      child: MaterialApp(
        theme: AppTheme.light(),
        home: const Scaffold(
          body: SingleChildScrollView(child: AnswerPiecesDemo()),
        ),
      ),
    ));

    // Tapping an option checks it straight away.
    await tester.tap(find.text('Bonjour'));
    await tester.pumpAndSettle();
    expect(find.text('The answer is:'), findsOneWidget);
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    // An accent key adds its letter where the cursor is.
    await tester.enterText(find.byType(TextField), 'a va bien');
    final field = tester.widget<TextField>(find.byType(TextField));
    field.controller!.selection = const TextSelection.collapsed(offset: 0);
    await tester.tap(find.text('ç'));
    await tester.pumpAndSettle();
    expect(field.controller!.text, 'ça va bien');
    await tester.tap(find.text('Check').first);
    await tester.pumpAndSettle();
    expect(find.text('Perfect!'), findsOneWidget);
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    // Words are placed in the order they are tapped.
    for (final word in ['tu', 'habites', 'où', '?']) {
      await tester.tap(find.text(word).hitTestable().last);
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Check').last);
    await tester.pumpAndSettle();
    expect(find.text('Perfect!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('Exercise', () {
    test('each drill type becomes its own class', () {
      final e = Exercise.fromJson({
        'id': 'x',
        'type': 'speedRound',
        'pairs': {'jamais': 'never'},
      });
      expect(e, isA<SpeedRoundExercise>());
      expect((e as SpeedRoundExercise).secondsPerWord, 3);
    });

    test('an unknown drill type is an error, not a silent multiple choice', () {
      expect(
        () => Exercise.fromJson({'id': 'x', 'type': 'notADrill'}),
        throwsA(anything),
      );
    });

    test('capitals, spaces and punctuation never matter', () {
      const e = Exercise.fillGap(
        id: 'x',
        prompt: '',
        answer: 'Ça va bien, merci.',
      );
      expect(e.grade('  ça va bien merci '), AnswerGrade.correct);
      expect(e.grade('ça va mal'), AnswerGrade.tryAgain);
    });

    test('a missing accent is almost right when typing', () {
      const e = Exercise.dictation(id: 'x', answer: 'Ma sœur est là.');
      expect(e.grade('ma soeur est la'), AnswerGrade.missedAccent);
      expect(AnswerGrade.missedAccent.passes, isTrue);
    });

    test('accents still count when tapping: ou is not où', () {
      const e = Exercise.soundAlike(
        id: 'x',
        answer: 'où',
        options: [
          SoundOption(word: 'ou', english: 'or', french: 'ou'),
          SoundOption(word: 'où', english: 'where', french: 'où'),
        ],
      );
      expect(e.grade('ou'), AnswerGrade.tryAgain);
      expect(e.grade('où'), AnswerGrade.correct);
    });

    test('the other correct answers are accepted', () {
      const e = Exercise.sayIt(
        id: 'x',
        english: 'Where do you live?',
        answer: 'Où tu habites ?',
        alsoCorrect: ['Tu habites où ?'],
      );
      expect(e.grade('tu habites où'), AnswerGrade.correct);
    });
  });

  test('progress survives being saved and loaded', () {
    final progress = const UserProgress().finishLesson(
      'a1-u01-l1',
      const LessonRun(time: Duration(minutes: 12)),
      now: DateTime(2026, 1, 1),
    );
    final loaded =
        UserProgress.fromJson(jsonDecode(jsonEncode(progress.toJson())) as Json);
    expect(loaded, progress);
  });

  group('SM-2 scheduling', () {
    final now = DateTime(2026, 1, 1);

    test('a new card answered "good" comes back tomorrow, then in 3 days', () {
      final first =
          scheduleReview(const SrsState(), ReviewGrade.good, now: now);
      expect(first.intervalDays, 1);
      final second = scheduleReview(first, ReviewGrade.good, now: now);
      expect(second.intervalDays, 3);
    });

    test('forgetting resets the card', () {
      const learned = SrsState(repetitions: 4, intervalDays: 20, ease: 2.5);
      final next = scheduleReview(learned, ReviewGrade.again, now: now);
      expect(next.repetitions, 0);
      expect(next.intervalDays, 1);
      expect(next.ease, lessThan(2.5));
    });

    test('ease never drops below 1.3', () {
      var s = const SrsState();
      for (var i = 0; i < 20; i++) {
        s = scheduleReview(s, ReviewGrade.again, now: now);
      }
      expect(s.ease, greaterThanOrEqualTo(1.3));
    });
  });
}
