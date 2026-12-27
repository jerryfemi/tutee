// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'roleplay_scenario.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RoleplayScenario _$RoleplayScenarioFromJson(Map<String, dynamic> json) =>
    _RoleplayScenario(
      id: json['id'] as String,
      title: json['title'] as String,
      setting: json['setting'] as String,
      aiRole: json['aiRole'] as String,
      learnerGoal: json['learnerGoal'] as String,
      openingLine: json['openingLine'] as String?,
      targetPhrases:
          (json['targetPhrases'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      maxTurns: (json['maxTurns'] as num?)?.toInt() ?? 6,
    );

Map<String, dynamic> _$RoleplayScenarioToJson(_RoleplayScenario instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'setting': instance.setting,
      'aiRole': instance.aiRole,
      'learnerGoal': instance.learnerGoal,
      'openingLine': ?instance.openingLine,
      'targetPhrases': instance.targetPhrases,
      'maxTurns': instance.maxTurns,
    };
