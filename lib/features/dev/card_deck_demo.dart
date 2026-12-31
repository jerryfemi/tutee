import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/motion/arrive.dart';
import '../../core/widgets/motion/card_deck.dart';
import '../../core/widgets/squishy_button.dart';
import '../lesson/drills/word_face.dart';

/// A deck of three words that starts again, and its three ways out.
class CardDeckDemo extends HookWidget {
  const CardDeckDemo({super.key});

  static const _words = [
    ('bonjour', 'bon-ZHOOR', 'Hello'),
    ('merci', 'mehr-SEE', 'Thank you'),
    ('salut', 'sa-LÜ', 'Hi'),
  ];

  @override
  Widget build(BuildContext context) {
    final turn = useState(0);
    final exit = useState(DeckExit.left);
    final (word, guide, meaning) = _words[turn.value % _words.length];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpace.phoneGutter),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: CardDeck(
            turn: turn.value,
            waiting: 2,
            exit: exit.value,
            card: WordFace(
              tag: 'New word',
              word: word,
              guide: guide,
              sound: FrenchSound(word, asset: 'assets/audio/a1/u01/$word.mp3'),
            ),
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Arrive(
          key: ValueKey(turn.value),
          order: 3,
          child: Text(meaning, style: AppText.heading2),
        ),
        for (final (label, way) in [
          ('Got it', DeckExit.left),
          ('Good', DeckExit.right),
          ('Again', DeckExit.under),
        ]) ...[
          const SizedBox(height: AppSpace.md),
          SquishyButton(
            label: label,
            onPressed: () {
              exit.value = way;
              turn.value++;
            },
          ),
        ],
      ],
    );
  }
}
