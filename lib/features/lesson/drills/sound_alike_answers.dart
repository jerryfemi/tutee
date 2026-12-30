import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/services/sound.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/mix.dart';
import 'choice_answers.dart';

/// Words that sound alike. Tap the one Pompon said. Then each shows what it
/// means and can be heard, to compare them.
class SoundAlikeAnswers extends HookWidget {
  const SoundAlikeAnswers({
    super.key,
    required this.exercise,
    required this.onAnswer,
  });

  final SoundAlikeExercise exercise;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final order = useMemoized(() => mix(exercise.options, random: Random()));
    final picked = useState<String?>(null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, option) in order.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpace.md),
          if (picked.value == null)
            OptionTile(
              option.word,
              onPressed: () {
                picked.value = option.word;
                onAnswer(exercise.grade(option.word));
              },
            )
          else
            _Answered(
              option,
              state: optionState(exercise, option.word, picked: picked.value),
            ),
        ],
      ],
    );
  }
}

class _Answered extends StatelessWidget {
  const _Answered(this.option, {required this.state});

  final SoundOption option;
  final OptionTileState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: OptionTile(option.word, state: state)),
            const SizedBox(width: AppSpace.sm),
            SpeakerButton(
              Sound.french(option.french, asset: option.audio),
              label: 'Hear ${option.word}',
              size: 28,
              color: AppColors.primaryText,
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: AppSpace.lg, top: AppSpace.xs),
          child: Text(
            option.english,
            style: AppText.note.copyWith(color: AppColors.textMuted),
          ),
        ),
      ],
    );
  }
}
