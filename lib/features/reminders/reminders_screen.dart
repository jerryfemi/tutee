import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/now_provider.dart';
import '../../app/providers.dart';
import '../../app/reminder_providers.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/pompon/pompon_says.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../data/models/models.dart';
import '../settings/settings_page.dart';
import 'reminder_choices.dart';

/// Reminders, on phones. The phone asks the learner the first time one is
/// turned on.
class RemindersScreen extends HookConsumerWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(notificationServiceProvider);
    final settings =
        ref.watch(progressProvider).value?.settings ?? const LearnerSettings();
    final refused = useState(false);

    // Looks again when the learner comes back from the phone's settings.
    final now = ref.watch(nowProvider);
    final allowed = useFuture(
      useMemoized(service.isAllowed, [now, refused.value]),
    ).data;
    final blocked =
        allowed == false && (refused.value || settings.reminders.anyOn);

    Future<void> change(Reminders reminders) async {
      if (reminders.anyOn && !await service.ask()) {
        if (context.mounted) refused.value = true;
        // Turning one off, or changing the time, needs no permission.
        if (!settings.reminders.anyOn) return;
      } else if (context.mounted) {
        refused.value = false;
      }
      await ref
          .read(progressProvider.notifier)
          .setSettings(settings.copyWith(reminders: reminders));
    }

    return SettingsPage(
      'Reminders',
      children: [
        if (!service.isSupported)
          const RowTile(
            leading: RowBadge(AppIcons.bell),
            title: 'Only in the phone app',
            note: "A browser can't remind you once the page is closed.",
          )
        else ...[
          if (blocked)
            const RowTile(
              leading: RowBadge(AppIcons.bell, tone: BadgeTone.coral),
              title: 'Notifications are off',
              note:
                  "Open your phone's settings, find Tutee, and allow "
                  'notifications.',
              tone: RowTone.coral,
            ),
          ReminderChoices(reminders: settings.reminders, onChanged: change),
          const PomponSays('On y va ?', 'Ten minutes is plenty.'),
        ],
      ],
    );
  }
}
