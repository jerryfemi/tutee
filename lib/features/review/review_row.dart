import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../data/models/models.dart';
import '../../domain/srs/due_cards.dart';
import 'next_review_row.dart';
import 'review_words.dart';

/// The words to review now, or when they come back.
class ReviewRow extends StatelessWidget {
  const ReviewRow({super.key, required this.cards, required this.now});

  final List<VocabCard> cards;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final due = dueCards(cards, now).length;
    if (due > 0) {
      return RowTile(
        leading: const RowBadge(AppIcons.cards),
        title: 'Review ${wordsText(due)}',
        note: 'So they stick',
        onTap: () => context.push('/review'),
      );
    }
    return switch (NextReview.of(cards, now)) {
      final next? => NextReviewRow(next),
      null => const SizedBox.shrink(),
    };
  }
}
