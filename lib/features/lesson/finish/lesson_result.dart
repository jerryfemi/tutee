import '../../../data/models/models.dart';
import '../../../domain/streak.dart';

/// What there is to show once a lesson is finished.
class LessonResult {
  const LessonResult({
    required this.lesson,
    required this.score,
    required this.minutes,
    required this.isNew,
    required this.streak,
  });

  /// [before] is the learner's progress without this lesson.
  factory LessonResult.of(
    Lesson lesson,
    LessonRun run, {
    required UserProgress before,
    required DateTime now,
  }) => LessonResult(
    lesson: lesson,
    score: run.score(lesson),
    minutes: run.minutes,
    isNew: !before.completedLessonIds.contains(lesson.id),
    streak: StreakDay.after(
      before,
      before.finishLesson(lesson.id, run, now: now),
      now: now,
    ),
  );

  final Lesson lesson;

  /// Percent right first time. Null when nothing was scored.
  final int? score;
  final int minutes;

  /// False when played again: its words are in review already.
  final bool isNew;

  /// Null when the streak was celebrated earlier today.
  final StreakDay? streak;
}
