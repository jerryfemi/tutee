import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/page_header.dart';
import '../../core/widgets/phone_page.dart';
import '../../data/models/models.dart';
import '../../domain/course/course_map.dart';
import 'can_do_list.dart';
import 'level_chips.dart';
import 'level_hero.dart';
import 'unit_row.dart';

/// One level up close: what it is for, and its units.
class LevelScreen extends ConsumerWidget {
  const LevelScreen({super.key, required this.level});

  final CefrLevel level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = ref.watch(nextLessonProvider).value;

    return Scaffold(
      body: AsyncView(
        value: ref.watch(courseMapProvider),
        onRetry: () => ref.invalidate(courseMapProvider),
        builder: (course) {
          final shown = course.level(level);
          final index = course.levels.indexOf(shown);

          return PhonePage(
            children: [
              const PageHeader('Your levels'),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpace.phoneGutter,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LevelChips(
                      levels: course.levels,
                      selected: shown,
                      onSelected: (level) => context.replace(
                        '/road/${level.code.code.toLowerCase()}',
                      ),
                    ),
                    const SizedBox(height: AppSpace.lg),
                    LevelHero(
                      level: shown,
                      opensAfter: index == 0 ? null : course.levels[index - 1],
                      onContinue: next?.unit.level == level
                          ? () => context.push(next!.path)
                          : null,
                    ),
                    const SizedBox(height: AppSpace.phoneGutter),
                    Text(
                      switch (shown.state) {
                        CourseState.done => 'Now you can',
                        CourseState.now => 'By the end you can',
                        CourseState.later => "You'll learn to",
                      },
                      style: AppText.heading3,
                    ),
                    const SizedBox(height: AppSpace.sm),
                    CanDoList(level: shown),
                    const SizedBox(height: AppSpace.phoneGutter),
                    Text('Units', style: AppText.heading3),
                    for (final unit in shown.units) ...[
                      const SizedBox(height: AppSpace.sm),
                      UnitRow(
                        unit: unit,
                        levelIsOpen: shown.state != CourseState.later,
                        onTap: () => context.push('/unit/${unit.summary.id}'),
                      ),
                    ],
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
