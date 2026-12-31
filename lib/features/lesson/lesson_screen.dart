import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/providers.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/status_view.dart';
import '../../data/models/models.dart';
import '../waiting/unit_audio_gate.dart';
import 'intro/lesson_intro.dart';
import 'lesson_player.dart';

/// Loads a lesson and the learner's place in it, then plays it.
class LessonScreen extends ConsumerWidget {
  const LessonScreen({super.key, required this.unitId, required this.lessonId});

  final String unitId;
  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A link can lead to a unit that the road keeps closed.
    final isOpen = ref.watch(unitIsOpenProvider(unitId)).value ?? true;

    return Scaffold(
      // The player colours the whole screen, so it handles safe areas itself.
      body: AsyncView(
        value: ref.watch(unitProvider(unitId)),
        onRetry: () => ref.invalidate(unitProvider(unitId)),
        builder: (unit) {
          final lesson = unit.lessons
              .where((l) => l.id == lessonId)
              .firstOrNull;
          if (lesson == null || lesson.exercises.isEmpty || !isOpen) {
            return StatusView.empty(
              french: 'Bientôt !',
              message: 'Pompon is still working on this lesson.',
              actionLabel: 'Back to the unit',
              onAction: () => context.pop(),
            );
          }
          final next = unit.lessons
              .skip(unit.lessons.indexOf(lesson) + 1)
              .where((l) => l.exercises.isNotEmpty)
              .firstOrNull;
          return UnitAudioGate(
            unitId: unitId,
            child: AsyncView(
              value: ref.watch(progressProvider),
              onRetry: () => ref.invalidate(progressProvider),
              builder: (progress) => _IntroThenLesson(
                key: ValueKey(lessonId),
                unit: unit,
                lesson: lesson,
                saved: progress.lessonRuns[lessonId] ?? const LessonRun(),
                onNext: next == null
                    ? null
                    : () => context.pushReplacement(
                        '/unit/$unitId/lesson/${next.id}',
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A lesson that was started before goes on without its intro.
class _IntroThenLesson extends HookWidget {
  const _IntroThenLesson({
    super.key,
    required this.unit,
    required this.lesson,
    required this.saved,
    required this.onNext,
  });

  final Unit unit;
  final Lesson lesson;
  final LessonRun saved;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final started = useState(saved != const LessonRun());
    return started.value
        ? LessonPlayer(lesson: lesson, saved: saved, onNext: onNext)
        : LessonIntro(
            unit: unit,
            lesson: lesson,
            onStart: () => started.value = true,
          );
  }
}
