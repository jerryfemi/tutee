import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'answer_checking.dart';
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

    /// Missed at least once, even if right later.
    @Default(<String>{}) Set<String> everMissedIds,

    /// Left out, for example a speaking drill without a mic. Also in
    /// [doneIds], but not part of the score.
    @Default(<String>{}) Set<String> skippedIds,

    /// Time spent on the lesson so far.
    @Default(Duration.zero) Duration time,
  }) = _LessonRun;

  factory LessonRun.fromJson(Map<String, dynamic> json) =>
      _$LessonRunFromJson(json);

  /// The most time one exercise counts for, in case the learner walks away.
  static const maxTimePerExercise = Duration(minutes: 1);

  LessonRun answer(
    String exerciseId,
    AnswerGrade grade, {
    Duration took = Duration.zero,
  }) {
    final run = _addTime(took);
    final otherMissed = _missedExcept(exerciseId);
    return grade.passes
        ? run.copyWith(
            doneIds: {...doneIds, exerciseId},
            missedIds: otherMissed,
          )
        : run.copyWith(
            missedIds: [...otherMissed, exerciseId],
            everMissedIds: {...everMissedIds, exerciseId},
          );
  }

  LessonRun skip(String exerciseId, {Duration took = Duration.zero}) =>
      _addTime(took).copyWith(
        doneIds: {...doneIds, exerciseId},
        missedIds: _missedExcept(exerciseId),
        skippedIds: {...skippedIds, exerciseId},
      );

  LessonRun _addTime(Duration took) => copyWith(
      time: time + (took > maxTimePerExercise ? maxTimePerExercise : took));

  List<String> _missedExcept(String exerciseId) => [
        for (final id in missedIds)
          if (id != exerciseId) id,
      ];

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

  /// How full each phase of the lesson is, from 0 to 1. Empty when the lesson
  /// doesn't say where its phases are.
  List<double> phaseProgress(Lesson lesson) {
    final parts = <double>[];
    var start = 0;
    for (final size in lesson.phaseSizes) {
      final phase = lesson.exercises.skip(start).take(size);
      parts.add(phase.where((e) => doneIds.contains(e.id)).length / size);
      start += size;
    }
    return parts;
  }

  /// Whether the learner is right between phase [phases] and the one after it:
  /// everything up to there was tried, and nothing after it.
  bool isBreakAfter(Lesson lesson, {required int phases}) {
    if (lesson.phaseSizes.length <= phases) return false;
    final end = lesson.phaseSizes.take(phases).fold(0, (sum, n) => sum + n);
    bool tried(Exercise e) => doneIds.contains(e.id) || missedIds.contains(e.id);
    return lesson.exercises.take(end).every(tried) &&
        !lesson.exercises.skip(end).any(tried);
  }

  /// Percent right first time, from 0 to 100. Cards, speaking and skipped
  /// drills don't count. Null when nothing was left to score.
  int? score(Lesson lesson) {
    final scored = lesson.exercises
        .where((e) => e.isScored && !skippedIds.contains(e.id))
        .toList();
    if (scored.isEmpty) return null;
    final right = scored.where((e) => !everMissedIds.contains(e.id)).length;
    return (right * 100 / scored.length).round();
  }

  /// At least 1, so a quick lesson still counts.
  int get minutes => max(1, (time.inSeconds / 60).round());
}
