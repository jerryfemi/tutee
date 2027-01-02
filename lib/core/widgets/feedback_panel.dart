import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../data/models/models.dart';
import '../icons/app_icons.dart';
import '../services/sound.dart';
import '../text/french_text.dart';
import 'pop_in.dart';
import 'speaker_button.dart';
import 'squishy_button.dart';

/// What the learner sees after answering, along the bottom of the screen, with
/// the button to go on. Never says "wrong": a miss is "Almost!".
class FeedbackPanel extends StatelessWidget {
  const FeedbackPanel({
    super.key,
    required this.grade,
    required this.onNext,
    this.nextLabel = 'Next',
    this.title,
    this.answer,
    this.audio,
    this.line,
  });

  final AnswerGrade grade;
  final VoidCallback onNext;
  final String nextLabel;

  /// Said instead of the grade's own word, such as "Good guess!".
  final String? title;

  /// The right answer, in full. Null when it is already on screen, as with
  /// tapped options, or when there isn't one answer, as with matching. It can
  /// be heard too.
  final String? answer;

  /// The answer's recording. Without one, the button is silent.
  final String? audio;

  /// A short reason, such as "In French you have an age."
  final String? line;

  @override
  Widget build(BuildContext context) {
    final (background, content, icon, heading, fallback) = switch (grade) {
      AnswerGrade.correct => (
        AppColors.successSoft,
        AppColors.successText,
        AppIcons.done,
        'Perfect!',
        null,
      ),
      AnswerGrade.mostlyRight => (
        AppColors.successSoft,
        AppColors.successText,
        AppIcons.done,
        'Well done!',
        null,
      ),
      AnswerGrade.missedAccent => (
        AppColors.primarySoft,
        AppColors.primaryText,
        AppIcons.hint,
        'Almost perfect!',
        'It counts. Just mind the accents:',
      ),
      AnswerGrade.tryAgain => (
        AppColors.accentSoft,
        AppColors.accentText,
        AppIcons.replay,
        'Almost!',
        answer == null ? 'This one will come back.' : 'The answer is:',
      ),
    };
    final text = line ?? fallback;

    final gutter = ScreenSize.of(context).gutter;

    return Container(
      decoration: BoxDecoration(
        color: background,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.lg),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        gutter,
        AppSpace.phoneGutter,
        gutter,
        // Its colour goes on under a phone's own bar.
        AppSpace.phoneGutter + MediaQuery.paddingOf(context).bottom,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                container: true,
                liveRegion: true, // read out as soon as it appears
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: AppSpace.minTouch,
                          height: AppSpace.minTouch,
                          decoration: const BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                          ),
                          child: PopIn(
                            child: AppIcon(icon, size: 26, color: content),
                          ),
                        ),
                        const SizedBox(width: AppSpace.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title ?? heading,
                                style: AppText.heading2.copyWith(
                                  color: content,
                                ),
                              ),
                              if (text != null)
                                Text(
                                  text.withFrenchSpacing,
                                  style: AppText.note,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (answer case final answer?) ...[
                      const SizedBox(height: AppSpace.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpace.lg,
                          vertical: AppSpace.md,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                answer.withFrenchSpacing,
                                style: AppText.frenchSmall,
                              ),
                            ),
                            SpeakerButton(
                              Sound.french(answer, asset: audio),
                              label: 'Hear it',
                              color: AppColors.primaryText,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpace.lg),
              SquishyButton(label: nextLabel, onPressed: onNext),
            ],
          ),
        ),
      ),
    );
  }
}
