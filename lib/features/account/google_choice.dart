import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/squishy_button.dart';

/// Google first, or your email below.
class GoogleChoice extends StatelessWidget {
  const GoogleChoice({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SquishyButton(
          label: 'Continue with Google',
          variant: SquishyVariant.soft,
          onPressed: onPressed,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpace.sm),
          child: Row(
            spacing: AppSpace.md,
            children: [
              const Expanded(child: Divider()),
              Text(
                'or',
                style: AppText.label.copyWith(color: AppColors.textMuted),
              ),
              const Expanded(child: Divider()),
            ],
          ),
        ),
      ],
    );
  }
}
