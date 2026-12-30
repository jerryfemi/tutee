import '../../data/models/models.dart';
import 'course_map.dart';
import 'lesson_name.dart';
import 'lesson_time.dart';

/// The one lesson to do next, and how far the learner got in it.
class NextLesson {
  const NextLesson({
    required this.unit,
    required this.lesson,
    this.run = const LessonRun(),
  });

  /// The first lesson of [units] that isn't finished. Lessons still being
  /// written don't count, nor sound stops the learner has gone past. Null when
  /// everything is done.
  static NextLesson? find(Iterable<Unit> units, UserProgress progress) {
    for (final unit in units) {
      for (final lesson in unit.lessons) {
        if (lesson.exercises.isEmpty) continue;
        if (progress.completedLessonIds.contains(lesson.id)) continue;
        if (unit.isSkipped(lesson, progress)) continue;
        return NextLesson(
          unit: unit,
          lesson: lesson,
          run: progress.lessonRuns[lesson.id] ?? const LessonRun(),
        );
      }
    }
    return null;
  }

  final Unit unit;
  final Lesson lesson;
  final LessonRun run;

  bool get isStarted => progress > 0;
  double get progress => run.progress(lesson);
  int get minutesLeft => lesson.minutesLeft(run);

  /// "lesson 2" or "the sound stop".
  String get name => unit.nameOf(lesson);

  /// Where the router opens it.
  String get path => '/unit/${unit.id}/lesson/${lesson.id}';
}
