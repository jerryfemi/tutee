import 'package:freezed_annotation/freezed_annotation.dart';

part 'vocab_card.freezed.dart';
part 'vocab_card.g.dart';

/// Which deck a review card belongs to.
enum Deck {
  /// Words and phrases from lessons the learner has completed.
  lesson,

  /// The most common 1,000 French words.
  core1000,

  /// Everyday slang and informal expressions (from A2).
  slang,

  /// Mistakes saved from live tutor sessions.
  mistakes,
}

/// A spaced-repetition flashcard.
@freezed
abstract class VocabCard with _$VocabCard {
  const VocabCard._();

  const factory VocabCard({
    required String id,
    required Deck deck,
    required String french,
    required String english,
    String? audio,

    /// For slang: the formal equivalent and when it's OK to use.
    String? note,
    @Default(SrsState()) SrsState srs,
  }) = _VocabCard;

  factory VocabCard.fromJson(Map<String, dynamic> json) =>
      _$VocabCardFromJson(json);

  bool isDue(DateTime now) {
    final due = srs.due;
    return due == null || !due.isAfter(now);
  }
}

/// Scheduling state for one card (SM-2 algorithm, see domain/srs/sm2.dart).
@freezed
abstract class SrsState with _$SrsState {
  const factory SrsState({
    /// How easy the card is; starts at 2.5, never below 1.3.
    @Default(2.5) double ease,

    /// Days until the next review.
    @Default(0) int intervalDays,

    /// Correct reviews in a row.
    @Default(0) int repetitions,

    /// When the card is next due. Null means new (due now).
    DateTime? due,
  }) = _SrsState;

  factory SrsState.fromJson(Map<String, dynamic> json) =>
      _$SrsStateFromJson(json);
}
