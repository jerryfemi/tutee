import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/confirm_sheet.dart';
import '../../core/widgets/feedback_panel.dart';
import '../../data/models/models.dart';
import 'drill_answers.dart';
import 'drill_layout.dart';
import 'drill_question.dart';
import 'drill_tag.dart';
import 'drill_text.dart';
import 'drills/sound_card.dart';
import 'drills/speaking/speaking_drill.dart';
import 'drills/word_card.dart';
import 'drills/word_flash.dart';
import 'hint_sheet.dart';
import 'lesson_header.dart';

/// What the learner reads when they are about to leave.
typedef LeaveWords = ({String title, String message});

/// A screen between two exercises, such as the break in the first lesson.
typedef LessonPause = ({
  bool Function(LessonRun run) isDue,
  Widget Function(LessonRun run, VoidCallback onContinue) builder,
});

/// Goes through exercises one at a time: answer, feedback, next. A lesson and a
/// practice both play this way.
class DrillPlayer extends HookConsumerWidget {
  const DrillPlayer({
    super.key,
    required this.lesson,
    this.saved = const LessonRun(),
    this.tag,
    this.pause,
    required this.leaving,
    required this.onLeave,
    required this.onAnswered,
    required this.end,
  });

  final Lesson lesson;

  /// Where the learner stopped last time.
  final LessonRun saved;

  /// What is being practised, shown beside each question. Lessons have none.
  final DrillTag? tag;

  /// Asked after every exercise. It is blue, and the progress stays above it.
  final LessonPause? pause;
  final LeaveWords leaving;
  final VoidCallback onLeave;

  /// Called after every answer, with everything answered so far.
  final ValueChanged<LessonRun> onAnswered;

  /// What to show when nothing is left to do.
  final WidgetBuilder end;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final run = useState(saved);
    // Stays on screen with its feedback until Next, though the run has moved on.
    final shown = useState(saved.next(lesson));
    final grade = useState<AnswerGrade?>(null);
    final turn = useState(0);
    final pausing = useState(false);
    final timer = useMemoized(() => Stopwatch()..start(), [turn.value]);
    final audio = ref.watch(audioServiceProvider);

    final exercise = shown.value;
    // A drill can bring back a word from an earlier lesson.
    final earlierItems = ref.watch(lessonItemsProvider).value;
    final item =
        lesson.items.where((item) => item.id == exercise?.itemId).firstOrNull ??
        earlierItems?[exercise?.itemId];

    final sound = switch (drillSound(exercise, item)) {
      (final french, final asset)? => FrenchSound(french, asset: asset),
      null => null,
    };

    // New words and listening drills are heard without asking.
    useEffect(() {
      if (sound != null) audio.play(sound);
      return audio.stop;
    }, [turn.value]);

    void goOn() {
      shown.value = run.value.next(lesson);
      grade.value = null;
      pausing.value = false;
      turn.value++;
    }

    void next() {
      if (pause?.isDue(run.value) ?? false) {
        audio.stop();
        pausing.value = true;
      } else {
        goOn();
      }
    }

    void save(LessonRun updated) {
      run.value = updated;
      onAnswered(updated);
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
        title: leaving.title,
        message: leaving.message,
        stayLabel: 'Keep going',
        confirmLabel: 'Leave for now',
      );
      if (sure && context.mounted) onLeave();
    }

    if (exercise == null) return end(context);

    final answered = grade.value != null;
    final feedback = switch (grade.value) {
      null => null,
      final result => FeedbackPanel(
        grade: result,
        // Tapped answers are already marked on their tiles.
        answer: exercise.isTapped ? null : exercise.correctAnswers.firstOrNull,
        line: drillReason(exercise, item, result),
        onNext: next,
      ),
    };
    // A fresh drill each turn, even when the same one returns.
    final drillKey = ValueKey(turn.value);
    // Drills with a screen of their own. The rest share Pompon's layout.
    final ownScreen = switch (exercise) {
      _ when pausing.value => pause!.builder(run.value, goOn),
      WordCardExercise() when item != null => WordCard(
        key: drillKey,
        item: item,
        position:
            '${lesson.items.indexOf(item) + 1} of '
            '${lesson.items.length}',
        onDone: () => answer(AnswerGrade.correct),
      ),
      SoundCardExercise() => SoundCard(
        key: drillKey,
        exercise: exercise,
        onDone: () => answer(AnswerGrade.correct),
      ),
      SpeedRoundExercise() => WordFlash(
        key: drillKey,
        exercise: exercise,
        onAnswer: answer,
        feedback: feedback,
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
    final onBlue =
        pausing.value ||
        ownScreen is WordCard ||
        ownScreen is SoundCard ||
        ownScreen is WordFlash;

    final drill =
        ownScreen ??
        DrillLayout(
          label: drillLabel(exercise),
          tag: tag,
          question: DrillQuestion(exercise, answered: answered, sound: sound),
          compact: answered || exercise.isTyped,
          feedback: feedback,
          answers: DrillAnswers(
            key: drillKey,
            exercise: exercise,
            answered: answered,
            sound: sound,
            onAnswer: answer,
          ),
        );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) leave();
      },
      child: AnnotatedRegion(
        value: onBlue ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: ColoredBox(
          color: onBlue ? AppColors.primary : AppColors.primarySoft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LessonHeader(
                progress: run.value.progress(lesson),
                parts: run.value.phaseProgress(lesson),
                onBlue: onBlue,
                onLeave: leave,
                onHint: switch (drillHint(exercise)) {
                  final hint? when !answered && !pausing.value => () => showHintSheet(
                    context,
                    startsWith: hint,
                  ),
                  _ => null,
                },
              ),

              Expanded(
                // The header is under the status bar already.
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: drill,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
