import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import 'credits_sheet.dart';
import 'settings_page.dart';

/// What the app keeps, and where. Must change with the app: see 5.4, 6.3 and
/// 7.1 in docs/PLAN.md.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsPage(
      'Privacy',
      children: [
        const _Promise(
          AppIcons.mic,
          'Your voice',
          'When you record yourself, the sound stays on this device. Each '
              'recording replaces the one before.',
        ),
        const _Promise(
          AppIcons.cards,
          'Your progress',
          'Your lessons, words and settings are saved on this device only. '
              "Removing the app or clearing its data removes them.",
        ),
        RowTile(
          leading: const RowBadge(AppIcons.star),
          title: 'Credits',
          note: 'Who made Pompon, the icons and the letters',
          onTap: () => showCreditsSheet(context),
        ),
      ],
    );
  }
}

class _Promise extends StatelessWidget {
  const _Promise(this.icon, this.title, this.text);

  final AppIcons icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SettingsCard(
      children: [
        Align(alignment: Alignment.centerLeft, child: RowBadge(icon)),
        const SizedBox(height: AppSpace.md),
        Text(title, style: AppText.heading3),
        const SizedBox(height: AppSpace.xs),
        Text(text, style: AppText.note.copyWith(color: AppColors.textMuted)),
      ],
    );
  }
}
