import 'json_utils.dart';

enum LessonItemType { word, phrase, sentence, grammar, dialogue }

/// One thing the learner meets in a lesson: a word, a phrase, a grammar
/// point or a line of dialogue. Every item can carry its own audio.
class LessonItem {
  const LessonItem({
    required this.id,
    required this.type,
    required this.french,
    required this.english,
    this.audio,
    this.note,
    this.exampleFrench,
    this.exampleEnglish,
    this.speaker,
  });

  final String id;
  final LessonItemType type;
  final String french;
  final String english;

  /// Asset path of the pre-generated MP3, e.g. "assets/audio/a1/u01/bonjour.mp3".
  /// When null (or the file is missing) the app falls back to the browser's TTS.
  final String? audio;

  /// Short explanation in English (usage, register, pronunciation tip).
  final String? note;
  final String? exampleFrench;
  final String? exampleEnglish;

  /// For dialogue lines: who says it, e.g. "Serveur".
  final String? speaker;

  factory LessonItem.fromJson(Json json) => LessonItem(
        id: json['id'] as String,
        type: parseEnum(LessonItemType.values, json['type'], LessonItemType.word),
        french: json['french'] as String? ?? '',
        english: json['english'] as String? ?? '',
        audio: json['audio'] as String?,
        note: json['note'] as String?,
        exampleFrench: json['exampleFrench'] as String?,
        exampleEnglish: json['exampleEnglish'] as String?,
        speaker: json['speaker'] as String?,
      );

  Json toJson() => {
        'id': id,
        'type': type.name,
        'french': french,
        'english': english,
        if (audio != null) 'audio': audio,
        if (note != null) 'note': note,
        if (exampleFrench != null) 'exampleFrench': exampleFrench,
        if (exampleEnglish != null) 'exampleEnglish': exampleEnglish,
        if (speaker != null) 'speaker': speaker,
      };
}
