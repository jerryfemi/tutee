import '../data/models/models.dart';
import 'practice/practice_book.dart';
import 'practice/practice_theme.dart';
import 'srs/due_cards.dart';

enum PlanTask { firstWord, startStreak, review, practice, lesson }

/// One thing on today's plan.
class PlanStep {
  const PlanStep(this.task, {this.done = false, this.count = 0, this.theme});

  final PlanTask task;
  final bool done;

  /// Words to review, or the days of the streak a lesson keeps going.
  final int count;

  /// What to practise, for [PlanTask.practice].
  final PracticeTheme? theme;
}

/// What to do today. A first day has no words to review yet.
List<PlanStep> todayPlan({
  required UserProgress progress,
  required List<VocabCard> cards,
  required DateTime now,
  PracticeBook? practice,
}) {
  if (progress.completedLessonIds.isEmpty) {
    return const [PlanStep(PlanTask.firstWord), PlanStep(PlanTask.startStreak)];
  }
  final due = dueCards(cards, now).length;
  return [
    if (cards.isNotEmpty) PlanStep(PlanTask.review, done: due == 0, count: due),
    if (practice case PracticeBook(:final pick?, :final pickIsDone))
      PlanStep(PlanTask.practice, done: pickIsDone, theme: pick),
    PlanStep(
      PlanTask.lesson,
      done: progress.finishedLessonOn(now),
      count: progress.streakOn(now),
    ),
  ];
}
