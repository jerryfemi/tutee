import 'package:freezed_annotation/freezed_annotation.dart';

import 'exercise.dart';
import 'unit.dart';

part 'lesson_run.freezed.dart';
part 'lesson_run.g.dart';

/// How far a learner has got in a lesson they haven't finished yet.
///
/// Exercises come in the lesson's order. A missed one goes to the back and
/// returns until it is right, so the lesson ends with nothing left to fix.
///
/// Only ids are kept, so a lesson can still be edited while someone is
/// halfway through it.
@freezed
abstract class LessonRun with _$LessonRun {
  const LessonRun._();

  const factory LessonRun({
    /// Answered right.
    @Default(<String>{}) Set<String> doneIds,

    /// Missed and still to come back, oldest first.
    @Default(<String>[]) List<String> missedIds,
  }) = _LessonRun;

  factory LessonRun.fromJson(Map<String, dynamic> json) =>
      _$LessonRunFromJson(json);

  LessonRun answer(String exerciseId, AnswerGrade grade) {
    final otherMissed = [
      for (final id in missedIds)
        if (id != exerciseId) id,
    ];
    return grade.passes
        ? copyWith(doneIds: {...doneIds, exerciseId}, missedIds: otherMissed)
        : copyWith(missedIds: [...otherMissed, exerciseId]);
  }

  /// The exercise to show now, or null when the lesson is finished.
  Exercise? next(Lesson lesson) {
    final left = {
      for (final e in lesson.exercises)
        if (!doneIds.contains(e.id)) e.id: e,
    };
    for (final e in left.values) {
      if (!missedIds.contains(e.id)) return e;
    }
    for (final id in missedIds) {
      if (left[id] case final e?) return e;
    }
    return null;
  }

  bool isFinished(Lesson lesson) => next(lesson) == null;

  /// From 0 to 1. A miss doesn't move it back.
  double progress(Lesson lesson) {
    if (lesson.exercises.isEmpty) return 0;
    final done = lesson.exercises.where((e) => doneIds.contains(e.id)).length;
    return done / lesson.exercises.length;
  }
}
