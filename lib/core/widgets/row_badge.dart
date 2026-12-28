import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';

enum BadgeTone {
  soft,
  done,
  locked,
  coral,

  /// White, for something soft blue that isn't open yet.
  waiting,

  /// White, for a blue row.
  onBlue,
}

/// The round icon at the start of a row.
class RowBadge extends StatelessWidget {
  const RowBadge(this.icon, {super.key, this.tone = BadgeTone.soft});

  const RowBadge.done({super.key})
    : icon = AppIcons.tick,
      tone = BadgeTone.done;

  const RowBadge.locked({super.key})
    : icon = AppIcons.lock,
      tone = BadgeTone.locked;

  final AppIcons icon;
  final BadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, content) = switch (tone) {
      BadgeTone.soft => (AppColors.primarySoft, AppColors.primaryText),
      BadgeTone.done => (AppColors.successStrong, AppColors.onPrimary),
      BadgeTone.locked => (AppColors.primarySoft, AppColors.textMuted),
      BadgeTone.waiting => (AppColors.surface, AppColors.textMuted),
      BadgeTone.coral => (AppColors.surface, AppColors.accentText),
      BadgeTone.onBlue => (AppColors.surface, AppColors.primaryText),
    };
    return Container(
      width: AppSpace.minTouch,
      height: AppSpace.minTouch,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: AppIcon(icon, size: 22, color: content),
    );
  }
}
