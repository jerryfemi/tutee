import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/focus_ring.dart';

/// Every level and unit of the course. Units without content yet are greyed out.
class SyllabusScreen extends ConsumerWidget {
  const SyllabusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course')),
      body: AsyncView(
        value: ref.watch(syllabusProvider),
        onRetry: () => ref.invalidate(syllabusProvider),
        builder: (syllabus) => ListView(
          // Room for the focus ring beside the rows.
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
          children: [
            for (final level in syllabus.levels)
              ExpansionTile(
                initiallyExpanded: level == syllabus.levels.first,
                title: Text('${level.level.code} · ${level.level.title}'),
                subtitle: Text(
                  '${level.description}\n~${level.estimatedHours} hours in total',
                ),
                children: [
                  for (final unit in level.units)
                    FocusRing(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: ListTile(
                        enabled: unit.isAvailable,
                        leading: CircleAvatar(
                          child: unit.isCapstone
                              ? const AppIcon(AppIcons.star)
                              : Text('${unit.number}'),
                        ),
                        title: Text(unit.title),
                        subtitle: Text(unit.focus),
                        trailing: unit.isAvailable
                            ? const AppIcon(AppIcons.chevron)
                            : const Text('Soon'),
                        onTap: () => context.push('/unit/${unit.id}'),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
