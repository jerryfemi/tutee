import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/text/time_text.dart';
import '../../../core/widgets/celebration.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/text_link.dart';
import '../../../data/models/models.dart';
import '../../../domain/course/lesson_time.dart';
import '../intro/lesson_words.dart';

/// Halfway through the first lesson: the words they have met, and a good moment
/// to go on or to look around. No confetti, which is for a finished lesson.
class FirstBreak extends StatelessWidget {
  const FirstBreak({
    super.key,
    required this.lesson,
    required this.run,
    required this.onContinue,
    required this.onTour,
  });

  final Lesson lesson;
  final LessonRun run;
  final VoidCallback onContinue;
  final VoidCallback onTour;

  @override
  Widget build(BuildContext context) {
    final words = lesson.items;
    return Celebration(
      title: 'Bien joué !',
      message: "Well done! That's ${words.length} new words.",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("You've met", style: AppText.label),
          LessonWords(words, shown: words.length),
          const SizedBox(height: AppSpace.sm),
          _NotFinished(minutesLeft: lesson.minutesLeft(run)),
          const SizedBox(height: AppSpace.lg),
          SquishyButton(
            label: 'Keep going',
            icon: AppIcons.next,
            onPressed: onContinue,
          ),
          const SizedBox(height: AppSpace.xs),
          TextLink('Take a tour of the app', onPressed: onTour),
        ],
      ),
    );
  }
}

class _NotFinished extends StatelessWidget {
  const _NotFinished({required this.minutesLeft});

  final int minutesLeft;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          const AppIcon(
            AppIcons.book,
            size: 24,
            color: AppColors.primaryText,
          ),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("The lesson isn't finished yet", style: AppText.label),
                Text(
                  'About ${minutesInWords(minutesLeft)} left. '
                  'Your place is saved.',
                  style: AppText.caption.copyWith(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
