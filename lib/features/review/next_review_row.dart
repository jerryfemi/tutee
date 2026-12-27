import 'package:flutter/material.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../domain/srs/due_cards.dart';
import 'review_words.dart';

/// When words come back next.
class NextReviewRow extends StatelessWidget {
  const NextReviewRow(this.next, {super.key});

  final NextReview next;

  @override
  Widget build(BuildContext context) {
    return RowTile(
      leading: const RowBadge(AppIcons.clock),
      title: 'Next review ${inDaysText(next.inDays)}',
      note: '${wordsText(next.count)} will be ready',
    );
  }
}
