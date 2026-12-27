// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'syllabus.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Syllabus _$SyllabusFromJson(Map<String, dynamic> json) => _Syllabus(
  levels: (json['levels'] as List<dynamic>)
      .map((e) => LevelSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SyllabusToJson(_Syllabus instance) => <String, dynamic>{
  'levels': instance.levels.map((e) => e.toJson()).toList(),
};

_LevelSummary _$LevelSummaryFromJson(Map<String, dynamic> json) =>
    _LevelSummary(
      level: $enumDecode(_$CefrLevelEnumMap, json['level']),
      description: json['description'] as String,
      estimatedHours: json['estimatedHours'] as String,
      units: (json['units'] as List<dynamic>)
          .map((e) => UnitSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LevelSummaryToJson(_LevelSummary instance) =>
    <String, dynamic>{
      'level': _$CefrLevelEnumMap[instance.level]!,
      'description': instance.description,
      'estimatedHours': instance.estimatedHours,
      'units': instance.units.map((e) => e.toJson()).toList(),
    };

const _$CefrLevelEnumMap = {
  CefrLevel.a1: 'A1',
  CefrLevel.a2: 'A2',
  CefrLevel.b1: 'B1',
  CefrLevel.b2: 'B2',
  CefrLevel.c1: 'C1',
  CefrLevel.c2: 'C2',
};

_UnitSummary _$UnitSummaryFromJson(Map<String, dynamic> json) => _UnitSummary(
  id: json['id'] as String,
  number: (json['number'] as num).toInt(),
  title: json['title'] as String,
  focus: json['focus'] as String,
  contentPath: json['contentPath'] as String?,
  isCapstone: json['isCapstone'] as bool? ?? false,
);

Map<String, dynamic> _$UnitSummaryToJson(_UnitSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'title': instance.title,
      'focus': instance.focus,
      'contentPath': ?instance.contentPath,
      'isCapstone': instance.isCapstone,
    };
