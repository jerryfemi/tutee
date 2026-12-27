import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/status_view.dart';
import '../../data/models/models.dart';
import 'lesson_player.dart';

/// Loads a lesson and the learner's place in it, then plays it.
class LessonScreen extends ConsumerWidget {
  const LessonScreen({super.key, required this.unitId, required this.lessonId});

  final String unitId;
  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      // The player colours the whole screen, so it handles safe areas itself.
      body: AsyncView(
        value: ref.watch(unitProvider(unitId)),
        onRetry: () => ref.invalidate(unitProvider(unitId)),
        builder: (unit) {
          final lesson = unit.lessons
              .where((l) => l.id == lessonId)
              .firstOrNull;
          if (lesson == null || lesson.exercises.isEmpty) {
            return StatusView.empty(
              french: 'Bientôt !',
              message: 'This lesson is still being written.',
              actionLabel: 'Back to the unit',
              onAction: () => context.pop(),
            );
          }
          final next = unit.lessons
              .skip(unit.lessons.indexOf(lesson) + 1)
              .where((l) => l.exercises.isNotEmpty)
              .firstOrNull;
          return AsyncView(
            value: ref.watch(progressProvider),
            onRetry: () => ref.invalidate(progressProvider),
            builder: (progress) => LessonPlayer(
              key: ValueKey(lessonId),
              lesson: lesson,
              saved: progress.lessonRuns[lessonId] ?? const LessonRun(),
              onNext: next == null
                  ? null
                  : () => context.pushReplacement(
                      '/unit/$unitId/lesson/${next.id}',
                    ),
            ),
          );
        },
      ),
    );
  }
}
