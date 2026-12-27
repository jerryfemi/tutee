import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/exercise.dart';
import 'mix.dart';

part 'match_round.freezed.dart';

/// One go at a [MatchExercise]: two mixed columns, matched pair by pair.
@freezed
abstract class MatchRound with _$MatchRound {
  const MatchRound._();

  const factory MatchRound({
    required Map<String, String> pairs,
    required List<String> lefts,
    required List<String> rights,

    /// The left side of every pair found so far.
    @Default(<String>{}) Set<String> found,
    @Default(0) int misses,
  }) = _MatchRound;

  factory MatchRound.start(MatchExercise exercise, Random random) {
    final pairs = exercise.pairs;
    final lefts = mix(pairs.keys.toList(), random: random);
    return MatchRound(
      pairs: pairs,
      lefts: lefts,
      rights: mix(
        pairs.values.toList(),
        random: random,
        // Every pair side by side would give it all away.
        avoid: (order) => lefts.indexed.every((l) => pairs[l.$2] == order[l.$1]),
      ),
    );
  }

  bool isPair(String left, String right) => pairs[left] == right;

  MatchRound pick(String left, String right) => isPair(left, right)
      ? copyWith(found: {...found, left})
      : copyWith(misses: misses + 1);

  bool isLeftFound(String left) => found.contains(left);
  bool isRightFound(String right) => found.any((l) => pairs[l] == right);

  bool get isDone => found.length == pairs.length;

  /// One slip is fine. More, and the drill comes back later.
  AnswerGrade get grade => switch (misses) {
        0 => AnswerGrade.correct,
        1 => AnswerGrade.mostlyRight,
        _ => AnswerGrade.tryAgain,
      };
}
