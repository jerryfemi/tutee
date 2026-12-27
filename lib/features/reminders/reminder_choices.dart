import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_switch.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import 'day_picker.dart';
import 'reminder_words.dart';
import 'time_sheet.dart';

/// Which reminders to get, when, and on which days.
class ReminderChoices extends StatelessWidget {
  const ReminderChoices({
    super.key,
    required this.reminders,
    required this.onChanged,
  });

  final Reminders reminders;
  final ValueChanged<Reminders> onChanged;

  @override
  Widget build(BuildContext context) {
    Future<void> pickTime() async {
      final minute = await showTimeSheet(
        context,
        minuteOfDay: reminders.minuteOfDay,
      );
      if (minute != null) onChanged(reminders.copyWith(minuteOfDay: minute));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        RowTile(
          leading: const RowBadge(AppIcons.bell),
          title: 'Daily reminder',
          note: 'A nudge if you have not studied yet',
          trailing: AppSwitch(on: reminders.daily),
          onTap: () => onChanged(reminders.copyWith(daily: !reminders.daily)),
        ),
        if (reminders.daily)
          DayPicker(
            days: reminders.days,
            onChanged: (days) => onChanged(reminders.copyWith(days: days)),
          ),
        RowTile(
          leading: const RowBadge(AppIcons.cards),
          title: 'Words ready to review',
          note: 'Once a day at most',
          trailing: AppSwitch(on: reminders.words),
          onTap: () => onChanged(reminders.copyWith(words: !reminders.words)),
        ),
        RowTile(
          leading: const RowBadge(AppIcons.streak),
          title: 'Streak reminder',
          note: 'Only when it is about to end',
          trailing: AppSwitch(on: reminders.streak),
          onTap: () => onChanged(reminders.copyWith(streak: !reminders.streak)),
        ),
        if (reminders.anyOn)
          _Time(reminders.time.format(context), onPressed: pickTime),
      ],
    );
  }
}

class _Time extends StatelessWidget {
  const _Time(this.time, {required this.onPressed});

  final String time;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SquishyPressable(
      onPressed: onPressed,
      face: AppColors.surface,
      edgeColor: AppColors.iconButtonEdge,
      semanticLabel: 'Remind me at $time. Change it',
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.lg),
          child: Column(
            children: [
              Text(
                'Remind me at',
                style: AppText.label.copyWith(color: AppColors.textMuted),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  time,
                  style: AppText.heading1.copyWith(
                    color: AppColors.primaryText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
