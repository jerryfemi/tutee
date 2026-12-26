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

/// SuperMemo-2 scheduling, the classic algorithm behind Anki-style review.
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
    if (repetitions == 1) {
      interval = 1;
    } else if (repetitions == 2) {
      interval = 3;
    } else {
      interval = (state.intervalDays * state.ease).round();
    }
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
