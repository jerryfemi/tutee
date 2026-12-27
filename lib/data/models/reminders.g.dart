// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminders.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Reminders _$RemindersFromJson(Map<String, dynamic> json) => _Reminders(
  daily: json['daily'] as bool? ?? false,
  words: json['words'] as bool? ?? false,
  streak: json['streak'] as bool? ?? false,
  minuteOfDay: (json['minuteOfDay'] as num?)?.toInt() ?? 19 * 60 + 30,
  days:
      (json['days'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toSet() ??
      const {1, 2, 3, 4, 5, 6, 7},
);

Map<String, dynamic> _$RemindersToJson(_Reminders instance) =>
    <String, dynamic>{
      'daily': instance.daily,
      'words': instance.words,
      'streak': instance.streak,
      'minuteOfDay': instance.minuteOfDay,
      'days': instance.days.toList(),
    };
