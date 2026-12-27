import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// What Pompon says or asks, with its tail corner towards him: bottom left.
class SpeechBubble extends StatelessWidget {
  const SpeechBubble({super.key, this.label, required this.child});

  /// A short line above, such as "Pick one".
  final String? label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.md,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.md),
          topRight: Radius.circular(AppRadius.md),
          bottomRight: Radius.circular(AppRadius.md),
          bottomLeft: Radius.circular(AppRadius.xs),
        ),
        boxShadow: AppShadows.float,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label case final label?) ...[
            Text(
              label,
              style: AppText.label.copyWith(color: AppColors.primaryText),
            ),
            const SizedBox(height: AppSpace.xs),
          ],
          child,
        ],
      ),
    );
  }
}
