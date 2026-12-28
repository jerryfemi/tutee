import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';

/// What a practice is about, small in the corner of Pompon's bubble.
class DrillTag extends StatelessWidget {
  const DrillTag(this.icon, this.label, {super.key});

  final AppIcons icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon, size: 16, color: AppColors.textMuted),
        const SizedBox(width: AppSpace.xs),
        Flexible(
          child: Text(
            label,
            style: AppText.label.copyWith(color: AppColors.textMuted),
          ),
        ),
      ],
    );
  }
}
