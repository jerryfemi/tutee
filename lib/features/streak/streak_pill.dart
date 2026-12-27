import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';

/// The day streak in a corner. Tapping it opens the streak sheet.
class StreakPill extends StatelessWidget {
  const StreakPill({super.key, required this.days, required this.onPressed});

  final int days;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SquishyPressable(
      onPressed: onPressed,
      semanticLabel: '$days day streak',
      face: AppColors.surface,
      edgeColor: AppColors.iconButtonEdge,
      edge: 4,
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpace.minTouch),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg,
            vertical: AppSpace.sm,
          ),
          child: ExcludeSemantics(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(
                  AppIcons.streak,
                  size: 22,
                  color: AppColors.accentText,
                ),
                const SizedBox(width: AppSpace.xs),
                Text('$days', style: AppText.heading3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
