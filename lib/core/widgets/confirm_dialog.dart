import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'squishy_button.dart';

/// Asks before doing something the learner may not have meant. True only when
/// they pick [confirmLabel]; staying is the main button.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String stayLabel,
  required String confirmLabel,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppLayout.phoneWidth),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpace.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title,
                  style: AppText.heading2, textAlign: TextAlign.center),
              const SizedBox(height: AppSpace.sm),
              Text(
                message,
                style: AppText.body.copyWith(color: AppColors.textMuted),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpace.xl),
              SquishyButton(
                label: stayLabel,
                onPressed: () => Navigator.pop(context, false),
              ),
              const SizedBox(height: AppSpace.md),
              SquishyButton(
                label: confirmLabel,
                variant: SquishyVariant.soft,
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  return confirmed ?? false;
}
