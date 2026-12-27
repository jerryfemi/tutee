import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';

/// What Pompon asks, inside his speech bubble.
class DrillQuestion extends StatelessWidget {
  const DrillQuestion(
    this.exercise, {
    super.key,
    required this.answered,
    required this.onListen,
  });

  final Exercise exercise;

  /// Fills the gap in the sentence.
  final bool answered;
  final void Function({bool slow}) onListen;

  @override
  Widget build(BuildContext context) {
    if (exercise case FillGapExercise(:final prompt, :final answer)) {
      return _GapSentence(prompt, filling: answered ? answer : null);
    }
    final text = switch (exercise) {
      ListenAndChooseExercise() || DictationExercise() => null,
      OddOneOutExercise() => "Which one doesn't belong?",
      ShadowingExercise(:final french) => french,
      MultipleChoiceExercise(:final prompt) ||
      MatchExercise(:final prompt) ||
      RepeatAfterMeExercise(:final prompt) => prompt,
      BuildSentenceExercise(:final english) ||
      TranslateExercise(:final english) ||
      SayItExercise(:final english) => english,
      FixTheMistakeExercise(:final wrong, :final options) =>
        options.isEmpty ? wrong : 'One word is off. Tap it.',
      _ => 'This drill is still being built.',
    };
    if (text != null) {
      return Text(text.withFrenchSpacing, style: AppText.button);
    }
    return Row(
      children: [
        SquishyIconButton(
          icon: AppIcons.listen,
          label: 'Listen',
          variant: SquishyVariant.primary,
          size: 64,
          onPressed: onListen,
        ),
        const SizedBox(width: AppSpace.lg),
        if (exercise is DictationExercise)
          SquishyIconButton(
            icon: AppIcons.slower,
            label: 'Play it slower',
            onPressed: () => onListen(slow: true),
          )
        else
          const Flexible(child: _Waveform()),
      ],
    );
  }
}

/// A sentence with an empty box where "___" is, or the word that fills it.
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
                TextSpan(
                  text: word,
                  style: const TextStyle(color: AppColors.successText),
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

/// Decoration beside the play button, not the real sound.
class _Waveform extends StatelessWidget {
  const _Waveform();

  static const _heights = [
    10.0, 22.0, 34.0, 18.0, 40.0, 26.0, 14.0, 30.0, 20.0, 36.0, 12.0, 24.0, //
  ];

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        children: [
          for (final height in _heights)
            Container(
              width: 7,
              height: height,
              margin: const EdgeInsets.only(right: AppSpace.xs),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
            ),
        ],
      ),
    );
  }
}
