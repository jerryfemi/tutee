import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/practice/practice_theme.dart';
import 'practice_words.dart';

/// Pompon's theme for each day. [pick] is today's, which can differ from the
/// plan. [onStart] is null once it is done.
Future<void> showWeekSheet(
  BuildContext context, {
  required DateTime now,
  required PracticeTheme? pick,
  required VoidCallback? onStart,
}) => showAppSheet<void>(
  context,
  builder: (context) {
    final monday = now.day - (now.weekday - 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text("Pompon's week", style: AppText.heading2),
        Text(
          'One theme a day. You can always pick something else.',
          style: AppText.note.copyWith(color: AppColors.textMuted),
        ),
        const SizedBox(height: AppSpace.md),
        for (var i = 0; i < DateTime.daysPerWeek; i++)
          _Day(
            weekdays[i],
            i == now.weekday - 1
                ? pick ?? PracticeTheme.plannedFor(now)
                : PracticeTheme.plannedFor(
                    DateTime(now.year, now.month, monday + i),
                  ),
            isToday: i == now.weekday - 1,
          ),
        const SizedBox(height: AppSpace.lg),
        if ((pick, onStart) case (final pick?, final onStart?))
          SquishyButton(
            label: 'Start ${pick.object}',
            icon: AppIcons.play,
            onPressed: () {
              Navigator.pop(context);
              onStart();
            },
          )
        else
          SquishyButton(
            label: 'Close',
            onPressed: () => Navigator.pop(context),
          ),
      ],
    );
  },
);

class _Day extends StatelessWidget {
  const _Day(this.name, this.theme, {required this.isToday});

  final String name;
  final PracticeTheme theme;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.md,
          vertical: AppSpace.xs,
        ),
        decoration: BoxDecoration(
          color: isToday ? AppColors.primarySoft : null,
          border: Border.all(
            color: isToday ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          children: [
            RowBadge(
              theme.icon,
              tone: isToday ? BadgeTone.onBlue : BadgeTone.soft,
            ),
            const SizedBox(width: AppSpace.md),
            Expanded(
              flex: 4,
              child: Text(
                name,
                style: AppText.note.copyWith(color: AppColors.textMuted),
              ),
            ),
            Expanded(
              flex: 7,
              // "Today" goes under a long theme.
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: AppSpace.sm,
                children: [
                  Text(theme.title, style: AppText.note),
                  if (isToday)
                    Text(
                      'Today',
                      style: AppText.label.copyWith(
                        color: AppColors.primaryText,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
