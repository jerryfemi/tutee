import '../../data/models/models.dart';

/// An exercise from a finished lesson, and what it is about.
class PracticeDrill {
  const PracticeDrill(
    this.exercise, {
    this.item,
    this.verbs = const {},
    this.topic,
  });

  final Exercise exercise;

  /// The word or phrase it practises. Null when it has several.
  final LessonItem? item;

  /// The verbs it practises. Empty when any part of it isn't about a verb.
  final Set<String> verbs;

  /// Null when its words are about different things.
  final String? topic;

  bool get isListening =>
      exercise is ListenAndChooseExercise ||
      exercise is DictationExercise ||
      exercise is SoundAlikeExercise;

  /// Where it belongs in a practice: recognise, then write, then say.
  int get stage => switch (exercise) {
    ShadowingExercise() || RepeatAfterMeExercise() => 2,
    _ when exercise.isSpoken => 3,
    MatchExercise() || SpeedRoundExercise() => 0,
    FillGapExercise() || FixTheMistakeExercise() => 1,
    _ when exercise.isTapped => 0,
    _ => 1,
  };
}

/// Finds what a drill is about, from the words of the whole course.
class DrillLabels {
  DrillLabels(Iterable<Unit> units) {
    for (final unit in units) {
      for (final lesson in unit.lessons) {
        for (final item in lesson.items) {
          _byId[item.id] = item;
          _byFrench[normaliseAnswer(item.french)] = item;
          if (lesson.topic case final topic?) _topics[item.id] = topic;
        }
      }
    }
  }

  final _byId = <String, LessonItem>{};
  final _byFrench = <String, LessonItem>{};
  final _topics = <String, String>{};

  PracticeDrill label(Exercise exercise) {
    final item = _byId[exercise.itemId];
    // Matching and Word flash go by the words in their pairs.
    final about = switch (exercise) {
      _ when item != null => [item],
      MatchExercise(:final pairs) || SpeedRoundExercise(:final pairs) => [
        for (final pair in pairs.entries) _inPair(pair),
      ],
      _ => const <LessonItem?>[],
    };
    final verbs = {for (final item in about) item?.verb};
    final topics = {for (final item in about) _topics[item?.id]};
    return PracticeDrill(
      exercise,
      item: item,
      verbs: verbs.contains(null) ? const {} : {...verbs.nonNulls},
      topic: topics.length == 1 ? topics.single : null,
    );
  }

  /// "Je suis" and "I am", or "Je" and "suis".
  LessonItem? _inPair(MapEntry<String, String> pair) =>
      _byFrench[normaliseAnswer(pair.key)] ??
      _byFrench[normaliseAnswer(pair.value)] ??
      _byFrench[normaliseAnswer('${pair.key} ${pair.value}')];
}
