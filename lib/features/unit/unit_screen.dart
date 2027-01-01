import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/not_yet_sheet.dart';
import '../../core/widgets/page_header.dart';
import '../../core/widgets/pinned_page.dart';
import '../../core/widgets/status_view.dart';
import '../../core/widgets/tag.dart';
import '../../data/models/models.dart';
import '../../domain/course/course_map.dart';
import '../../domain/course/lesson_name.dart';
import '../../domain/course/next_lesson.dart';
import 'lesson_rows.dart';
import 'unit_intro.dart';

/// A unit's lessons in order, and the role-play at the end.
class UnitScreen extends ConsumerWidget {
  const UnitScreen({super.key, required this.unitId});

  final String unitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A link can lead to a unit that the road keeps closed.
    final isOpen = ref.watch(unitIsOpenProvider(unitId)).value ?? true;

    final unlocked = ref.watch(unlockAllProvider);

    return Scaffold(
      body: AsyncView(
        value: ref.watch(unitProvider(unitId)),
        onRetry: () => ref.invalidate(unitProvider(unitId)),
        empty: (unit) => unit.lessons.isEmpty || !isOpen
            ? const StatusView.empty(
                french: 'Bientôt !',
                message: "Pompon is still working on this unit.",
              )
            : null,
        builder: (unit) => AsyncView(
          value: ref.watch(progressProvider),
          onRetry: () => ref.invalidate(progressProvider),
          builder: (progress) => PinnedPage(
            tint: AppColors.primarySoft,
            header: PageHeader(
              'Unit ${unit.number}',
              trailing: Tag(unit.level.code),
              gutter: ScreenSize.of(context).gutter,
            ),
            pinned: UnitIntro(
              unit: unit,
              lessonsDone: unit.lessonsDoneIn(progress),
            ),
            children: [
              _Lessons(unit: unit, progress: progress, unlocked: unlocked),
            ],
          ),
        ),
      ),
    );
  }
}

class _Lessons extends StatelessWidget {
  const _Lessons({
    required this.unit,
    required this.progress,
    required this.unlocked,
  });

  final Unit unit;
  final UserProgress progress;

  /// Opens every written lesson, in a test build.
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final now = NextLesson.find([unit], progress);
    void open(Lesson lesson) =>
        context.push('/unit/${unit.id}/lesson/${lesson.id}');

    Widget row(Lesson lesson) => switch (lesson) {
      _ when progress.completedLessonIds.contains(lesson.id) => DoneLessonRow(
        lesson: lesson,
        onTap: () => open(lesson),
      ),
      _ when lesson == now?.lesson => CurrentLessonCard(
        lesson: lesson,
        name: unit.titleOf(lesson),
        run: now!.run,
        onPressed: () => open(lesson),
      ),
      _
          when unit.isSkipped(lesson, progress) ||
              (unlocked && lesson.exercises.isNotEmpty) =>
        OpenLessonRow(lesson: lesson, onTap: () => open(lesson)),
      _ => LockedLessonRow(
        lesson: lesson,
        onTap: now == null
            ? null
            : () => showNotYetSheet(
                context,
                message:
                    'Finish “${now.lesson.title}” first. '
                    'Each lesson builds on the one before.',
                continueLabel: 'Go to ${now.name}',
                onContinue: () => open(now.lesson),
              ),
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, lesson) in unit.lessons.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpace.md),
          row(lesson),
        ],
        if (unit.roleplay case final scenario?) ...[
          const SizedBox(height: AppSpace.md),
          RoleplayRow(scenario: scenario),
        ],
      ],
    );
  }
}
