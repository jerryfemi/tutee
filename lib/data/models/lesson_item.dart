import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_item.freezed.dart';
part 'lesson_item.g.dart';

enum LessonItemType { word, phrase, sentence, grammar, dialogue }

/// One thing the learner meets in a lesson: a word, a phrase, a grammar
/// point or a line of dialogue. Every item can carry its own audio.
@freezed
abstract class LessonItem with _$LessonItem {
  const factory LessonItem({
    required String id,
    required LessonItemType type,
    required String french,
    required String english,

    /// How it sounds to an English reader, with the stressed part in capitals,
    /// e.g. "bon-ZHOOR". A rough guide: the audio is the real model.
    String? pronunciation,

    /// Asset path of the pre-generated MP3, e.g. "assets/audio/a1/u01/bonjour.mp3".
    /// When null (or the file is missing) the app falls back to a TTS voice.
    String? audio,

    /// Short explanation in English (usage, register, pronunciation tip).
    String? note,
    String? exampleFrench,

    /// Asset path of Pompon saying [exampleFrench], like [audio].
    String? exampleAudio,
    String? exampleEnglish,

    /// The verb it is a form of or built around, as in the dictionary, e.g.
    /// "être" for "Je suis". Its drills are then part of practising verbs.
    String? verb,

    /// For dialogue lines: who says it, e.g. "Serveur".
    String? speaker,
  }) = _LessonItem;

  factory LessonItem.fromJson(Map<String, dynamic> json) =>
      _$LessonItemFromJson(json);
}
