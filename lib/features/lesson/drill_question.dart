import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';

/// The line above Pompon's question, naming the drill.
String drillLabel(Exercise exercise) => switch (exercise) {
  WordCardExercise() => 'New word',
  ShadowingExercise() => 'Say it with Pompon',
  MultipleChoiceExercise() => 'Pick one',
  ListenAndChooseExercise(:final prompt) => prompt,
  OddOneOutExercise() => 'Odd one out',
  MatchExercise() => 'Match pairs',
  SpeedRoundExercise() => 'Word flash',
  DictationExercise() => 'Write what you hear',
  FillGapExercise() => 'Fill the gap',
  BuildSentenceExercise() => 'Build it',
  FixTheMistakeExercise() => 'Fix it',
  TranslateExercise() => 'Say it in writing',
  RepeatAfterMeExercise() => 'Say it back',
  SayItExercise() => 'Say it in French',
  _ => 'Coming soon',
};

/// What Pompon asks, inside his speech bubble.
class DrillQuestion extends StatelessWidget {
  const DrillQuestion(this.exercise, {super.key, required this.onListen});

  final Exercise exercise;
  final VoidCallback onListen;

  @override
  Widget build(BuildContext context) {
    final text = switch (exercise) {
      ListenAndChooseExercise() => null,
      OddOneOutExercise() => "Which one doesn't belong?",
      ShadowingExercise(:final french) => french,
      MultipleChoiceExercise(:final prompt) ||
      MatchExercise(:final prompt) ||
      FillGapExercise(:final prompt) ||
      RepeatAfterMeExercise(:final prompt) => prompt,
      SpeedRoundExercise() => 'What do these mean?',
      DictationExercise(:final answer) => answer,
      BuildSentenceExercise(:final english) ||
      TranslateExercise(:final english) ||
      SayItExercise(:final english) => english,
      FixTheMistakeExercise(:final wrong) => wrong,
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
        const Flexible(child: _Waveform()),
      ],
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
