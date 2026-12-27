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
import '../../core/widgets/fill_or_scroll.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/status_view.dart';
import '../../data/models/models.dart';
import 'drill_answers.dart';
import 'drill_layout.dart';
import 'drill_question.dart';
import 'drill_text.dart';
import 'drills/speaking/speaking_drill.dart';
import 'drills/word_card.dart';
import 'drills/word_flash.dart';
import 'finish/lesson_finished.dart';
import 'finish/lesson_result.dart';

/// Plays a lesson one exercise at a time: answer, feedback, next. The place is
/// saved after every answer, so leaving never loses work.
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final run = useState(saved);
    // Stays on screen with its feedback until Next, though the run has moved on.
    final shown = useState(saved.next(lesson));
    final grade = useState<AnswerGrade?>(null);
    final turn = useState(0);
    final result = useState<LessonResult?>(null);
    final timer = useMemoized(() => Stopwatch()..start(), [turn.value]);
    final audio = ref.watch(audioServiceProvider);

    final exercise = shown.value;
    final item = lesson.items
        .where((item) => item.id == exercise?.itemId)
        .firstOrNull;

    void listen({bool slow = false}) {
      if (drillSound(exercise, item) case (final french, final asset)?) {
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

    void save(LessonRun updated) {
      run.value = updated;
      if (updated.isFinished(lesson)) {
        result.value = LessonResult.of(
          lesson,
          updated,
          before: ref.read(progressProvider).value ?? const UserProgress(),
          now: DateTime.now(),
        );
      }
      unawaited(
        ref.read(progressProvider.notifier).saveLessonRun(lesson, updated),
      );
    }

    void answer(AnswerGrade result) {
      save(run.value.answer(exercise!.id, result, took: timer.elapsed));
      exercise.isScored ? grade.value = result : next();
    }

    void skip() {
      save(run.value.skip(exercise!.id, took: timer.elapsed));
      next();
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

    if ((exercise, result.value) case (null, final result?)) {
      return LessonFinished(
        result: result,
        onNext: onNext,
        onDone: () => context.pop(),
      );
    }
    // Every exercise was done already, as when a lesson got shorter.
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
    // Drills with a screen of their own. The rest share Pompon's layout.
    final ownScreen = switch (exercise) {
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
      _ when exercise.isSpoken => SpeakingDrill(
        key: drillKey,
        exercise: exercise,
        item: item,
        onDone: () => answer(AnswerGrade.correct),
        onSkip: skip,
      ),
      _ => null,
    };
    final onBlue = ownScreen is WordCard || ownScreen is WordFlash;

    final drill =
        ownScreen ??
        DrillLayout(
          label: drillLabel(exercise),
          question: DrillQuestion(
            exercise,
            answered: answered,
            onListen: listen,
          ),
          compact: answered || exercise.isTyped,
          answers: DrillAnswers(
            key: drillKey,
            exercise: exercise,
            answered: answered,
            onListen: listen,
            onAnswer: answer,
          ),
        );

    // Tapped answers are already marked on their tiles.
    final rightAnswer = exercise.isTapped
        ? null
        : exercise.correctAnswers.firstOrNull;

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
                          answer: rightAnswer,
                          onListen: rightAnswer == null
                              ? null
                              : () => audio.play(french: rightAnswer),
                          line: drillReason(exercise, item, result),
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
