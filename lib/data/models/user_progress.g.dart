// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProgress _$UserProgressFromJson(Map<String, dynamic> json) =>
    _UserProgress(
      completedLessonIds:
          (json['completedLessonIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const <String>{},
      completedUnitIds:
          (json['completedUnitIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const <String>{},
      lessonRuns:
          (json['lessonRuns'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, LessonRun.fromJson(e as Map<String, dynamic>)),
          ) ??
          const <String, LessonRun>{},
      currentUnitId: json['currentUnitId'] as String? ?? 'a1-u01',
      minutesStudied: (json['minutesStudied'] as num?)?.toInt() ?? 0,
      streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
      lastStudyDate: json['lastStudyDate'] == null
          ? null
          : DateTime.parse(json['lastStudyDate'] as String),
      studyDays:
          (json['studyDays'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toSet() ??
          const <String>{},
      untimedWordFlash: json['untimedWordFlash'] as bool? ?? false,
    );

Map<String, dynamic> _$UserProgressToJson(_UserProgress instance) =>
    <String, dynamic>{
      'completedLessonIds': instance.completedLessonIds.toList(),
      'completedUnitIds': instance.completedUnitIds.toList(),
      'lessonRuns': instance.lessonRuns.map((k, e) => MapEntry(k, e.toJson())),
      'currentUnitId': instance.currentUnitId,
      'minutesStudied': instance.minutesStudied,
      'streakDays': instance.streakDays,
      'bestStreak': instance.bestStreak,
      'lastStudyDate': ?instance.lastStudyDate?.toIso8601String(),
      'studyDays': instance.studyDays.toList(),
      'untimedWordFlash': instance.untimedWordFlash,
    };
