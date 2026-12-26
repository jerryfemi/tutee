import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../core/widgets/async_view.dart';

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
                child: ListTile(
                  leading: Icon(done.contains(lesson.id)
                      ? Icons.check_circle
                      : Icons.circle_outlined),
                  title: Text(lesson.title),
                  subtitle: Text('${lesson.items.length} items · '
                      '${lesson.exercises.length} exercises'),
                  onTap: () =>
                      context.push('/unit/$unitId/lesson/${lesson.id}'),
                ),
              ),
            if (unit.roleplay != null)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.mic_rounded),
                  title: Text('Role-play: ${unit.roleplay!.title}'),
                  subtitle: Text(unit.roleplay!.learnerGoal),
                  onTap: () => context.push('/unit/$unitId/tutor'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
