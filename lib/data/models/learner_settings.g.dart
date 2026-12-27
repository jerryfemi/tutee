// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learner_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LearnerSettings _$LearnerSettingsFromJson(Map<String, dynamic> json) =>
    _LearnerSettings(
      speed:
          $enumDecodeNullable(_$SpeakingSpeedEnumMap, json['speed']) ??
          SpeakingSpeed.normal,
      showEnglish: json['showEnglish'] as bool? ?? true,
      reminders: json['reminders'] == null
          ? const Reminders()
          : Reminders.fromJson(json['reminders'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LearnerSettingsToJson(_LearnerSettings instance) =>
    <String, dynamic>{
      'speed': _$SpeakingSpeedEnumMap[instance.speed]!,
      'showEnglish': instance.showEnglish,
      'reminders': instance.reminders.toJson(),
    };

const _$SpeakingSpeedEnumMap = {
  SpeakingSpeed.slow: 'slow',
  SpeakingSpeed.normal: 'normal',
  SpeakingSpeed.natural: 'natural',
};
