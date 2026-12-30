import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/services/sound.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/motion/flight.dart';
import '../../core/widgets/speaker_button.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/waveform.dart';
import '../../data/models/models.dart';

/// What Pompon asks, inside his speech bubble.
class DrillQuestion extends StatelessWidget {
  const DrillQuestion(
    this.exercise, {
    super.key,
    required this.answered,
    required this.sound,
  });

  final Exercise exercise;

  /// Fills the gap in the sentence.
  final bool answered;

  /// Null for a drill that is only read.
  final FrenchSound? sound;

  @override
  Widget build(BuildContext context) {
    if (exercise case FillGapExercise(:final prompt, :final answer)) {
      return _GapSentence(prompt, filling: answered ? answer : null);
    }
    final text = switch (exercise) {
      ListenAndChooseExercise() ||
      SoundAlikeExercise() ||
      DictationExercise() => null,
      OddOneOutExercise() => "Which one doesn't belong?",
      MultipleChoiceExercise(:final prompt) ||
      MatchExercise(:final prompt) => prompt,
      BuildSentenceExercise(:final english) ||
      TranslateExercise(:final english) => english,
      FixTheMistakeExercise(:final wrong, :final options) =>
        options.isEmpty ? wrong : 'One word is off. Tap it.',
      _ => 'This drill is still being built.',
    };
    if (text != null) {
      return Text(text.withFrenchSpacing, style: AppText.button);
    }
    final sound = this.sound!;
    return Row(
      children: [
        ListenButton(sound, size: 64),
        const SizedBox(width: AppSpace.lg),
        if (exercise is DictationExercise)
          ListenButton(
            sound.copyWith(slow: true),
            icon: AppIcons.slower,
            label: 'Play it slower',
            variant: SquishyVariant.soft,
          )
        else
          const Flexible(child: Waveform()),
      ],
    );
  }
}

/// A sentence with an empty box where "___" is, or the word that fills it,
/// which flies over from the answers.
class _GapSentence extends StatelessWidget {
  const _GapSentence(this.sentence, {this.filling});

  final String sentence;
  final String? filling;

  @override
  Widget build(BuildContext context) {
    final parts = sentence.withFrenchSpacing.split('___');
    return Text.rich(
      TextSpan(
        children: [
          for (final (i, part) in parts.indexed) ...[
            if (i > 0)
              if (filling case final word?)
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: Flight(
                    id: word,
                    child: Text(
                      word.withFrenchSpacing,
                      style: AppText.frenchSmall.copyWith(
                        color: AppColors.successText,
                      ),
                    ),
                  ),
                )
              else
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Semantics(
                    label: 'gap',
                    child: Container(
                      width: 72,
                      height: 34,
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                    ),
                  ),
                ),
            TextSpan(text: part),
          ],
        ],
      ),
      style: AppText.frenchSmall,
    );
  }
}
