import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/feedback_panel.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/status_view.dart';
import '../../data/models/models.dart';
import 'stand_in_drill.dart';

/// Plays a lesson one exercise at a time: answer, feedback, next. The place is
/// saved after every answer, so leaving never loses work.
class LessonPlayer extends HookConsumerWidget {
  const LessonPlayer({super.key, required this.lesson, required this.saved});

  final Lesson lesson;

  /// Where the learner stopped last time.
  final LessonRun saved;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final run = useState(saved);
    // Stays on screen with its feedback until Next, though the run has moved on.
    final shown = useState(saved.next(lesson));
    final grade = useState<AnswerGrade?>(null);
    final turn = useState(0);
    final timer = useMemoized(() => Stopwatch()..start(), [turn.value]);

    void next() {
      shown.value = run.value.next(lesson);
      grade.value = null;
      turn.value++;
    }

    void record(Exercise exercise, AnswerGrade result) {
      run.value = run.value
          .answer(exercise.id, result, took: timer.elapsed);
      unawaited(ref
          .read(progressProvider.notifier)
          .saveLessonRun(lesson, run.value));
    }

    Future<void> leave() async {
      final sure = await showConfirmDialog(
        context,
        title: 'Leave the lesson?',
        message: 'Your place is saved.',
        stayLabel: 'Keep going',
        confirmLabel: 'Leave',
      );
      if (sure && context.mounted) context.pop();
    }

    final exercise = shown.value;
    if (exercise == null) {
      return StatusView.empty(
        french: 'Bravo !',
        message: 'Lesson done.',
        actionLabel: 'Back to the unit',
        onAction: () => context.pop(),
      );
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) leave();
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.phoneWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpace.phoneGutter),
                child: Row(
                  children: [
                    SquishyIconButton(
                      icon: AppIcons.close,
                      label: 'Leave the lesson',
                      size: AppSpace.minTouch,
                      onPressed: leave,
                    ),
                    const SizedBox(width: AppSpace.lg),
                    Expanded(
                      child: LessonProgressBar(run.value.progress(lesson)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  // A fresh drill each turn, even when the same one returns.
                  key: ValueKey(turn.value),
                  padding: const EdgeInsets.all(AppSpace.phoneGutter),
                  child: StandInDrill(
                    exercise: exercise,
                    item: lesson.items
                        .where((item) => item.id == exercise.itemId)
                        .firstOrNull,
                    onAnswer: exercise.isCard || grade.value != null
                        ? null
                        : (result) {
                            grade.value = result;
                            record(exercise, result);
                          },
                  ),
                ),
              ),
              if (exercise.isCard || grade.value != null)
                Padding(
                  padding: const EdgeInsets.all(AppSpace.phoneGutter),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (grade.value case final result?) ...[
                        FeedbackPanel(
                          grade: result,
                          answer: exercise.correctAnswers.firstOrNull,
                          why: _why(exercise),
                        ),
                        const SizedBox(height: AppSpace.lg),
                      ],
                      SquishyButton(
                        label: 'Next',
                        onPressed: () {
                          if (exercise.isCard) {
                            record(exercise, AnswerGrade.correct);
                          }
                          next();
                        },
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

String? _why(Exercise exercise) => switch (exercise) {
      OddOneOutExercise(:final why) => why,
      FixTheMistakeExercise(:final why) => why,
      _ => null,
    };
