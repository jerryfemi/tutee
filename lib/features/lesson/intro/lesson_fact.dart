import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';

/// One thing to know before a lesson, such as "15 min".
class LessonFact extends StatelessWidget {
  const LessonFact(this.icon, this.label, {super.key});

  final AppIcons icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.xs,
        vertical: AppSpace.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        children: [
          AppIcon(icon, size: 22, color: AppColors.primaryText),
          const SizedBox(height: AppSpace.xs),
          Text(label, style: AppText.label, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
