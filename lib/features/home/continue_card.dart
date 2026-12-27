import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/course/next_lesson.dart';

/// The next lesson, one tap away.
class ContinueCard extends StatelessWidget {
  const ContinueCard({super.key, required this.next, required this.onPressed});

  final NextLesson next;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final label = AppText.label.copyWith(color: AppColors.onPrimary);
    final minutes = next.minutesLeft;

    return HeroCard(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          children: [
            Text(
              '${next.unit.level.code} · Unit ${next.unit.number}',
              style: label,
            ),
            Text(
              next.isStarted ? '$minutes min left' : '$minutes min',
              style: label,
            ),
          ],
        ),
        const SizedBox(height: AppSpace.md),
        Text(
          next.lesson.title,
          style: AppText.heading2.copyWith(color: AppColors.onPrimary),
        ),
        const SizedBox(height: AppSpace.md),
        if (next.isStarted) ...[
          LessonProgressBar(value: next.progress, onBlue: true),
          const SizedBox(height: AppSpace.md),
        ],
        SquishyButton(
          label: next.isStarted ? 'Continue' : 'Start lesson ${next.number}',
          icon: AppIcons.play,
          variant: SquishyVariant.onBlue,
          onPressed: onPressed,
        ),
      ],
    );
  }
}

/// Instead of [ContinueCard] when every written lesson is done.
class AllDoneCard extends StatelessWidget {
  const AllDoneCard({super.key, required this.onReview});

  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      children: [
        Text(
          "You're all caught up",
          style: AppText.heading2.copyWith(color: AppColors.onPrimary),
        ),
        const SizedBox(height: AppSpace.xs),
        Text(
          'New lessons are being written. Keep your words fresh until then.',
          style: AppText.note.copyWith(color: AppColors.onPrimary),
        ),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(
          label: 'Review words',
          icon: AppIcons.cards,
          variant: SquishyVariant.onBlue,
          onPressed: onReview,
        ),
      ],
    );
  }
}
