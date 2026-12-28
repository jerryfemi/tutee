// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProgress _$UserProgressFromJson(
  Map<String, dynamic> json,
) => _UserProgress(
  plan: json['plan'] == null
      ? null
      : LearnerPlan.fromJson(json['plan'] as Map<String, dynamic>),
  settings: json['settings'] == null
      ? const LearnerSettings()
      : LearnerSettings.fromJson(json['settings'] as Map<String, dynamic>),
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
        (k, e) => MapEntry(k, LessonRun.fromJson(e as Map<String, dynamic>)),
      ) ??
      const <String, LessonRun>{},
  currentUnitId: json['currentUnitId'] as String? ?? 'a1-u01',
  minutesStudied: (json['minutesStudied'] as num?)?.toInt() ?? 0,
  minutesThatDay: (json['minutesThatDay'] as num?)?.toInt() ?? 0,
  streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
  bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
  lastStudyDate: json['lastStudyDate'] == null
      ? null
      : DateTime.parse(json['lastStudyDate'] as String),
  lastLessonDate: json['lastLessonDate'] == null
      ? null
      : DateTime.parse(json['lastLessonDate'] as String),
  studyDays:
      (json['studyDays'] as List<dynamic>?)?.map((e) => e as String).toSet() ??
      const <String>{},
  mistakeIds:
      (json['mistakeIds'] as List<dynamic>?)?.map((e) => e as String).toSet() ??
      const <String>{},
  practisedIds:
      (json['practisedIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const <String>{},
  lastPickDate: json['lastPickDate'] == null
      ? null
      : DateTime.parse(json['lastPickDate'] as String),
  lastSeenLevel: $enumDecodeNullable(_$CefrLevelEnumMap, json['lastSeenLevel']),
  untimedWordFlash: json['untimedWordFlash'] as bool? ?? false,
);

Map<String, dynamic> _$UserProgressToJson(_UserProgress instance) =>
    <String, dynamic>{
      'plan': ?instance.plan?.toJson(),
      'settings': instance.settings.toJson(),
      'completedLessonIds': instance.completedLessonIds.toList(),
      'completedUnitIds': instance.completedUnitIds.toList(),
      'lessonRuns': instance.lessonRuns.map((k, e) => MapEntry(k, e.toJson())),
      'currentUnitId': instance.currentUnitId,
      'minutesStudied': instance.minutesStudied,
      'minutesThatDay': instance.minutesThatDay,
      'streakDays': instance.streakDays,
      'bestStreak': instance.bestStreak,
      'lastStudyDate': ?instance.lastStudyDate?.toIso8601String(),
      'lastLessonDate': ?instance.lastLessonDate?.toIso8601String(),
      'studyDays': instance.studyDays.toList(),
      'mistakeIds': instance.mistakeIds.toList(),
      'practisedIds': instance.practisedIds.toList(),
      'lastPickDate': ?instance.lastPickDate?.toIso8601String(),
      'lastSeenLevel': ?_$CefrLevelEnumMap[instance.lastSeenLevel],
      'untimedWordFlash': instance.untimedWordFlash,
    };

const _$CefrLevelEnumMap = {
  CefrLevel.a1: 'A1',
  CefrLevel.a2: 'A2',
  CefrLevel.b1: 'B1',
  CefrLevel.b2: 'B2',
  CefrLevel.c1: 'C1',
  CefrLevel.c2: 'C2',
};
