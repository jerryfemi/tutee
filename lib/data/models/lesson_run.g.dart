// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_run.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonRun _$LessonRunFromJson(Map<String, dynamic> json) => _LessonRun(
  doneIds:
      (json['doneIds'] as List<dynamic>?)?.map((e) => e as String).toSet() ??
      const <String>{},
  missedIds:
      (json['missedIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  everMissedIds:
      (json['everMissedIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toSet() ??
      const <String>{},
  skippedIds:
      (json['skippedIds'] as List<dynamic>?)?.map((e) => e as String).toSet() ??
      const <String>{},
  time: json['time'] == null
      ? Duration.zero
      : Duration(microseconds: (json['time'] as num).toInt()),
);

Map<String, dynamic> _$LessonRunToJson(_LessonRun instance) =>
    <String, dynamic>{
      'doneIds': instance.doneIds.toList(),
      'missedIds': instance.missedIds,
      'everMissedIds': instance.everMissedIds.toList(),
      'skippedIds': instance.skippedIds.toList(),
      'time': instance.time.inMicroseconds,
    };
