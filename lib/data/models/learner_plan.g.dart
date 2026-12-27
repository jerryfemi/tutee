// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learner_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LearnerPlan _$LearnerPlanFromJson(Map<String, dynamic> json) => _LearnerPlan(
  name: json['name'] as String?,
  start:
      $enumDecodeNullable(_$StartingPointEnumMap, json['start']) ??
      StartingPoint.zero,
  goal: $enumDecodeNullable(_$CefrLevelEnumMap, json['goal']) ?? CefrLevel.b2,
  minutesPerDay: (json['minutesPerDay'] as num?)?.toInt() ?? 20,
);

Map<String, dynamic> _$LearnerPlanToJson(_LearnerPlan instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'start': _$StartingPointEnumMap[instance.start]!,
      'goal': _$CefrLevelEnumMap[instance.goal]!,
      'minutesPerDay': instance.minutesPerDay,
    };

const _$StartingPointEnumMap = {
  StartingPoint.zero: 'zero',
  StartingPoint.fewWords: 'fewWords',
  StartingPoint.simpleSentences: 'simpleSentences',
  StartingPoint.shortChat: 'shortChat',
};

const _$CefrLevelEnumMap = {
  CefrLevel.a1: 'A1',
  CefrLevel.a2: 'A2',
  CefrLevel.b1: 'B1',
  CefrLevel.b2: 'B2',
  CefrLevel.c1: 'C1',
  CefrLevel.c2: 'C2',
};
