import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/mic_help_sheet.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/speech_bubble.dart';
import '../plan/plan_sheet.dart';
import 'settings_page.dart';

/// Answers to what goes wrong most often.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsPage(
      'Help',
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const ExcludeSemantics(child: StandingPompon(height: 104)),
            const SizedBox(width: AppSpace.sm),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.xl),
                child: SpeechBubble.line('Un souci ?', 'Something wrong?'),
              ),
            ),
          ],
        ),
        RowTile(
          leading: const RowBadge(AppIcons.mic),
          title: "Pompon can't hear me",
          onTap: () => showMicHelp(context),
        ),
        RowTile(
          leading: const RowBadge(AppIcons.listen),
          title: "I can't hear Pompon",
          onTap: () => context.push('/settings/sound'),
        ),
        RowTile(
          leading: const RowBadge(AppIcons.goal),
          title: 'Change my plan',
          onTap: () => showPlanSheet(context),
        ),
      ],
    );
  }
}
