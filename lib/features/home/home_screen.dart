import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/motion/flight_area.dart';
import '../../domain/today_plan.dart';
import '../practice/open_practice.dart';
import '../streak/streak_pill.dart';
import '../streak/streak_sheet.dart';
import '../tour/tour.dart';
import 'continue_card.dart';
import 'home_data.dart';
import 'home_greeting.dart';
import 'plan_row.dart';
import 'side_cards.dart';

/// Where the app opens: one Continue button, today's plan and how it is
/// going.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: AsyncView(
        value: ref.watch(homeDataProvider),
        onRetry: () => reloadCourse(ref),
        builder: (home) {
          final next = home.next;
          final learn = next == null ? null : () => context.push(next.path);

          // The flame flies from today's plan into the streak.
          return FlightArea(
            child: AppPage(
              header: HomeGreeting(
                isFirstDay: home.isFirstDay,
                hasLesson: next != null,
                name: home.progress.plan?.name,
                minutesLeft: home.progress.minutesLeftOn(home.now),
                streak: StreakPill(
                  days: home.progress.streakOn(home.now),
                  onPressed: () => showStreakSheet(
                    context,
                    progress: home.progress,
                    now: home.now,
                    onContinue: learn,
                  ),
                ),
              ),
              main: [
                if (next != null)
                  ContinueCard(
                    key: ref.watch(lessonCardAnchorProvider),
                    next: next,
                    onPressed: learn!,
                  )
                else
                  AllDoneCard(onReview: () => context.go('/practice')),
                const SizedBox(height: AppSpace.lg),
                Text("Today's plan", style: AppText.heading3),
                for (final step in home.plan) ...[
                  const SizedBox(height: AppSpace.md),
                  PlanRow(
                    step,
                    key: ValueKey(step.task),
                    day: home.now,
                    onTap: switch (step) {
                      PlanStep(task: PlanTask.review) => () => context.push(
                        '/review',
                      ),
                      PlanStep(:final theme?) => () => openPractice(
                        context,
                        home.practice,
                        theme,
                      ),
                      _ => learn,
                    },
                  ),
                ],
              ],
              side: [
                WeekCard(progress: home.progress, now: home.now),
                WordsCard(words: home.words, waiting: home.wordsWaiting),
              ],
            ),
          );
        },
      ),
    );
  }
}
