import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/exercise.dart';
import 'mix.dart';

part 'speed_round.freezed.dart';

/// One go at a word flash ([SpeedRoundExercise]): each word once, in a mixed
/// order, with points and a streak.
///
/// It keeps no time itself. The screen runs the countdown and calls [answer]
/// with null when it runs out; an untimed round simply never does. Points are
/// the same either way.
@freezed
abstract class SpeedRound with _$SpeedRound {
  const SpeedRound._();

  const factory SpeedRound({
    /// French -> English.
    required Map<String, String> pairs,
    required List<SpeedWord> words,

    /// How many words have been answered.
    @Default(0) int position,

    /// Right answers in a row, up to now.
    @Default(0) int streak,
    @Default(0) int bestStreak,
    @Default(0) int points,

    /// Words answered wrong or too late, in French.
    @Default(<String>[]) List<String> missed,
  }) = _SpeedRound;

  static const optionsPerWord = 3;

  /// From this many in a row, each right answer earns double.
  static const bonusFrom = 3;

  factory SpeedRound.start(SpeedRoundExercise exercise, Random random) {
    final pairs = exercise.pairs;
    final meanings = pairs.values.toSet();
    return SpeedRound(
      pairs: pairs,
      words: [
        for (final french in mix(pairs.keys.toList(), random: random))
          SpeedWord(
            french: french,
            options: mix(
              [
                pairs[french]!,
                ...mix(
                  [...meanings]..remove(pairs[french]),
                  random: random,
                ).take(optionsPerWord - 1),
              ],
              random: random,
            ),
          ),
      ],
    );
  }

  /// The word to show now, or null when the round is over.
  SpeedWord? get current => position < words.length ? words[position] : null;

  bool get isDone => current == null;

  int get right => position - missed.length;

  /// [english] is null when time ran out.
  SpeedRound answer(String? english) {
    final word = current;
    if (word == null) return this;
    if (pairs[word.french] != english) {
      return copyWith(
        position: position + 1,
        streak: 0,
        missed: [...missed, word.french],
      );
    }
    final now = streak + 1;
    return copyWith(
      position: position + 1,
      streak: now,
      bestStreak: max(bestStreak, now),
      points: points + (now >= bonusFrom ? 2 : 1),
    );
  }

  /// It's a game, so a few misses are fine: two thirds right passes.
  AnswerGrade get grade {
    if (missed.isEmpty) return AnswerGrade.correct;
    return right * 3 >= words.length * 2
        ? AnswerGrade.mostlyRight
        : AnswerGrade.tryAgain;
  }
}

/// A word and the meanings to choose from.
@freezed
abstract class SpeedWord with _$SpeedWord {
  const factory SpeedWord({
    required String french,
    required List<String> options,
  }) = _SpeedWord;
}
