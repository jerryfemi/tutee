import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/now_provider.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/not_yet_sheet.dart';
import '../../domain/course/course_map.dart';
import '../streak/streak_pill.dart';
import '../streak/streak_sheet.dart';
import 'here_card.dart';
import 'road_map.dart';

/// Every level from A1 to C2, and how far the learner has come.
class RoadScreen extends ConsumerWidget {
  const RoadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = ref.watch(nextLessonProvider).value;
    final now = ref.watch(nowProvider);
    final unlocked = ref.watch(unlockAllProvider);

    return Scaffold(
      backgroundColor: AppColors.primarySoft,
      body: AsyncView(
        value: ref.watch(courseMapProvider),
        onRetry: () => reloadCourse(ref),
        builder: (course) {
          final progress = course.progress;
          final here = course.current;

          void look(LevelProgress level) =>
              context.push('/road/${level.code.code.toLowerCase()}');

          void open(LevelProgress level) {
            if (unlocked || level.state != CourseState.later) {
              return look(level);
            }
            final before = course.levels[course.levels.indexOf(level) - 1];
            final units = course.unitsBefore(level);
            showNotYetSheet(
              context,
              message: level.isAvailable
                  ? '${level.code.code} opens after ${before.code.code}. '
                        'You have $units ${units == 1 ? 'unit' : 'units'} to go.'
                  : 'Pompon is still recording ${level.code.code}. '
                        'You can look inside already.',
              continueLabel: 'Continue ${here.code.code}',
              onContinue: () =>
                  next == null ? look(here) : context.push(next.path),
              lookLabel: 'Look inside ${level.code.code}',
              onLook: () => look(level),
            );
          }

          final place = here.now == null
              ? 'You made it to the end'
              : '${here.code.code} · Unit ${here.now!.summary.number} '
                    'of ${here.units.length}';

          final size = ScreenSize.of(context);
          final learn = next == null ? null : () => context.push(next.path);

          return AppPage(
            edgeToEdge: true,
            // The road scrolls to the learner's level as it opens.
            headerStays: true,
            header: _Title(
              place: switch (progress.plan?.goal) {
                final goal? => '$place · Goal: ${goal.code}',
                null => place,
              },
              streak: StreakPill(
                days: progress.streakOn(now),
                onPressed: () => showStreakSheet(
                  context,
                  progress: progress,
                  now: now,
                  onContinue: learn,
                ),
              ),
            ),
            main: [
              RoadMap(
                // Walks again after each lesson, while this stays open.
                key: ValueKey(course.position),
                course: course,
                from: progress.lastRoadPlace,
                onArrived: () =>
                    ref.read(progressProvider.notifier).sawRoad(course.position),
                onLevel: open,
              ),
              if (size != ScreenSize.phone)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    size.gutter,
                    AppSpace.xxl,
                    size.gutter,
                    0,
                  ),
                  child: HereCard(
                    level: here,
                    onLook: () => look(here),
                    onContinue: learn,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({required this.place, required this.streak});

  final String place;
  final Widget streak;

  @override
  Widget build(BuildContext context) {
    final gutter = ScreenSize.of(context).gutter;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          gutter,
          gutter,
          gutter,
          0,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Road to C2', style: AppText.heading2),
                  Text(
                    place,
                    style: AppText.caption.copyWith(color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpace.sm),
            streak,
          ],
        ),
      ),
    );
  }
}
