import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/reminder_providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_switch.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/phone_page.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../plan/plan_sheet.dart';
import '../reminders/reminder_words.dart';
import 'speed_sheet.dart';
import 'speed_words.dart';

/// The Me tab, until the profile has its own design approved.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: AsyncView(
        value: ref.watch(progressProvider),
        onRetry: () => ref.invalidate(progressProvider),
        builder: (progress) {
          final settings = progress.settings;
          final plan = progress.plan;

          return PhonePage(
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpace.phoneGutter),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpace.md,
                    children: [
                      Semantics(
                        header: true,
                        child: Text('Settings', style: AppText.heading2),
                      ),
                      RowTile(
                        leading: const RowBadge(AppIcons.goal),
                        title: 'Your plan',
                        note: plan == null
                            ? 'Set a goal'
                            : '${plan.goal.code}, ${plan.minutesPerDay} '
                                  'minutes a day',
                        onTap: () => showPlanSheet(context),
                      ),
                      RowTile(
                        leading: const RowBadge(AppIcons.slower),
                        title: 'Speaking speed',
                        note: settings.speed.title,
                        onTap: () => showSpeedSheet(context),
                      ),
                      if (ref.watch(notificationServiceProvider).isSupported)
                        RowTile(
                          leading: const RowBadge(AppIcons.bell),
                          title: 'Reminders',
                          note: settings.reminders.summary(context),
                          onTap: () => context.push('/settings/reminders'),
                        ),
                      RowTile(
                        leading: const RowBadge(AppIcons.mic),
                        title: 'Microphone and sound',
                        note: 'Test them',
                        onTap: () => context.push('/settings/sound'),
                      ),
                      RowTile(
                        leading: const RowBadge(AppIcons.translate),
                        title: 'Show English help',
                        note: 'Under what Pompon says',
                        trailing: AppSwitch(on: settings.showEnglish),
                        onTap: () => ref
                            .read(progressProvider.notifier)
                            .setSettings(
                              settings.copyWith(
                                showEnglish: !settings.showEnglish,
                              ),
                            ),
                      ),
                      RowTile(
                        leading: const RowBadge(AppIcons.shield),
                        title: 'Privacy',
                        note: 'What happens to your voice',
                        onTap: () => context.push('/settings/privacy'),
                      ),
                      RowTile(
                        leading: const RowBadge(AppIcons.help),
                        title: 'Help',
                        note: 'When something goes wrong',
                        onTap: () => context.push('/settings/help'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
