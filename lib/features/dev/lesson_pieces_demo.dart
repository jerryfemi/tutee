import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/confirm_sheet.dart';
import '../../core/widgets/feedback_panel.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/speaker_button.dart';
import '../../core/widgets/speech_bubble.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/stage_and_panel.dart';
import '../../core/widgets/text_link.dart';
import '../../data/models/models.dart';
import '../lesson/drills/speaking/speaking_drill.dart';
import '../lesson/drills/word_flash.dart';

/// The lesson player's own pieces: Pompon asking, the progress bar, the
/// quit question, and the shape every exercise has.
class LessonPiecesDemo extends HookWidget {
  const LessonPiecesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final step = useState(3);
    final flash = useState(0);
    final parts = [
      for (var i = 0; i < 6; i++) ((step.value - i * 2) / 2).clamp(0.0, 1.0),
    ];

    return Column(
      children: [
        SpeechBubble(
          label: 'Pick one',
          child: Text('What do you say?', style: AppText.button),
        ),
        const SizedBox(height: AppSpace.md),
        const StandingPompon(height: 160),
        const SizedBox(height: AppSpace.xl),
        LessonProgressBar(value: step.value / 12, parts: parts),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(
          label: 'Fill the bar',
          onPressed: () => step.value = (step.value + 1) % 13,
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Ask before leaving',
          variant: SquishyVariant.soft,
          onPressed: () => showConfirmSheet(
            context,
            title: 'Leave the lesson?',
            message: 'Your place is saved.',
            stayLabel: 'Keep going',
            confirmLabel: 'Leave for now',
          ),
        ),
        const SizedBox(height: AppSpace.md),
        TextLink('Play it slower', icon: AppIcons.slower, onPressed: () {}),
        const SizedBox(height: AppSpace.md),
        Container(
          padding: const EdgeInsets.all(AppSpace.phoneGutter),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Column(
            children: [
              LessonProgressBar(
                value: step.value / 12,
                parts: parts,
                onBlue: true,
              ),
              const SizedBox(height: AppSpace.lg),
              const ListenButton(
                Sound.french(
                  'Comment allez-vous ?',
                  asset: 'assets/audio/a1/u01/comment_allez_vous.mp3',
                ),
                variant: SquishyVariant.onBlue,
                size: 88,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Container(
          height: 640,
          padding: const EdgeInsets.only(top: AppSpace.md),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: WordFlash(
            key: ValueKey(flash.value),
            exercise: const SpeedRoundExercise(
              id: 'demo',
              pairs: {'Merci': 'Thank you', 'Salut': 'Hi', 'Oui': 'Yes'},
              secondsPerWord: 3,
            ),
            onAnswer: (_) {},
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Container(
          height: 640,
          padding: const EdgeInsets.only(top: AppSpace.md),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: SpeakingDrill(
            exercise: const RepeatAfterMeExercise(
              id: 'demo-say',
              prompt: 'Listen, then say it.',
              answer: 'Bonsoir, madame.',
            ),
            item: null,
            audio: 'assets/audio/a1/u01/bonsoir_madame.mp3',
            onDone: () {},
            onSkip: () {},
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Container(
          height: 560,
          padding: const EdgeInsets.only(top: AppSpace.md),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: StageAndPanel(
            stage: [
              Text('Something to look at', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const StandingPompon(height: 160),
            ],
            panel: Text(
              'Something to act on: below, or beside it on a wide screen.',
              style: AppText.note,
            ),
            feedback: FeedbackPanel(grade: AnswerGrade.correct, onNext: () {}),
          ),
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Start Word flash again',
          variant: SquishyVariant.soft,
          onPressed: () => flash.value++,
        ),
      ],
    );
  }
}
