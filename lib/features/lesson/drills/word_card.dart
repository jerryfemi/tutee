import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/services/sound.dart';
import '../../../core/widgets/example_card.dart';
import '../../../core/widgets/motion/arrive.dart';
import '../../../core/widgets/motion/card_deck.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stage_and_panel.dart';
import '../../../data/models/models.dart';
import '../break_down/break_down_button.dart';
import 'word_face.dart';

/// Meeting a word: big and out loud on the top card of a deck, its meaning and
/// an example in the panel a moment later. Keep the same one for words that
/// follow each other, so each card is tossed away for the next.
///
/// Belongs on [AppColors.primary].
class WordCard extends StatelessWidget {
  const WordCard({
    super.key,
    required this.item,
    required this.number,
    required this.total,
    required this.onDone,
  });

  final LessonItem item;

  /// Which new word of the lesson this is, from 1 to [total].
  final int number;
  final int total;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return StageAndPanel(
      stageAlignment: MainAxisAlignment.center,
      stage: [
        CardDeck(
          turn: item.id,
          waiting: total - number,
          card: WordFace(
            tag: 'New word · $number of $total',
            word: item.french,
            guide: item.pronunciation,
            sound: FrenchSound(item.french, asset: item.audio),
            action: item.syllables.isEmpty ? null : BreakDownButton(item),
          ),
        ),
      ],
      panel: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Arrive(
            key: ValueKey(item.id),
            order: 3, // the word leads
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(item.english, style: AppText.heading2),
                if (item.note case final note?)
                  Text(
                    note,
                    style: AppText.note.copyWith(color: AppColors.textMuted),
                  ),
                if (item.exampleFrench case final french?) ...[
                  const SizedBox(height: AppSpace.lg),
                  ExampleCard(
                    french: french,
                    audio: item.exampleAudio,
                    english: item.exampleEnglish,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpace.lg),
          SquishyButton(label: 'Got it', onPressed: onDone),
        ],
      ),
    );
  }
}
