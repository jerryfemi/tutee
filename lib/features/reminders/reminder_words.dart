import 'package:flutter/material.dart';

import '../../core/services/notification_service.dart';
import '../../core/text/french_text.dart';
import '../../data/models/models.dart';
import '../../domain/reminder_plan.dart';

extension ReminderNotice on PlannedReminder {
  /// A nudge from Pompon. Never about what was missed.
  Notice get notice {
    final (title, body) = switch (kind) {
      ReminderKind.daily => ('On y va ?', 'Ten minutes is plenty.'),
      ReminderKind.words => (
        'On révise ?',
        count == 1
            ? '1 word is ready to review.'
            : '$count words are ready to review.',
      ),
      ReminderKind.streak => (
        'On continue ?',
        'One lesson or review today keeps your $count-day streak.',
      ),
    };
    return (at: at, title: title.withFrenchSpacing, body: body);
  }
}

extension ReminderSummary on Reminders {
  TimeOfDay get time =>
      TimeOfDay(hour: minuteOfDay ~/ 60, minute: minuteOfDay % 60);

  /// For the row in Settings.
  String summary(BuildContext context) => switch (this) {
    Reminders(anyOn: false) => 'Off',
    Reminders(daily: true, days: Set(length: 7)) =>
      'Every day at ${time.format(context)}',
    _ => 'On, at ${time.format(context)}',
  };
}
