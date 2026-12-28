import 'dart:math';

import '../../data/models/models.dart';

/// How long lessons take, guessed from their exercises: a lesson of 46 is
/// about 15 minutes.
extension LessonTime on Lesson {
  static const _secondsPerExercise = 20;

  int get minutes => minutesFor(exercises.length);

  /// What is left of a lesson that was started.
  int minutesLeft(LessonRun run) =>
      minutesFor(exercises.where((e) => !run.doneIds.contains(e.id)).length);

  /// For any number of exercises, such as a practice.
  static int minutesFor(int exercises) =>
      max(1, (exercises * _secondsPerExercise / 60).round());
}
