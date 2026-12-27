import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/focus_ring.dart';
import '../../core/widgets/status_view.dart';

/// A unit's goals, its lessons, and the role-play at the end.
class UnitScreen extends ConsumerWidget {
  const UnitScreen({super.key, required this.unitId});

  final String unitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final done = ref.watch(progressProvider).value?.completedLessonIds ?? <String>{};

    return Scaffold(
      appBar: AppBar(title: const Text('Unit')),
      body: AsyncView(
        value: ref.watch(unitProvider(unitId)),
        onRetry: () => ref.invalidate(unitProvider(unitId)),
        empty: (unit) => unit.lessons.isEmpty
            ? const StatusView.empty(
                french: 'Bientôt !',
                message: 'This unit is still being written.',
              )
            : null,
        builder: (unit) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('${unit.level.code} · Unit ${unit.number}',
                style: Theme.of(context).textTheme.labelLarge),
            Text(unit.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            for (final goal in unit.goals)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text('• $goal'),
              ),
            const SizedBox(height: 16),
            for (final lesson in unit.lessons)
              Card(
                child: FocusRing(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: ListTile(
                    leading: done.contains(lesson.id)
                        ? const AppIcon(
                            AppIcons.done,
                            color: AppColors.successStrong,
                            semanticLabel: 'Done',
                          )
                        : const AppIcon(AppIcons.playCircle),
                    title: Text(lesson.title),
                    subtitle: Text('${lesson.items.length} items · '
                        '${lesson.exercises.length} exercises'),
                    onTap: () =>
                        context.push('/unit/$unitId/lesson/${lesson.id}'),
                  ),
                ),
              ),
            if (unit.roleplay != null)
              Card(
                child: FocusRing(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: ListTile(
                    leading: const AppIcon(AppIcons.mic),
                    title: Text('Role-play: ${unit.roleplay!.title}'),
                    subtitle: Text(unit.roleplay!.learnerGoal),
                    onTap: () => context.push('/unit/$unitId/tutor'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
