import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../lesson/drills/sound_alike_answers.dart';
import '../lesson/drills/sound_card.dart';

/// The two exercises only a sound stop has.
class SoundPiecesDemo extends HookWidget {
  const SoundPiecesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final turn = useState(0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 700,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: SoundCard(
            exercise: const SoundCardExercise(
              id: 'demo-card',
              title: 'on',
              french: 'bon',
              steps: [
                'Make your lips small and round.',
                'Let the sound come through your nose.',
                'Stop before the n.',
              ],
            ),
            onDone: () {},
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        SoundAlikeAnswers(
          key: ValueKey(turn.value),
          exercise: const SoundAlikeExercise(
            id: 'demo-alike',
            answer: 'bon',
            options: [
              SoundOption(word: 'bon', english: 'good', french: "C'est bon."),
              SoundOption(
                word: 'beau',
                english: 'beautiful',
                french: "C'est beau.",
              ),
            ],
          ),
          onAnswer: (_) {},
        ),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(
          label: 'Ask again',
          variant: SquishyVariant.soft,
          onPressed: () => turn.value++,
        ),
      ],
    );
  }
}
