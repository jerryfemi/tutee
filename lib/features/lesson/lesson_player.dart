import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../core/widgets/status_view.dart';
import '../../data/models/models.dart';
import '../tour/tour.dart';
import 'drill_player.dart';
import 'finish/lesson_finished.dart';
import 'finish/lesson_result.dart';
import 'pause/first_break.dart';

/// Plays a lesson. The place is saved after every answer, so leaving never
/// loses work.
class LessonPlayer extends HookConsumerWidget {
  const LessonPlayer({
    super.key,
    required this.lesson,
    required this.saved,
    this.onNext,
  });

  final Lesson lesson;

  /// Opens the next lesson. Null when there is none to play.
  final VoidCallback? onNext;

  /// Where the learner stopped last time.
  final LessonRun saved;

  /// The first lesson stops once, after the warm-up and the new words.
  static const _phasesBeforeBreak = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = useRef<LessonResult?>(null);

    final isFirstLesson = useMemoized(
      () =>
          ref.read(progressProvider).value?.completedLessonIds.isEmpty ?? false,
    );

    void takeTour() {
      ref.read(tourProvider.notifier).start();
      context.go('/');
    }

    void save(LessonRun run) {
      if (run.isFinished(lesson)) {
        result.value = LessonResult.of(
          lesson,
          run,
          before: ref.read(progressProvider).value ?? const UserProgress(),
          now: DateTime.now(),
        );
      }
      unawaited(ref.read(progressProvider.notifier).saveLessonRun(lesson, run));
    }

    return DrillPlayer(
      lesson: lesson,
      saved: saved,
      pause: isFirstLesson && !lesson.isSoundStop
          ? (
              isDue: (run) =>
                  run.isBreakAfter(lesson, phases: _phasesBeforeBreak),
              builder: (run, onContinue) => FirstBreak(
                lesson: lesson,
                run: run,
                onContinue: onContinue,
                onTour: takeTour,
              ),
            )
          : null,
      leaving: (
        title: 'Leave the lesson?',
        message: 'Your place is saved. You can pick up right here.',
      ),
      onLeave: () => context.pop(),
      onAnswered: save,
      end: (context) => switch (result.value) {
        final result? => LessonFinished(
          result: result,
          onNext: onNext,
          onDone: () => context.pop(),
        ),
        // Every exercise was done already, as when a lesson got shorter.
        null => SafeArea(
          child: StatusView.empty(
            french: 'Bravo !',
            message: 'Lesson done.',
            actionLabel: 'Back to the unit',
            onAction: () => context.pop(),
          ),
        ),
      },
    );
  }
}
