import '../../data/models/models.dart';
import 'drill_text.dart';

/// Every French line the app says while playing [unit], and the recording its
/// drill names, if any. Right answers and odd ones out name none: the app
/// looks those up by their French.
Iterable<(String, String?)> linesPlayedIn(Unit unit) sync* {
  final items = {for (final item in unit.allItems) item.id: item};
  for (final item in unit.allItems) {
    yield (item.french, item.audio);
    if (item.exampleFrench case final example?) {
      yield (example, item.exampleAudio);
    }
    for (final part in item.syllables) {
      yield (part.french, part.audio);
    }
  }
  for (final lesson in unit.lessons) {
    for (final exercise in lesson.exercises) {
      final sound = drillSound(exercise, items[exercise.itemId]);
      if (sound != null) yield sound;

      if (exercise is RuleCardExercise) {
        for (final point in exercise.points) {
          yield (point.french, null);
        }
      }

      // Every choice can be heard, not only the right one.
      if (exercise is SoundAlikeExercise) {
        for (final option in exercise.options) {
          yield (option.french, option.audio);
        }
      }

      if (exercise is OddOneOutExercise) {
        for (final word in exercise.options) {
          yield (word, null);
        }
      } else if (exercise.isSpoken || exercise.isScored && !exercise.isTapped) {
        final answer = exercise.correctAnswers.firstOrNull;
        if (answer != null && answer != sound?.$1) yield (answer, null);
      }
    }
  }
}
