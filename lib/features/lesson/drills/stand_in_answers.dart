import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../data/models/models.dart';

/// Holds the place of a drill that isn't built yet: it shows the answer, and
/// the learner says how it went. Steps 3.5 and 3.6 in docs/PLAN.md replace it.
class StandInAnswers extends StatelessWidget {
  const StandInAnswers({
    super.key,
    required this.exercise,
    required this.answered,
    required this.onAnswer,
  });

  final Exercise exercise;
  final bool answered;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    if (exercise.isCard) {
      return SquishyButton(
        label: 'Next',
        onPressed: () => onAnswer(AnswerGrade.correct),
      );
    }
    final answer = exercise.correctAnswers.firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (answer != null) Text(answer.withFrenchSpacing, style: AppText.body),
        if (!answered) ...[
          const SizedBox(height: AppSpace.lg),
          SquishyButton(
            label: 'I got it',
            onPressed: () => onAnswer(AnswerGrade.correct),
          ),
          const SizedBox(height: AppSpace.md),
          SquishyButton(
            label: 'I missed it',
            variant: SquishyVariant.soft,
            onPressed: () => onAnswer(AnswerGrade.tryAgain),
          ),
        ],
      ],
    );
  }
}
