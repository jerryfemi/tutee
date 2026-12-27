import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/mistake_spot.dart';
import '../../../domain/drills/mix.dart';

/// Tap the word that is off, then what it should be. Tapping a word that is
/// fine says so, and the learner looks again.
class FixAnswers extends HookWidget {
  const FixAnswers({super.key, required this.exercise, required this.onAnswer});

  final FixTheMistakeExercise exercise;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final spot = useMemoized(() => MistakeSpot.of(exercise));
    final options = useMemoized(() => mix(exercise.options, random: Random()));
    final found = useState(false);
    final fine = useState(const <int>{});
    final picked = useState<String?>(null);

    AnswerGrade gradeOf(String option) =>
        exercise.grade(spot.replacedBy(option).join(' '));

    void pick(String option) {
      picked.value = option;
      final result = gradeOf(option);
      onAnswer(
        result.passes && fine.value.isNotEmpty
            ? AnswerGrade.mostlyRight
            : result,
      );
    }

    OptionTileState stateOf(String option) {
      if (picked.value == null) return OptionTileState.idle;
      if (gradeOf(option).passes) return OptionTileState.correct;
      return option == picked.value
          ? OptionTileState.retry
          : OptionTileState.idle;
    }

    // Once answered, the sentence shows as it should be.
    final words = picked.value == null
        ? spot.words
        : spot.replacedBy(options.firstWhere((o) => gradeOf(o).passes));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpace.sm,
          runSpacing: AppSpace.sm,
          children: [
            for (final (i, word) in words.indexed)
              _SentenceWord(
                word,
                state: switch (i == spot.index) {
                  true when picked.value != null => OptionTileState.correct,
                  true when found.value => OptionTileState.selected,
                  false when fine.value.contains(i) => OptionTileState.matched,
                  _ => OptionTileState.idle,
                },
                onPressed: found.value || fine.value.contains(i)
                    ? null
                    : i == spot.index
                    ? () => found.value = true
                    : () => fine.value = {...fine.value, i},
              ),
          ],
        ),
        if (!found.value && fine.value.isNotEmpty) ...[
          const SizedBox(height: AppSpace.md),
          Semantics(
            liveRegion: true,
            child: Text(
              'That one is fine. Try another.',
              style: AppText.label.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          ),
        ],
        if (found.value) ...[
          const SizedBox(height: AppSpace.lg),
          Text(
            'What should it be?',
            style: AppText.label.copyWith(color: AppColors.textMuted),
          ),
          for (var i = 0; i < options.length; i += 2) ...[
            const SizedBox(height: AppSpace.sm),
            Row(
              children: [
                for (final option in options.skip(i).take(2)) ...[
                  if (option != options[i]) const SizedBox(width: AppSpace.md),
                  Expanded(
                    child: OptionTile(
                      option,
                      dense: true,
                      state: stateOf(option),
                      onPressed: picked.value == null
                          ? () => pick(option)
                          : null,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ],
    );
  }
}

/// One word of the sentence, as big as its text.
class _SentenceWord extends StatelessWidget {
  const _SentenceWord(this.word, {required this.state, this.onPressed});

  final String word;
  final OptionTileState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = state.colors;
    return SquishyPressable(
      onPressed: onPressed,
      face: colors.face,
      edgeColor: colors.edge,
      borderColor: colors.border,
      edge: 4,
      fadeWhenDisabled: false,
      semanticLabel: state == OptionTileState.matched
          ? '$word, fine'
          : state.spoken(word),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg,
            vertical: AppSpace.md,
          ),
          child: Text(
            word.withFrenchSpacing,
            style: AppText.frenchLine.copyWith(color: colors.content),
          ),
        ),
      ),
    );
  }
}
