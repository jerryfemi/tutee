import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon_says.dart';
import '../../data/models/models.dart';
import '../reminders/reminder_choices.dart';

/// The reminder choices, which a browser can't show in Settings. Nothing is
/// planned from here.
class RemindersDemo extends HookWidget {
  const RemindersDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final reminders = useState(const Reminders(daily: true));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ReminderChoices(
          reminders: reminders.value,
          onChanged: (changed) => reminders.value = changed,
        ),
        const SizedBox(height: AppSpace.md),
        const PomponSays('On y va ?', 'Ten minutes is plenty.'),
      ],
    );
  }
}
