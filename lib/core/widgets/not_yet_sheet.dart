import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'app_sheet.dart';
import 'pompon/standing_pompon.dart';
import 'squishy_button.dart';

/// Explains what opens something locked, and offers the way there.
Future<void> showNotYetSheet(
  BuildContext context, {
  String title = 'Not yet, but soon',
  required String message,
  required String continueLabel,
  required VoidCallback onContinue,
  String? lookLabel,
  VoidCallback? onLook,
}) =>
    showAppSheet<void>(
      context,
      builder: (context) {
        void close(VoidCallback then) {
          Navigator.pop(context);
          then();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: StandingPompon(height: 108)),
            const SizedBox(height: AppSpace.xs),
            Text(
              title,
              style: AppText.heading2,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpace.xs),
            Text(
              message,
              style: AppText.note.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpace.lg),
            SquishyButton(
              label: continueLabel,
              icon: AppIcons.play,
              onPressed: () => close(onContinue),
            ),
            if ((lookLabel, onLook) case (final label?, final onLook?)) ...[
              const SizedBox(height: AppSpace.md),
              SquishyButton(
                label: label,
                variant: SquishyVariant.soft,
                onPressed: () => close(onLook),
              ),
            ],
          ],
        );
      },
    );
