import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/drills/match_round.dart';
import 'package:tutee/domain/drills/mix.dart';
import 'package:tutee/domain/drills/sentence_build.dart';
import 'package:tutee/domain/drills/speed_round.dart';
import 'package:tutee/features/lesson/use_countdown.dart';

const _pairs = {'Bonjour': 'Hello', 'Merci': 'Thank you', 'Salut': 'Hi'};

void main() {
  group('mix', () {
    test('keeps every item and leaves the original alone', () {
      final items = [1, 2, 3, 4];
      expect(mix(items, random: Random(1)), unorderedEquals(items));
      expect(items, [1, 2, 3, 4]);
    });

    test('avoids an order that gives the answer away', () {
      for (var seed = 0; seed < 50; seed++) {
        final order =
            mix([1, 2], random: Random(seed), avoid: (o) => o.first == 1);
        expect(order, [2, 1]);
      }
    });

    test('stops when every order gives it away', () {
      expect(mix([1], random: Random(1), avoid: (_) => true), [1]);
    });
  });

  group('Matching', () {
    const exercise = MatchExercise(id: 'm', prompt: '', pairs: _pairs);

    test('the columns never line up at the start', () {
      for (var seed = 0; seed < 50; seed++) {
        final round = MatchRound.start(exercise, Random(seed));
        expect(round.lefts, unorderedEquals(_pairs.keys));
        expect(round.rights, unorderedEquals(_pairs.values));
        expect([for (final l in round.lefts) _pairs[l]],
            isNot(round.rights));
      }
    });

    test('finds pairs until done, and one slip still passes', () {
      var round = MatchRound.start(exercise, Random(1));
      round = round.pick('Bonjour', 'Hi');
      expect(round.found, isEmpty);
      round = round.pick('Bonjour', 'Hello');
      expect(round.isLeftFound('Bonjour'), isTrue);
      expect(round.isRightFound('Hello'), isTrue);
      expect(round.isRightFound('Hi'), isFalse);
      expect(round.isDone, isFalse);
      round = round.pick('Merci', 'Thank you').pick('Salut', 'Hi');
      expect(round.isDone, isTrue);
      expect(round.grade, AnswerGrade.mostlyRight);
      expect(MatchRound.start(exercise, Random(1)).grade, AnswerGrade.correct);
    });

    test('two slips bring it back later', () {
      final round = MatchRound.start(exercise, Random(1))
          .pick('Bonjour', 'Hi')
          .pick('Merci', 'Hi');
      expect(round.grade, AnswerGrade.tryAgain);
    });
  });

  group('Word flash', () {
    const exercise = SpeedRoundExercise(id: 's', pairs: {
      ..._pairs,
      'Bonsoir': 'Good evening',
      'Au revoir': 'Goodbye',
      'À bientôt': 'See you soon',
    });

    SpeedRound play(List<bool> right) {
      var round = SpeedRound.start(exercise, Random(3));
      for (final ok in right) {
        round = round.answer(ok ? round.pairs[round.current!.french] : null);
      }
      return round;
    }

    test('each word comes once, with its meaning and two others', () {
      final round = SpeedRound.start(exercise, Random(3));
      expect(round.words.map((w) => w.french),
          unorderedEquals(exercise.pairs.keys));
      for (final word in round.words) {
        expect(word.options, hasLength(3));
        expect(word.options.toSet(), hasLength(3));
        expect(word.options, contains(exercise.pairs[word.french]));
      }
    });

    test('from the third in a row, right answers earn double', () {
      final round = play([true, true, true, true, true, true]);
      expect(round.points, 1 + 1 + 2 + 2 + 2 + 2);
      expect(round.bestStreak, 6);
      expect(round.isDone, isTrue);
    });

    test('running out of time or a wrong pick ends the streak', () {
      var round = play([true, true, false]);
      expect(round.streak, 0);
      expect(round.bestStreak, 2);
      expect(round.missed, hasLength(1));
      round = round.answer('not a meaning');
      expect(round.missed, hasLength(2));
    });

    test('two thirds right passes', () {
      expect(play([true, true, false, true, false, true]).grade,
          AnswerGrade.mostlyRight);
      expect(play([true, true, false, true, false, false]).grade,
          AnswerGrade.tryAgain);
    });

    test('answers after the end change nothing', () {
      final done = play(List.filled(6, true));
      expect(done.answer('Hello'), done);
    });
  });

  group('Sentence building', () {
    const exercise = BuildSentenceExercise(
      id: 'b',
      english: 'Goodbye, see you soon!',
      tiles: ['bientôt', 'au', 'à', 'revoir'],
      answer: 'Au revoir, à bientôt !',
      alsoCorrect: ['À bientôt, au revoir !'],
    );

    test('the tiles never start out as an answer', () {
      for (var seed = 0; seed < 100; seed++) {
        final build =
            SentenceBuild.start(exercise, exercise.tiles, Random(seed));
        expect(exercise.grade(build.tiles.join(' ')), AnswerGrade.tryAgain);
      }
    });

    test('place, take back, and check', () {
      var build = SentenceBuild(tiles: exercise.tiles);
      expect(build.canCheck, isFalse);
      build = build.place(1).place(1).place(2).takeBack(2).place(3);
      expect(build.sentence, 'au revoir');
      expect(exercise.grade(build.sentence), AnswerGrade.tryAgain);
      build = build.place(2).place(0);
      expect(exercise.grade(build.sentence), AnswerGrade.correct);
    });

    test('the same word can be placed twice', () {
      const build = SentenceBuild(tiles: ['nous', 'nous', 'levons']);
      expect(build.place(0).place(1).place(2).sentence, 'nous nous levons');
    });
  });

  group('Countdown', () {
    Future<List<String>> show(
      WidgetTester tester, {
      Duration? limit = const Duration(seconds: 3),
      Object round = 1,
      required List<String> ends,
    }) async {
      await tester.pumpWidget(MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: HookBuilder(builder: (context) {
          useCountdown(
            limit: limit,
            round: round,
            onEnd: () => ends.add('$round'),
          );
          return const SizedBox();
        }),
      ));
      return ends;
    }

    testWidgets('takes the full time, even with motion reduced',
        (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
          tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      final ends = await show(tester, ends: []);
      await tester.pump(const Duration(milliseconds: 2900));
      expect(ends, isEmpty);
      await tester.pump(const Duration(milliseconds: 200));
      expect(ends, ['1']);
    });

    testWidgets('a new round starts it again', (tester) async {
      final ends = await show(tester, ends: []);
      await tester.pump(const Duration(seconds: 2));
      await show(tester, round: 2, ends: ends);
      await tester.pump(const Duration(seconds: 2));
      expect(ends, isEmpty);
      await tester.pump(const Duration(seconds: 2));
      expect(ends, ['2']);
    });

    testWidgets('without a limit it never ends', (tester) async {
      final ends = await show(tester, limit: null, ends: []);
      await tester.pump(const Duration(minutes: 5));
      expect(ends, isEmpty);
    });
  });
}
