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
);

Map<String, dynamic> _$LessonRunToJson(_LessonRun instance) =>
    <String, dynamic>{
      'doneIds': instance.doneIds.toList(),
      'missedIds': instance.missedIds,
    };
