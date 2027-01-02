import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/feedback_panel.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/pompon/pompon.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/mix.dart';
import '../drill_layout.dart';
import '../drill_text.dart';

/// A guess before the rule. Right or not, it leads to the rule and never
/// counts as a miss.
class RuleGuess extends HookWidget {
  const RuleGuess({super.key, required this.exercise, required this.onNext});

  final RuleCardExercise exercise;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final options = useMemoized(() => mix(exercise.options, random: Random()));
    final picked = useState<String?>(null);
    final answered = picked.value != null;

    OptionTileState stateOf(String option) {
      if (!answered) return OptionTileState.idle;
      if (option == exercise.answer) return OptionTileState.correct;
      return option == picked.value
          ? OptionTileState.selected
          : OptionTileState.idle;
    }

    return DrillLayout(
      label: drillLabel(exercise),
      compact: answered,
      reaction: picked.value == exercise.answer
          ? PomponReaction.happy
          : PomponReaction.none,
      question: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(exercise.question.withFrenchSpacing, style: AppText.button),
          if (exercise.note case final note?)
            Text(
              note.withFrenchSpacing,
              style: AppText.caption.copyWith(color: AppColors.textMuted),
            ),
        ],
      ),
      answers: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, option) in options.indexed) ...[
            if (i > 0) const SizedBox(height: AppSpace.md),
            OptionTile(
              option,
              state: stateOf(option),
              onPressed: answered ? null : () => picked.value = option,
            ),
          ],
        ],
      ),
      feedback: answered
          ? FeedbackPanel(
              // The calm blue look with the light bulb.
              grade: AnswerGrade.missedAccent,
              title: 'Good guess!',
              line: 'It’s “${exercise.answer}”. Here is why.',
              nextLabel: 'Show me the rule',
              onNext: onNext,
            )
          : null,
    );
  }
}
