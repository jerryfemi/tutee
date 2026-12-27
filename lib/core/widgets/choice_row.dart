import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'option_tile.dart';
import 'row_badge.dart';
import 'squishy_button.dart';

/// One of a few answers about the learner, with a line to explain it. There
/// is no right one: for drills, use OptionTile.
class ChoiceRow extends StatelessWidget {
  const ChoiceRow({
    super.key,
    this.icon,
    required this.title,
    this.note,
    required this.selected,
    required this.onPressed,
  });

  final AppIcons? icon;
  final String title;
  final String? note;
  final bool selected;
  final VoidCallback onPressed;

  static const _mark = 24.0;

  @override
  Widget build(BuildContext context) {
    final state = selected ? OptionTileState.selected : OptionTileState.idle;
    final colors = state.colors;

    return SquishyPressable(
      onPressed: onPressed,
      face: colors.face,
      edgeColor: colors.edge,
      borderColor: colors.border,
      edge: 4,
      semanticLabel: [state.spoken(title), ?note].join('. '),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.md),
          child: Row(
            children: [
              if (icon case final icon?) ...[
                RowBadge(
                  icon,
                  tone: selected ? BadgeTone.onBlue : BadgeTone.soft,
                ),
                const SizedBox(width: AppSpace.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppText.bodyBold),
                    if (note case final note?)
                      Text(
                        note,
                        style: AppText.caption.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpace.sm),
              if (selected)
                const AppIcon(
                  AppIcons.done,
                  size: _mark,
                  color: AppColors.primary,
                )
              else
                Container(
                  width: _mark,
                  height: _mark,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.iconButtonEdge,
                      width: 2,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
