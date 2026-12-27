import 'package:flutter/material.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/mic_help_sheet.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import 'mic_check.dart';
import 'settings_page.dart';
import 'speaker_check.dart';

/// Is the mic working, and can the learner hear Pompon?
class SoundScreen extends StatelessWidget {
  const SoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsPage(
      'Mic and sound',
      children: [
        const MicCheck(),
        const SpeakerCheck(),
        RowTile(
          leading: const RowBadge(AppIcons.hint),
          title: 'Still not working?',
          note: 'Three quick things to try',
          onTap: () => showMicHelp(context),
        ),
      ],
    );
  }
}
