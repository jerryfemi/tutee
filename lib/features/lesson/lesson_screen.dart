import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/speaker_button.dart';
import '../../core/widgets/status_view.dart';
import '../../data/models/models.dart';

/// Step 1-2 of the lesson loop: hear and understand each item.
/// The exercise player (steps 3-4) is the next thing to build: see docs/PLAN.md.
class LessonScreen extends ConsumerWidget {
  const LessonScreen({super.key, required this.unitId, required this.lessonId});

  final String unitId;
  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lesson')),
      body: AsyncView(
        value: ref.watch(unitProvider(unitId)),
        onRetry: () => ref.invalidate(unitProvider(unitId)),
        empty: (unit) => unit.lessons.isEmpty
            ? const StatusView.empty(
                french: 'Bientôt !',
                message: 'This lesson is still being written.',
              )
            : null,
        builder: (unit) {
          final lesson = unit.lessons.firstWhere(
            (l) => l.id == lessonId,
            orElse: () => unit.lessons.first,
          );
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(lesson.title,
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              for (final item in lesson.items) _ItemCard(item: item),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () async {
                  await ref
                      .read(progressProvider.notifier)
                      .completeLesson(lesson.id);
                  if (context.mounted) context.pop();
                },
                child: Text(lesson.exercises.isEmpty
                    ? 'Mark as done'
                    : 'Done (exercises coming soon)'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({required this.item});

  final LessonItem item;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (item.speaker != null)
                    Text(item.speaker!, style: text.labelMedium),
                  Text(item.french, style: text.titleLarge),
                  Text(item.english, style: text.bodyMedium),
                  if (item.note != null) ...[
                    const SizedBox(height: 6),
                    Text(item.note!, style: text.bodySmall),
                  ],
                  if (item.exampleFrench != null) ...[
                    const SizedBox(height: 6),
                    Text('${item.exampleFrench} — ${item.exampleEnglish ?? ''}',
                        style: text.bodySmall
                            ?.copyWith(fontStyle: FontStyle.italic)),
                  ],
                ],
              ),
            ),
            if (item.type != LessonItemType.grammar)
              SpeakerButton(french: item.french, assetPath: item.audio),
          ],
        ),
      ),
    );
  }
}
