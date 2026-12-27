// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocab_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VocabCard _$VocabCardFromJson(Map<String, dynamic> json) => _VocabCard(
  id: json['id'] as String,
  deck: $enumDecode(_$DeckEnumMap, json['deck']),
  french: json['french'] as String,
  english: json['english'] as String,
  audio: json['audio'] as String?,
  note: json['note'] as String?,
  srs: json['srs'] == null
      ? const SrsState()
      : SrsState.fromJson(json['srs'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VocabCardToJson(_VocabCard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deck': _$DeckEnumMap[instance.deck]!,
      'french': instance.french,
      'english': instance.english,
      'audio': ?instance.audio,
      'note': ?instance.note,
      'srs': instance.srs.toJson(),
    };

const _$DeckEnumMap = {
  Deck.lesson: 'lesson',
  Deck.core1000: 'core1000',
  Deck.slang: 'slang',
  Deck.mistakes: 'mistakes',
};

_SrsState _$SrsStateFromJson(Map<String, dynamic> json) => _SrsState(
  ease: (json['ease'] as num?)?.toDouble() ?? 2.5,
  intervalDays: (json['intervalDays'] as num?)?.toInt() ?? 0,
  repetitions: (json['repetitions'] as num?)?.toInt() ?? 0,
  due: json['due'] == null ? null : DateTime.parse(json['due'] as String),
);

Map<String, dynamic> _$SrsStateToJson(_SrsState instance) => <String, dynamic>{
  'ease': instance.ease,
  'intervalDays': instance.intervalDays,
  'repetitions': instance.repetitions,
  'due': ?instance.due?.toIso8601String(),
};
