import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../data/models/exercise.dart';
import '../icons/app_icons.dart';
import '../text/french_text.dart';
import 'pop_in.dart';

/// What the learner sees after answering. Never says "wrong": a miss is
/// "Almost!" with the right answer underneath.
class FeedbackPanel extends StatelessWidget {
  const FeedbackPanel({
    super.key,
    required this.grade,
    this.answer,
    this.why,
  });

  final AnswerGrade grade;

  /// The right answer, in full. Null for drills without one answer to show,
  /// such as matching pairs.
  final String? answer;

  /// A short reason, such as "In French you have an age."
  final String? why;

  @override
  Widget build(BuildContext context) {
    final (background, content, icon, title, lead) = switch (grade) {
      AnswerGrade.correct => (
          AppColors.successSoft,
          AppColors.successText,
          AppIcons.done,
          'Perfect!',
          null,
        ),
      AnswerGrade.missedAccent => (
          AppColors.primarySoft,
          AppColors.primaryText,
          AppIcons.hint,
          'Almost!',
          'Right words. Just watch the accent:',
        ),
      AnswerGrade.tryAgain => (
          AppColors.accentSoft,
          AppColors.accentText,
          AppIcons.replay,
          'Almost!',
          answer == null ? 'This one will come back.' : 'The answer is:',
        ),
    };

    return Semantics(
      container: true,
      liveRegion: true, // read out as soon as it appears
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.phoneGutter),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PopIn(child: AppIcon(icon, size: 32, color: content)),
              const SizedBox(width: AppSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: AppText.heading2.copyWith(color: content)),
                    if (lead != null) Text(lead, style: AppText.caption),
                    if (answer case final text?)
                      Text(text.withFrenchSpacing, style: AppText.title),
                    if (why case final reason?) ...[
                      const SizedBox(height: AppSpace.xs),
                      Text(reason, style: AppText.caption),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
