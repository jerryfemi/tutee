import 'dart:math' as math;

import '../../data/models/vocab_card.dart';

/// How well the learner remembered a card.
enum ReviewGrade {
  /// Didn't remember.
  again(1),

  /// Remembered with real effort.
  hard(3),

  /// Remembered after a moment.
  good(4),

  /// Instant.
  easy(5);

  const ReviewGrade(this.quality);

  /// SM-2 quality score, 0-5.
  final int quality;
}

/// SuperMemo-2 scheduling, the classic algorithm behind Anki-style review,
/// with Anki's idea that "hard" and "easy" also change the next wait, not only
/// later ones. Easy is always longer than good, and hard never is.
/// Pure function: give it the old state and a grade, get the new state.
SrsState scheduleReview(SrsState state, ReviewGrade grade, {DateTime? now}) {
  final today = now ?? DateTime.now();
  final q = grade.quality;

  int repetitions;
  int interval;

  if (q < 3) {
    // Forgot: start the card again, see it tomorrow.
    repetitions = 0;
    interval = 1;
  } else {
    repetitions = state.repetitions + 1;
    final good = switch (repetitions) {
      1 => 1,
      2 => 3,
      _ => (state.intervalDays * state.ease).round(),
    };
    interval = switch (grade) {
      ReviewGrade.hard => math.min(
        good,
        math.max(1, (state.intervalDays * _hardFactor).round()),
      ),
      ReviewGrade.easy => math.max(good + 1, (good * _easyFactor).round()),
      _ => good,
    };
  }

  final ease = math.max(
    1.3,
    state.ease + (0.1 - (5 - q) * (0.08 + (5 - q) * 0.02)),
  );

  return SrsState(
    ease: ease,
    intervalDays: interval,
    repetitions: repetitions,
    due: DateTime(today.year, today.month, today.day + interval),
  );
}

const _hardFactor = 1.2;
const _easyFactor = 1.5;
