import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';

/// A quiet action under the main one, such as "Leave for now" or "Slower".
class TextLink extends StatelessWidget {
  const TextLink(
    this.label, {
    super.key,
    required this.onPressed,
    this.icon,
    this.color = AppColors.primaryText,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppIcons? icon;

  /// White on a blue screen.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size.square(AppSpace.minTouch),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon case final icon?) ...[
            AppIcon(icon, size: 22, color: color),
            const SizedBox(width: AppSpace.sm),
          ],
          Flexible(
            child: Text(label, style: AppText.label.copyWith(color: color)),
          ),
        ],
      ),
    );
  }
}
