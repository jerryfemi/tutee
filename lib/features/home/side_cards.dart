import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/week_row.dart';
import '../../data/models/models.dart';
import '../../domain/streak.dart';

/// Which days of this week the learner studied.
class WeekCard extends StatelessWidget {
  const WeekCard({super.key, required this.progress, required this.now});

  final UserProgress progress;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final best = progress.longestStreak;
    return _Card(
      title: 'This week',
      note: best == 0
          ? 'Finish a lesson to start a streak.'
          : 'Your best so far is $best ${best == 1 ? 'day' : 'days'} in a row.',
      child: WeekRow(
        studied: studyWeek(progress, now),
        today: now.weekday - 1,
      ),
    );
  }
}

/// How many words the learner has met, and how many wait for a review.
class WordsCard extends StatelessWidget {
  const WordsCard({super.key, required this.words, required this.waiting});

  final int words;
  final int waiting;

  @override
  Widget build(BuildContext context) => _Card(
    title: 'Words you know',
    note: switch ((words, waiting)) {
      (0, _) => 'Your first ones come with lesson 1.',
      (_, 0) => 'All fresh for now',
      _ => '$waiting to review',
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.xs,
      ),
      child: Text(
        '$words',
        style: AppText.heading1.copyWith(color: AppColors.primary),
      ),
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.note, required this.child});

  final String title;
  final String note;

  /// Reaches the sides, so it keeps its own space there.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const sides = EdgeInsets.symmetric(horizontal: AppSpace.lg);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpace.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: sides,
            child: Text(title, style: AppText.title),
          ),
          child,
          Padding(
            padding: sides,
            child: Text(
              note,
              style: AppText.caption.copyWith(color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}
