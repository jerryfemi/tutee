import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/course_providers.dart';
import '../../app/now_provider.dart';
import '../../app/practice_providers.dart';
import '../../app/providers.dart';
import '../../data/models/models.dart';
import '../../domain/course/next_lesson.dart';
import '../../domain/practice/practice_book.dart';
import '../../domain/srs/due_cards.dart';
import '../../domain/today_plan.dart';

part 'home_data.g.dart';

/// Everything Home shows, loaded together so it appears in one go.
class HomeData {
  const HomeData({
    required this.progress,
    required this.next,
    required this.plan,
    required this.words,
    required this.wordsWaiting,
    required this.practice,
    required this.now,
  });

  final UserProgress progress;

  /// Null when every written lesson is done.
  final NextLesson? next;
  final List<PlanStep> plan;

  /// Words met in finished lessons, and how many of them to review now.
  final int words;
  final int wordsWaiting;
  final PracticeBook practice;
  final DateTime now;

  /// Nothing done yet, not even part of a lesson.
  bool get isFirstDay =>
      progress.completedLessonIds.isEmpty && !(next?.isStarted ?? false);
}

@riverpod
Future<HomeData> homeData(Ref ref) async {
  final progress = ref.watch(progressProvider.future);
  final cards = ref.watch(cardsProvider.future);
  final next = ref.watch(nextLessonProvider.future);
  final practice = ref.watch(practiceBookProvider.future);
  final now = ref.watch(nowProvider);
  return HomeData(
    progress: await progress,
    next: await next,
    plan: todayPlan(
      progress: await progress,
      cards: await cards,
      practice: await practice,
      now: now,
    ),
    words: (await cards).length,
    wordsWaiting: dueCards(await cards, now).length,
    practice: await practice,
    now: now,
  );
}
