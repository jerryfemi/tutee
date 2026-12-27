import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/celebration.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/stat_tile.dart';
import '../../domain/srs/due_cards.dart';
import 'next_review_row.dart';
import 'review_words.dart';

/// The end of a review: what was remembered, and when words come back.
class ReviewDone extends StatelessWidget {
  const ReviewDone({
    super.key,
    required this.reviewed,
    required this.remembered,
    required this.minutes,
    required this.stillDue,
    required this.next,
    required this.onDone,
  });

  final int reviewed;
  final int remembered;
  final int minutes;

  /// Words left for another review today.
  final int stillDue;
  final NextReview? next;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Celebration(
      title: "C'est fini !",
      message: stillDue == 0
          ? 'All done for today.'
          : 'Well done. ${wordsText(stillDue)} left when you feel like it.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StatRow([
            ('$reviewed', 'reviewed'),
            ('$remembered', 'remembered'),
            ('$minutes min', 'spent'),
          ]),
          if (next case final next? when stillDue == 0)
            NextReviewRow(next)
          else
            const SizedBox(height: AppSpace.lg),
          SquishyButton(label: 'Back to practice', onPressed: onDone),
        ],
      ),
    );
  }
}
