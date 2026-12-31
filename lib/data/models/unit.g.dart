// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Unit _$UnitFromJson(Map<String, dynamic> json) => _Unit(
  id: json['id'] as String,
  level: $enumDecode(_$CefrLevelEnumMap, json['level']),
  number: (json['number'] as num).toInt(),
  title: json['title'] as String,
  summary: json['summary'] as String?,
  goals: (json['goals'] as List<dynamic>).map((e) => e as String).toList(),
  lessons: (json['lessons'] as List<dynamic>)
      .map((e) => Lesson.fromJson(e as Map<String, dynamic>))
      .toList(),
  roleplay: json['roleplay'] == null
      ? null
      : RoleplayScenario.fromJson(json['roleplay'] as Map<String, dynamic>),
  answers:
      (json['answers'] as List<dynamic>?)
          ?.map((e) => RecordedLine.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$UnitToJson(_Unit instance) => <String, dynamic>{
  'id': instance.id,
  'level': _$CefrLevelEnumMap[instance.level]!,
  'number': instance.number,
  'title': instance.title,
  'summary': ?instance.summary,
  'goals': instance.goals,
  'lessons': instance.lessons.map((e) => e.toJson()).toList(),
  'roleplay': ?instance.roleplay?.toJson(),
  'answers': instance.answers.map((e) => e.toJson()).toList(),
};

const _$CefrLevelEnumMap = {
  CefrLevel.a1: 'A1',
  CefrLevel.a2: 'A2',
  CefrLevel.b1: 'B1',
  CefrLevel.b2: 'B2',
  CefrLevel.c1: 'C1',
  CefrLevel.c2: 'C2',
};

_Lesson _$LessonFromJson(Map<String, dynamic> json) => _Lesson(
  id: json['id'] as String,
  title: json['title'] as String,
  kind:
      $enumDecodeNullable(_$LessonKindEnumMap, json['kind']) ??
      LessonKind.words,
  items: (json['items'] as List<dynamic>)
      .map((e) => LessonItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  exercises: (json['exercises'] as List<dynamic>)
      .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
      .toList(),
  phaseSizes:
      (json['phaseSizes'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  topic: json['topic'] as String?,
  outcome: json['outcome'] as String?,
);

Map<String, dynamic> _$LessonToJson(_Lesson instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'kind': _$LessonKindEnumMap[instance.kind]!,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'exercises': instance.exercises.map((e) => e.toJson()).toList(),
  'phaseSizes': instance.phaseSizes,
  'topic': ?instance.topic,
  'outcome': ?instance.outcome,
};

const _$LessonKindEnumMap = {
  LessonKind.words: 'words',
  LessonKind.sound: 'sound',
};
