import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'app_sheet.dart';
import 'row_badge.dart';
import 'row_tile.dart';
import 'squishy_button.dart';

/// Three things to try when Pompon can't hear the learner.
Future<void> showMicHelp(BuildContext context) => showAppSheet<void>(
  context,
  builder: (context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        "Let's fix your mic",
        style: AppText.heading2,
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: AppSpace.xs),
      Text(
        'Three quick things to try',
        style: AppText.note.copyWith(color: AppColors.textMuted),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: AppSpace.md),
      const RowTile(
        leading: RowBadge(AppIcons.lock),
        title: 'Allow it',
        note: kIsWeb
            ? 'Open the site settings beside the web address and allow the '
                  'microphone. Then reload the page.'
            : "Open your phone's settings, find Tutee, and turn on the "
                  'microphone.',
      ),
      const RowTile(
        leading: RowBadge(AppIcons.endCall),
        title: 'Free it',
        note: 'Close calls and other apps that may be using it.',
      ),
      const RowTile(
        leading: RowBadge(AppIcons.listen),
        title: 'Check your headset',
        note: 'Unplug it or turn it off, then try without it.',
      ),
      const SizedBox(height: AppSpace.md),
      SquishyButton(label: 'Got it', onPressed: () => Navigator.pop(context)),
    ],
  ),
);
