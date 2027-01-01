import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/pompon/pompon_controller.dart';
import '../../data/models/speech_check.dart';
import '../lesson/drill_layout.dart';
import '../lesson/drills/speaking/checked_words.dart';
import '../lesson/drills/speaking/compare_takes.dart';

/// What a speaking drill shows once speech is checked (step 5.4). The results
/// are made up here: nothing listens yet.
class SpeechCheckDemo extends HookWidget {
  const SpeechCheckDemo({super.key});

  static const _words = ['Bonsoir', 'madame'];

  @override
  Widget build(BuildContext context) {
    final unclear = useState(1);
    final check = SpeechCheck([
      for (final (i, word) in _words.indexed)
        CheckedWord(word, isClear: i >= unclear.value),
    ]);

    return Column(
      children: [
        Wrap(
          spacing: AppSpace.sm,
          children: [
            for (final (count, label) in const [
              (0, 'All clear'),
              (1, 'One word'),
              (2, 'Two words'),
            ])
              ChoiceChip(
                label: Text(label),
                selected: unclear.value == count,
                onSelected: (_) => unclear.value = count,
                shape: const StadiumBorder(),
              ),
          ],
        ),
        const SizedBox(height: AppSpace.sm),
        Container(
          height: 640,
          padding: const EdgeInsets.only(top: AppSpace.md),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: DrillLayout(
            label: 'Listen to both',
            question: Text(checkedLine(check), style: AppText.button),
            reaction: check.isClear
                ? PomponReaction.happy
                : PomponReaction.none,
            compact: false,
            answers: CompareTakes(
              pompon: const FrenchSound(
                'Bonsoir, madame.',
                asset: 'assets/audio/a1/u01/bonsoir_madame.mp3',
              ),
              // No recording here, so the slow line stands in for the learner.
              mine: const Sound.french(
                'Bonsoir, madame.',
                asset: 'assets/audio/a1/u01/bonsoir_madame.mp3',
                slow: true,
              ),
              seconds: 2,
              check: check,
              onAgain: () {},
              onDone: () {},
            ),
          ),
        ),
      ],
    );
  }
}
