import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/theme.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/phone_page.dart';
import '../../core/widgets/text_link.dart';
import '../../domain/today_plan.dart';
import '../streak/streak_pill.dart';
import '../streak/streak_sheet.dart';
import 'continue_card.dart';
import 'home_data.dart';
import 'home_greeting.dart';
import 'plan_row.dart';

/// Where the app opens: one Continue button, today's plan and the streak.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: AsyncView(
        value: ref.watch(homeDataProvider),
        onRetry: () => ref.invalidate(homeDataProvider),
        builder: (home) {
          final next = home.next;
          final learn = next == null ? null : () => context.push(next.path);
          void review() => context.push('/review');

          return PhonePage(
            children: [
              HomeGreeting(
                isFirstDay: home.isFirstDay,
                hasLesson: next != null,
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
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.phoneGutter,
                  AppSpace.lg,
                  AppSpace.phoneGutter,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (next != null)
                      ContinueCard(next: next, onPressed: learn!)
                    else
                      AllDoneCard(onReview: review),
                    const SizedBox(height: AppSpace.lg),
                    Text("Today's plan", style: AppText.heading3),
                    for (final step in home.plan) ...[
                      const SizedBox(height: AppSpace.md),
                      PlanRow(
                        step,
                        onTap: step.task == PlanTask.review ? review : learn,
                      ),
                    ],
                    // Until the tab bar (step 4.1) leads there.
                    const SizedBox(height: AppSpace.md),
                    TextLink(
                      'See the whole road to C2',
                      onPressed: () => context.push('/syllabus'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
