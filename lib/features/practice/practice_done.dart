import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/celebration.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/stat_tile.dart';
import '../../core/widgets/text_link.dart';
import '../../core/widgets/word_chip.dart';

/// The end of a practice: what it did, and what went to My mistakes.
class PracticeDone extends StatelessWidget {
  const PracticeDone({
    super.key,
    required this.message,
    required this.drills,
    required this.minutes,
    required this.score,
    required this.missed,
    required this.againLabel,
    required this.onDone,
    required this.onAgain,
  });

  final String message;
  final int drills;
  final int minutes;

  /// Percent right first time. Null for speaking, which nobody marks.
  final int? score;

  /// The words that were missed.
  final List<String> missed;
  final String againLabel;
  final VoidCallback onDone;

  /// Null when there is nothing left to practise.
  final VoidCallback? onAgain;

  static const _missedShown = 3;

  @override
  Widget build(BuildContext context) {
    final more = missed.length - _missedShown;
    return Celebration(
      title: 'Bien joué !',
      message: message,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StatRow([
            ('$drills', drills == 1 ? 'drill' : 'drills'),
            ('$minutes min', 'of French'),
            if (score case final score?) ('$score%', 'right first time'),
          ]),
          if (missed.isNotEmpty) ...[
            const SizedBox(height: AppSpace.lg),
            Text('Saved in My mistakes', style: AppText.label),
            const SizedBox(height: AppSpace.sm),
            Wrap(
              spacing: AppSpace.sm,
              runSpacing: AppSpace.sm,
              children: [
                for (final word in missed.take(_missedShown))
                  WordChip(word, state: WordChipState.retry),
                if (more > 0) WordChip('+$more'),
              ],
            ),
          ],
          const SizedBox(height: AppSpace.lg),
          SquishyButton(label: 'Back to practice', onPressed: onDone),
          if (onAgain case final onAgain?) ...[
            const SizedBox(height: AppSpace.xs),
            TextLink(againLabel, onPressed: onAgain),
          ],
        ],
      ),
    );
  }
}
