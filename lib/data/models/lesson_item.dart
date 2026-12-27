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

    /// Asset path of the pre-generated MP3, e.g. "assets/audio/a1/u01/bonjour.mp3".
    /// When null (or the file is missing) the app falls back to a TTS voice.
    String? audio,

    /// Short explanation in English (usage, register, pronunciation tip).
    String? note,
    String? exampleFrench,
    String? exampleEnglish,

    /// For dialogue lines: who says it, e.g. "Serveur".
    String? speaker,
  }) = _LessonItem;

  factory LessonItem.fromJson(Map<String, dynamic> json) =>
      _$LessonItemFromJson(json);
}
