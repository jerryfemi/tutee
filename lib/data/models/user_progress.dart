import 'json_utils.dart';

/// What the learner has done. Saved locally for now (shared_preferences),
/// later synced to Firestore under users/{uid}/progress.
class UserProgress {
  const UserProgress({
    this.completedLessonIds = const {},
    this.completedUnitIds = const {},
    this.currentUnitId = 'a1-u01',
    this.minutesStudied = 0,
    this.streakDays = 0,
    this.lastStudyDate,
  });

  final Set<String> completedLessonIds;
  final Set<String> completedUnitIds;
  final String currentUnitId;
  final int minutesStudied;
  final int streakDays;
  final DateTime? lastStudyDate;

  UserProgress completeLesson(String lessonId) => copyWith(
        completedLessonIds: {...completedLessonIds, lessonId},
      );

  UserProgress copyWith({
    Set<String>? completedLessonIds,
    Set<String>? completedUnitIds,
    String? currentUnitId,
    int? minutesStudied,
    int? streakDays,
    DateTime? lastStudyDate,
  }) =>
      UserProgress(
        completedLessonIds: completedLessonIds ?? this.completedLessonIds,
        completedUnitIds: completedUnitIds ?? this.completedUnitIds,
        currentUnitId: currentUnitId ?? this.currentUnitId,
        minutesStudied: minutesStudied ?? this.minutesStudied,
        streakDays: streakDays ?? this.streakDays,
        lastStudyDate: lastStudyDate ?? this.lastStudyDate,
      );

  factory UserProgress.fromJson(Json json) => UserProgress(
        completedLessonIds: parseStringList(json['completedLessonIds']).toSet(),
        completedUnitIds: parseStringList(json['completedUnitIds']).toSet(),
        currentUnitId: json['currentUnitId'] as String? ?? 'a1-u01',
        minutesStudied: json['minutesStudied'] as int? ?? 0,
        streakDays: json['streakDays'] as int? ?? 0,
        lastStudyDate: json['lastStudyDate'] == null
            ? null
            : DateTime.tryParse(json['lastStudyDate'] as String),
      );

  Json toJson() => {
        'completedLessonIds': completedLessonIds.toList(),
        'completedUnitIds': completedUnitIds.toList(),
        'currentUnitId': currentUnitId,
        'minutesStudied': minutesStudied,
        'streakDays': streakDays,
        if (lastStudyDate != null)
          'lastStudyDate': lastStudyDate!.toIso8601String(),
      };
}
