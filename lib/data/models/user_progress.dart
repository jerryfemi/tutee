import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'cefr_level.dart';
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
    /// As of [lastStudyDate]. To show it, use [streakOn]: it may be over.
    @Default(0) int streakDays,
    @Default(0) int bestStreak,
    DateTime? lastStudyDate,

    /// The last time a lesson was finished. A review only moves
    /// [lastStudyDate].
    DateTime? lastLessonDate,

    /// The latest days with a finished lesson or review, as "2026-01-31".
    @Default(<String>{}) Set<String> studyDays,

    /// The level the road showed last, to celebrate the move to the next one.
    CefrLevel? lastSeenLevel,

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
      _study(minutes: run.minutes, now: now).copyWith(
        completedLessonIds: {...completedLessonIds, lessonId},
        lessonRuns: {...lessonRuns}..remove(lessonId),
        lastLessonDate: now,
      );

  /// Adds the minutes of a review and counts the day towards the streak.
  UserProgress finishReview({required int minutes, required DateTime now}) =>
      // Progress saved before [lastLessonDate] existed only had lessons.
      _study(minutes: minutes, now: now)
          .copyWith(lastLessonDate: lastLessonDate ?? lastStudyDate);

  UserProgress _study({required int minutes, required DateTime now}) =>
      copyWith(
        minutesStudied: minutesStudied + minutes,
        streakDays: _streakAfterStudy(now),
        bestStreak: max(longestStreak, _streakAfterStudy(now)),
        lastStudyDate: now,
        studyDays: {
          ...studyDays.skip(max(0, studyDays.length - _keptStudyDays + 1)),
          _dayKey(now),
        },
      );

  /// Enough for the week on the streak screen, and to spare.
  static const _keptStudyDays = 14;

  int _streakAfterStudy(DateTime now) => switch (_daysSinceLastStudy(now)) {
        null => 1,
        // Below 0 when the clock went back, as on a flight west.
        <= 0 => max(1, streakDays),
        1 => streakDays + 1,
        _ => 1,
      };

  /// Progress saved before [bestStreak] existed has only [streakDays].
  int get longestStreak => max(bestStreak, streakDays);

  /// The streak to show today: it lasts until a whole day is missed.
  int streakOn(DateTime now) =>
      (_daysSinceLastStudy(now) ?? 2) > 1 ? 0 : streakDays;

  bool studiedOn(DateTime day) {
    if (studyDays.contains(_dayKey(day))) return true;
    // Older progress kept no days, but the streak says which they were.
    final ago = _daysSinceLastStudy(day);
    return ago != null && ago <= 0 && -ago < streakDays;
  }

  bool finishedLessonOn(DateTime day) {
    final last = lastLessonDate ?? lastStudyDate;
    return last != null && _dayKey(last) == _dayKey(day);
  }

  static String _dayKey(DateTime day) =>
      day.toIso8601String().substring(0, 10);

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
