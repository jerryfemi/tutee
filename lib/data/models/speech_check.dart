import 'package:freezed_annotation/freezed_annotation.dart';

part 'speech_check.freezed.dart';

/// How each word of a spoken line went.
@freezed
abstract class SpeechCheck with _$SpeechCheck {
  const factory SpeechCheck(List<CheckedWord> words) = _SpeechCheck;

  const SpeechCheck._();

  /// The words to say again.
  List<String> get unclear => [
    for (final word in words)
      if (!word.isClear) word.text,
  ];

  bool get isClear => unclear.isEmpty;
}

@freezed
abstract class CheckedWord with _$CheckedWord {
  const factory CheckedWord(String text, {required bool isClear}) =
      _CheckedWord;
}
