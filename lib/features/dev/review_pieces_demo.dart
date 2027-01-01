import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../../domain/srs/sm2.dart';
import '../review/grade_buttons.dart';
import '../review/review_card.dart';

/// A review card with its answer and grades.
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
    final open = useState(false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ReviewCard(card: _card, item: _item, open: open.value),
        const SizedBox(height: AppSpace.lg),
        if (open.value)
          GradeButtons(
            daysFor: (grade) => scheduleReview(
              const SrsState(repetitions: 1, intervalDays: 1),
              grade,
            ).intervalDays,
            onGrade: (_) => open.value = false,
          )
        else
          SquishyButton(
            label: 'Show answer',
            onPressed: () => open.value = true,
          ),
      ],
    );
  }
}
