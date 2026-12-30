import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/services/sound.dart';
import '../../../core/widgets/example_card.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stage_and_panel.dart';
import '../../../data/models/models.dart';
import 'blue_word.dart';

/// Meeting a word: big and out loud on blue, its meaning and an example in the
/// panel.
/// Belongs on [AppColors.primary].
class WordCard extends StatelessWidget {
  const WordCard({
    super.key,
    required this.item,
    required this.position,
    required this.onDone,
  });

  final LessonItem item;

  /// Which new word this is, such as "1 of 9".
  final String position;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return StageAndPanel(
      stageAlignment: MainAxisAlignment.center,
      stage: [
        BlueWord(
          tag: 'New word · $position',
          word: item.french,
          guide: item.pronunciation,
          sound: FrenchSound(item.french, asset: item.audio),
        ),
      ],
      panel: Column(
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
            ExampleCard(french: french, english: item.exampleEnglish),
          ],
          const SizedBox(height: AppSpace.lg),
          SquishyButton(label: 'Got it', onPressed: onDone),
        ],
      ),
    );
  }
}
