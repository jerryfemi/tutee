import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/services/sound.dart';
import '../../../core/widgets/motion/card_deck.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stage_and_panel.dart';
import '../../../data/models/models.dart';
import 'word_face.dart';

/// Meeting a sound: big and out loud on a card, and what the mouth does in the
/// panel.
/// Belongs on [AppColors.primary].
class SoundCard extends StatelessWidget {
  const SoundCard({super.key, required this.exercise, required this.onDone});

  final SoundCardExercise exercise;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return StageAndPanel(
      stageAlignment: MainAxisAlignment.center,
      stage: [
        CardDeck(
          turn: exercise.id,
          waiting: 0,
          card: WordFace(
            tag: 'New sound',
            word: exercise.title,
            guide: 'as in ${exercise.french.toLowerCase()}',
            sound: FrenchSound(exercise.french, asset: exercise.audio),
          ),
        ),
      ],
      panel: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('How to make it', style: AppText.heading2),
          for (final (i, step) in exercise.steps.indexed) ...[
            const SizedBox(height: AppSpace.md),
            _Step(i + 1, step),
          ],
          const SizedBox(height: AppSpace.lg),
          SquishyButton(label: 'Got it', onPressed: onDone),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step(this.number, this.text);

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$number',
          style: AppText.title.copyWith(color: AppColors.primaryText),
        ),
        const SizedBox(width: AppSpace.md),
        Expanded(child: Text(text, style: AppText.note)),
      ],
    );
  }
}
