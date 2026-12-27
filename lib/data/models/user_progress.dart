import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'lesson_run.dart';

part 'user_progress.freezed.dart';
part 'user_progress.g.dart';

/// What the learner has done. Saved on the device for now
/// (shared_preferences); moves to the Serverpod backend later.
@freezed
abstract class UserProgress with _$UserProgress {
  const UserProgress._();

  const factory UserProgress({
    @Default(<String>{}) Set<String> completedLessonIds,
    @Default(<String>{}) Set<String> completedUnitIds,

    /// Lessons started but not finished, by lesson id.
    @Default(<String, LessonRun>{}) Map<String, LessonRun> lessonRuns,
    @Default('a1-u01') String currentUnitId,
    @Default(0) int minutesStudied,
    @Default(0) int streakDays,
    DateTime? lastStudyDate,

    /// Word flash without its countdown, for people who need or want the time.
    @Default(false) bool untimedWordFlash,
  }) = _UserProgress;

  factory UserProgress.fromJson(Map<String, dynamic> json) =>
      _$UserProgressFromJson(json);

  /// Marks the lesson done, adds its minutes and counts the day towards the
  /// streak. Its run is forgotten, so playing it again starts from the
  /// beginning.
  UserProgress finishLesson(
    String lessonId,
    LessonRun run, {
    required DateTime now,
  }) =>
      copyWith(
        completedLessonIds: {...completedLessonIds, lessonId},
        lessonRuns: {...lessonRuns}..remove(lessonId),
        minutesStudied: minutesStudied + run.minutes,
        streakDays: switch (_daysSinceLastStudy(now)) {
          0 => max(1, streakDays),
          1 => streakDays + 1,
          _ => 1,
        },
        lastStudyDate: now,
      );

  /// Calendar days, so 11 p.m. to 1 a.m. is one day. Null the first time.
  int? _daysSinceLastStudy(DateTime now) {
    final last = lastStudyDate;
    if (last == null) return null;
    // UTC days are always 24 hours, even when the clocks change.
    return DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(last.year, last.month, last.day))
        .inDays;
  }
}
