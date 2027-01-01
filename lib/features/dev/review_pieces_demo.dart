import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../../domain/srs/sm2.dart';
import '../review/grade_buttons.dart';
import '../review/pick_meaning.dart';
import '../review/review_card.dart';
import '../review/say_step.dart';

/// A review card: say it, pick the meaning, then grade it.
class ReviewPiecesDemo extends HookWidget {
  const ReviewPiecesDemo({super.key});

  static const _card = VocabCard(
    id: 'bonsoir',
    deck: Deck.lesson,
    french: 'Bonsoir',
    english: 'Good evening',
    audio: 'assets/audio/a1/u01/bonsoir.mp3',
  );
  static const _item = LessonItem(
    id: 'bonsoir',
    type: LessonItemType.word,
    french: 'Bonsoir',
    english: 'Good evening',
    pronunciation: 'bon-SWAHR',
    exampleFrench: 'Bonsoir, monsieur.',
    exampleEnglish: 'Good evening, sir.',
    exampleAudio: 'assets/audio/a1/u01/bonsoir_monsieur.mp3',
  );

  @override
  Widget build(BuildContext context) {
    final said = useState(false);
    final picked = useState<String?>(null);
    final sound = FrenchSound(_card.french, asset: _card.audio);
    void restart() {
      said.value = false;
      picked.value = null;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ReviewCard(
          card: _card,
          item: _item,
          picked: picked.value,
          label: said.value ? 'What does it mean?' : 'Say it out loud',
          question: said.value
              ? PickMeaning(
                  sound: sound,
                  choices: const ['Good morning', 'Good evening', 'Goodbye'],
                  onPick: (meaning) => picked.value = meaning,
                )
              : SayStep(
                  sound: sound,
                  onDone: () => said.value = true,
                  onSkip: () => said.value = true,
                ),
        ),
        const SizedBox(height: AppSpace.lg),
        if (picked.value == _card.english)
          GradeButtons(
            grades: const [
              ReviewGrade.hard,
              ReviewGrade.good,
              ReviewGrade.easy,
            ],
            daysFor: (grade) => scheduleReview(
              const SrsState(repetitions: 1, intervalDays: 1),
              grade,
            ).intervalDays,
            onGrade: (_) => restart(),
          )
        else if (picked.value != null)
          SquishyButton(label: 'Next', onPressed: restart),
      ],
    );
  }
}
