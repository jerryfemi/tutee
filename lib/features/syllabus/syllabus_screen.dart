import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/async_view.dart';

/// Every level and unit of the course. Units without content yet are greyed out.
class SyllabusScreen extends ConsumerWidget {
  const SyllabusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course')),
      body: AsyncView(
        value: ref.watch(syllabusProvider),
        builder: (syllabus) => ListView(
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
                    ListTile(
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
                ],
              ),
          ],
        ),
      ),
    );
  }
}
