import '../data/models/models.dart';
import 'srs/due_cards.dart';

enum PlanTask { firstWord, startStreak, review, lesson }

/// One thing on today's plan.
class PlanStep {
  const PlanStep(this.task, {this.done = false, this.count = 0});

  final PlanTask task;
  final bool done;

  /// Words to review, or the days of the streak a lesson keeps going.
  final int count;
}

/// What to do today. A first day has no words to review yet.
List<PlanStep> todayPlan({
  required UserProgress progress,
  required List<VocabCard> cards,
  required DateTime now,
}) {
  if (progress.completedLessonIds.isEmpty) {
    return const [PlanStep(PlanTask.firstWord), PlanStep(PlanTask.startStreak)];
  }
  final due = dueCards(cards, now).length;
  return [
    if (cards.isNotEmpty) PlanStep(PlanTask.review, done: due == 0, count: due),
    PlanStep(
      PlanTask.lesson,
      done: progress.finishedLessonOn(now),
      count: progress.streakOn(now),
    ),
  ];
}
