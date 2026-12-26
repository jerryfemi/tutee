import 'json_utils.dart';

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
class VocabCard {
  const VocabCard({
    required this.id,
    required this.deck,
    required this.french,
    required this.english,
    this.audio,
    this.note,
    this.srs = const SrsState(),
  });

  final String id;
  final Deck deck;
  final String french;
  final String english;
  final String? audio;

  /// For slang: the formal equivalent and when it's OK to use.
  final String? note;
  final SrsState srs;

  bool isDue(DateTime now) => srs.due == null || !srs.due!.isAfter(now);

  VocabCard copyWith({SrsState? srs}) => VocabCard(
        id: id,
        deck: deck,
        french: french,
        english: english,
        audio: audio,
        note: note,
        srs: srs ?? this.srs,
      );

  factory VocabCard.fromJson(Json json) => VocabCard(
        id: json['id'] as String,
        deck: parseEnum(Deck.values, json['deck'], Deck.lesson),
        french: json['french'] as String? ?? '',
        english: json['english'] as String? ?? '',
        audio: json['audio'] as String?,
        note: json['note'] as String?,
        srs: json['srs'] is Map
            ? SrsState.fromJson(Json.from(json['srs'] as Map))
            : const SrsState(),
      );

  Json toJson() => {
        'id': id,
        'deck': deck.name,
        'french': french,
        'english': english,
        if (audio != null) 'audio': audio,
        if (note != null) 'note': note,
        'srs': srs.toJson(),
      };
}

/// Scheduling state for one card (SM-2 algorithm, see domain/srs/sm2.dart).
class SrsState {
  const SrsState({
    this.ease = 2.5,
    this.intervalDays = 0,
    this.repetitions = 0,
    this.due,
  });

  /// How easy the card is; starts at 2.5, never below 1.3.
  final double ease;

  /// Days until the next review.
  final int intervalDays;

  /// Correct reviews in a row.
  final int repetitions;

  /// When the card is next due. Null means new (due now).
  final DateTime? due;

  factory SrsState.fromJson(Json json) => SrsState(
        ease: (json['ease'] as num?)?.toDouble() ?? 2.5,
        intervalDays: json['intervalDays'] as int? ?? 0,
        repetitions: json['repetitions'] as int? ?? 0,
        due: json['due'] == null
            ? null
            : DateTime.tryParse(json['due'] as String),
      );

  Json toJson() => {
        'ease': ease,
        'intervalDays': intervalDays,
        'repetitions': repetitions,
        if (due != null) 'due': due!.toIso8601String(),
      };
}
