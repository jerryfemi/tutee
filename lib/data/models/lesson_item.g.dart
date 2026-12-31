// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonItem _$LessonItemFromJson(Map<String, dynamic> json) => _LessonItem(
  id: json['id'] as String,
  type: $enumDecode(_$LessonItemTypeEnumMap, json['type']),
  french: json['french'] as String,
  english: json['english'] as String,
  pronunciation: json['pronunciation'] as String?,
  syllables:
      (json['syllables'] as List<dynamic>?)
          ?.map((e) => Syllable.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Syllable>[],
  audio: json['audio'] as String?,
  note: json['note'] as String?,
  exampleFrench: json['exampleFrench'] as String?,
  exampleAudio: json['exampleAudio'] as String?,
  exampleEnglish: json['exampleEnglish'] as String?,
  verb: json['verb'] as String?,
  speaker: json['speaker'] as String?,
);

Map<String, dynamic> _$LessonItemToJson(_LessonItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$LessonItemTypeEnumMap[instance.type]!,
      'french': instance.french,
      'english': instance.english,
      'pronunciation': ?instance.pronunciation,
      'syllables': instance.syllables.map((e) => e.toJson()).toList(),
      'audio': ?instance.audio,
      'note': ?instance.note,
      'exampleFrench': ?instance.exampleFrench,
      'exampleAudio': ?instance.exampleAudio,
      'exampleEnglish': ?instance.exampleEnglish,
      'verb': ?instance.verb,
      'speaker': ?instance.speaker,
    };

const _$LessonItemTypeEnumMap = {
  LessonItemType.word: 'word',
  LessonItemType.phrase: 'phrase',
  LessonItemType.sentence: 'sentence',
  LessonItemType.grammar: 'grammar',
  LessonItemType.dialogue: 'dialogue',
};

_Syllable _$SyllableFromJson(Map<String, dynamic> json) => _Syllable(
  letters: json['letters'] as String,
  guide: json['guide'] as String,
  french: json['french'] as String,
  audio: json['audio'] as String?,
);

Map<String, dynamic> _$SyllableToJson(_Syllable instance) => <String, dynamic>{
  'letters': instance.letters,
  'guide': instance.guide,
  'french': instance.french,
  'audio': ?instance.audio,
};
