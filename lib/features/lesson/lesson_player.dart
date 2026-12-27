import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/confirm_sheet.dart';
import '../../core/widgets/feedback_panel.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/status_view.dart';
import '../../core/widgets/text_link.dart';
import '../../data/models/models.dart';
import 'drill_layout.dart';
import 'drill_question.dart';
import 'drills/choice_answers.dart';
import 'drills/match_answers.dart';
import 'drills/odd_one_out_answers.dart';
import 'drills/stand_in_answers.dart';
import 'drills/word_card.dart';
import 'drills/word_flash.dart';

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
    final audio = ref.watch(audioServiceProvider);

    final exercise = shown.value;
    final item = lesson.items
        .where((item) => item.id == exercise?.itemId)
        .firstOrNull;

    void listen({bool slow = false}) {
      if (_sound(exercise, item) case (final french, final asset)?) {
        audio.play(french: french, assetPath: asset, slow: slow);
      }
    }

    // New words and listening drills are heard without asking.
    useEffect(() {
      listen();
      return audio.stop;
    }, [turn.value]);

    void next() {
      shown.value = run.value.next(lesson);
      grade.value = null;
      turn.value++;
    }

    void answer(AnswerGrade result) {
      run.value = run.value.answer(exercise!.id, result, took: timer.elapsed);
      unawaited(
        ref.read(progressProvider.notifier).saveLessonRun(lesson, run.value),
      );
      exercise.isCard ? next() : grade.value = result;
    }

    Future<void> leave() async {
      final sure = await showConfirmSheet(
        context,
        title: 'Leave the lesson?',
        message: 'Your place is saved. You can pick up right here.',
        stayLabel: 'Keep going',
        confirmLabel: 'Leave for now',
      );
      if (sure && context.mounted) context.pop();
    }

    if (exercise == null) {
      return SafeArea(
        child: StatusView.empty(
          french: 'Bravo !',
          message: 'Lesson done.',
          actionLabel: 'Back to the unit',
          onAction: () => context.pop(),
        ),
      );
    }

    final answered = grade.value != null;
    // A fresh drill each turn, even when the same one returns.
    final drillKey = ValueKey(turn.value);
    // Screens of their own on blue. The rest share Pompon's layout.
    final blueDrill = switch (exercise) {
      WordCardExercise() when item != null => WordCard(
        key: drillKey,
        item: item,
        position:
            '${lesson.items.indexOf(item) + 1} of '
            '${lesson.items.length}',
        onDone: () => answer(AnswerGrade.correct),
      ),
      SpeedRoundExercise() => WordFlash(
        key: drillKey,
        exercise: exercise,
        onAnswer: answer,
      ),
      _ => null,
    };
    final onBlue = blueDrill != null;

    final drill =
        blueDrill ??
        DrillLayout(
          label: drillLabel(exercise),
          question: DrillQuestion(exercise, onListen: listen),
          answered: answered,
          answers: KeyedSubtree(
            key: drillKey,
            child: switch (exercise) {
              MultipleChoiceExercise(:final options) => ChoiceAnswers(
                exercise: exercise,
                options: options,
                onAnswer: answer,
              ),
              ListenAndChooseExercise(:final options) => Column(
                children: [
                  ChoiceAnswers(
                    exercise: exercise,
                    options: options,
                    onAnswer: answer,
                  ),
                  if (!answered) ...[
                    const SizedBox(height: AppSpace.sm),
                    TextLink(
                      'Play it slower',
                      icon: AppIcons.slower,
                      onPressed: () => listen(slow: true),
                    ),
                  ],
                ],
              ),
              OddOneOutExercise() => OddOneOutAnswers(
                exercise: exercise,
                onAnswer: answer,
              ),
              MatchExercise() => MatchAnswers(
                exercise: exercise,
                onAnswer: answer,
              ),
              _ => StandInAnswers(
                exercise: exercise,
                answered: answered,
                onAnswer: answer,
              ),
            },
          ),
        );

    // The colour of whatever touches the bottom edge, for phones with a bar
    // there.
    final bottom = switch (grade.value) {
      null => AppColors.surface,
      AnswerGrade.correct || AnswerGrade.mostlyRight => AppColors.successSoft,
      AnswerGrade.missedAccent => AppColors.primarySoft,
      AnswerGrade.tryAgain => AppColors.accentSoft,
    };

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) leave();
      },
      child: AnnotatedRegion(
        value: onBlue ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: ColoredBox(
          color: onBlue ? AppColors.primary : AppColors.primarySoft,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SafeArea(
                    bottom: false,
                    child: Padding(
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
                            child: LessonProgressBar(
                              value: run.value.progress(lesson),
                              parts: run.value.phaseProgress(lesson),
                              onBlue: onBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(child: FillOrScroll(child: drill)),
                  if (grade.value case final result?)
                    Container(
                      color: AppColors.surface, // behind the round corners
                      // Scrolls when large text needs more than its share.
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.sizeOf(context).height * 0.6,
                      ),
                      child: SingleChildScrollView(
                        child: FeedbackPanel(
                          grade: result,
                          // Tapped answers are already marked on their tiles.
                          answer: exercise.isTapped
                              ? null
                              : exercise.correctAnswers.firstOrNull,
                          line: _why(exercise, item, result),
                          onNext: next,
                        ),
                      ),
                    ),
                  ColoredBox(
                    color: bottom,
                    child: SizedBox(
                      height: MediaQuery.viewPaddingOf(context).bottom,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The French to hear and its recording, for drills that play it themselves.
(String, String?)? _sound(Exercise? exercise, LessonItem? item) =>
    switch (exercise) {
      WordCardExercise() when item != null => (item.french, item.audio),
      ListenAndChooseExercise(:final french, :final answer, :final audio) => (
        french ?? answer,
        audio,
      ),
      _ => null,
    };

/// Why the answer is what it is. Without a reason of its own, a right answer
/// repeats what the word means, and a miss also says when to use it.
String? _why(Exercise exercise, LessonItem? item, AnswerGrade grade) =>
    switch (exercise) {
      OddOneOutExercise(why: final why?) => why,
      FixTheMistakeExercise(:final why) => why,
      _ when !exercise.isTapped || item == null => null,
      _ when grade.passes => '${item.french} · ${item.english}',
      _ => ['${item.french} · ${item.english}', ?item.note].join('\n'),
    };
