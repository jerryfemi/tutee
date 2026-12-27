import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/squishy_button.dart';

/// How the answer starts. Asking costs nothing.
Future<void> showHintSheet(
  BuildContext context, {
  required String startsWith,
}) => showAppSheet<void>(
  context,
  builder: (context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          const ExcludeSemantics(child: StandingPompon(height: 84)),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('A little help', style: AppText.heading2),
                Text(
                  'Take your time. A guess is fine too.',
                  style: AppText.note.copyWith(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: AppSpace.lg),
      Container(
        padding: const EdgeInsets.all(AppSpace.lg),
        decoration: BoxDecoration(
          color: AppColors.primarySoft,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'It starts with',
              style: AppText.caption.copyWith(color: AppColors.textMuted),
            ),
            Text(
              '${startsWith.withFrenchSpacing}…',
              style: AppText.frenchLine.copyWith(color: AppColors.primaryText),
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpace.lg),
      SquishyButton(
        label: 'Back to the question',
        onPressed: () => Navigator.pop(context),
      ),
    ],
  ),
);
