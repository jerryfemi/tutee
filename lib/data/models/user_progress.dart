import 'package:freezed_annotation/freezed_annotation.dart';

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
    @Default('a1-u01') String currentUnitId,
    @Default(0) int minutesStudied,
    @Default(0) int streakDays,
    DateTime? lastStudyDate,
  }) = _UserProgress;

  factory UserProgress.fromJson(Map<String, dynamic> json) =>
      _$UserProgressFromJson(json);

  UserProgress completeLesson(String lessonId) =>
      copyWith(completedLessonIds: {...completedLessonIds, lessonId});
}
