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

    /// Its parts, to hear one at a time. Empty when it has only one, or too
    /// many to show.
    @Default(<Syllable>[]) List<Syllable> syllables,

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

/// One part of a word as it is said. An s that is only heard before a vowel
/// belongs to the next part: "vou" and "s a" in "vous avez".
@freezed
abstract class Syllable with _$Syllable {
  const Syllable._();

  const factory Syllable({
    /// As in the word, with the letters nobody says in brackets: "vou(s)".
    required String letters,

    /// Its piece of [LessonItem.pronunciation].
    required String guide,

    /// Spelled so that a French voice says it right by itself: "si" for the
    /// "ci" of "merci". What is recorded in [audio].
    required String french,
    String? audio,
  }) = _Syllable;

  factory Syllable.fromJson(Map<String, dynamic> json) =>
      _$SyllableFromJson(json);

  static final _run = RegExp(r'\(([^)]*)\)|[^(]+');

  /// [letters] in pieces that are all said or all silent.
  List<({String text, bool silent})> get runs => [
    for (final run in _run.allMatches(letters))
      (text: run[1] ?? run[0]!, silent: run[1] != null),
  ];

  /// As it is written in the word.
  String get text => runs.map((run) => run.text).join();

  /// Only the letters that are heard.
  String get heard => [
    for (final run in runs)
      if (!run.silent) run.text,
  ].join();
}
