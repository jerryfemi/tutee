import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/week_row.dart';
import '../../data/models/models.dart';
import '../../domain/streak.dart';

/// The streak, this week's days, and what keeps it going. [onContinue] is null
/// when there is no lesson to go to.
Future<void> showStreakSheet(
  BuildContext context, {
  required UserProgress progress,
  required DateTime now,
  VoidCallback? onContinue,
}) =>
    showAppSheet<void>(
      context,
      builder: (context) => StreakSummary(
        progress: progress,
        now: now,
        onContinue: onContinue == null
            ? null
            : () {
                Navigator.pop(context);
                onContinue();
              },
      ),
    );

class StreakSummary extends StatelessWidget {
  const StreakSummary({
    super.key,
    required this.progress,
    required this.now,
    this.onContinue,
  });

  final UserProgress progress;
  final DateTime now;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final days = progress.streakOn(now);
    final best = progress.longestStreak;
    final studied = progress.studiedOn(now);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const _Flame(),
            const SizedBox(width: AppSpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_title(days), style: AppText.heading2),
                  if (best > 0)
                    Text(
                      days == best
                          ? 'Your best so far.'
                          : 'Your best so far is $best.',
                      style: AppText.note.copyWith(color: AppColors.textMuted),
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.sm),
        WeekRow(studied: studyWeek(progress, now), today: now.weekday - 1),
        const SizedBox(height: AppSpace.sm),
        Text(
          switch ((studied, days)) {
            (true, _) => 'Done for today. See you tomorrow!',
            (false, 0) => 'Finish one lesson today to start one.',
            (false, _) => 'A lesson or a review today keeps it going.',
          },
          style: AppText.note,
        ),
        const SizedBox(height: AppSpace.lg),
        if (onContinue != null)
          SquishyButton(
            label: 'Continue',
            icon: AppIcons.play,
            onPressed: onContinue,
          )
        else
          SquishyButton(
            label: 'Close',
            onPressed: () => Navigator.pop(context),
          ),
      ],
    );
  }

  static String _title(int days) => switch (days) {
    0 => 'Your streak starts today',
    1 => '1 day so far',
    _ => '$days days in a row',
  };
}

class _Flame extends StatelessWidget {
  const _Flame();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      decoration: const BoxDecoration(
        color: AppColors.accentSoft,
        shape: BoxShape.circle,
      ),
      child: const AppIcon(
        AppIcons.streak,
        size: 42,
        color: AppColors.accentText,
      ),
    );
  }
}
