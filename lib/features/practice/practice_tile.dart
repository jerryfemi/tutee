import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/squishy_button.dart';

/// Something to practise. [wide] puts its icon and words side by side.
///
/// A [locked] one lies flat with a lock, and can still be pressed to hear what
/// opens it.
class PracticeTile extends StatelessWidget {
  const PracticeTile({
    super.key,
    required this.icon,
    required this.title,
    required this.note,
    required this.onPressed,
    this.locked = false,
    this.wide = false,
    this.outlined = false,
  });

  final AppIcons icon;
  final String title;
  final String note;

  /// Null when there is nothing to do or to explain.
  final VoidCallback? onPressed;
  final bool locked;
  final bool wide;

  /// On a white sheet, where the tile itself doesn't stand out.
  final bool outlined;

  static const _edge = 4.0;

  @override
  Widget build(BuildContext context) {
    final muted = locked || onPressed == null;
    final badge = RowBadge(
      icon,
      tone: muted ? BadgeTone.waiting : BadgeTone.soft,
    );
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppText.title.copyWith(color: muted ? AppColors.textMuted : null),
        ),
        Text(note, style: AppText.caption.copyWith(color: AppColors.textMuted)),
      ],
    );

    return MergeSemantics(
      child: SquishyPressable(
        onPressed: onPressed,
        face: muted ? AppColors.primarySoft : AppColors.surface,
        edgeColor: muted ? Colors.transparent : AppColors.iconButtonEdge,
        borderColor: outlined ? AppColors.border : null,
        fadeWhenDisabled: false,
        edge: _edge,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.md),
          child: wide
              ? Row(
                  children: [
                    badge,
                    const SizedBox(width: AppSpace.md),
                    Expanded(child: words),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        badge,
                        if (locked)
                          const AppIcon(
                            AppIcons.lock,
                            size: 20,
                            color: AppColors.textMuted,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpace.sm),
                    words,
                  ],
                ),
        ),
      ),
    );
  }
}
