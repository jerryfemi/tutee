import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'option_tile.dart';
import 'squishy_button.dart';

/// A short choice that stands beside others, such as "20 min". Blue when it
/// is the one.
class ChoiceTile extends StatelessWidget {
  const ChoiceTile({
    super.key,
    required this.title,
    required this.note,
    required this.selected,
    required this.onPressed,
  });

  final String title;
  final String note;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final state = selected ? OptionTileState.selected : OptionTileState.idle;

    return SquishyPressable(
      onPressed: onPressed,
      face: selected ? AppColors.primary : AppColors.surface,
      edgeColor: selected ? AppColors.primaryEdge : AppColors.iconButtonEdge,
      // Shows on a white sheet too.
      borderColor: selected ? null : AppColors.border,
      edge: 4,
      semanticLabel: '${state.spoken(title)}. $note',
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.xs,
            vertical: AppSpace.md,
          ),
          child: Column(
            children: [
              // One line each, however large the text is.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  style: AppText.heading3.copyWith(
                    color: selected ? AppColors.onPrimary : AppColors.text,
                  ),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  note,
                  style: AppText.caption.copyWith(
                    color: selected ? AppColors.onPrimary : AppColors.textMuted,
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

/// [ChoiceTile]s side by side, all the same width.
class ChoiceTiles extends StatelessWidget {
  const ChoiceTiles({super.key, required this.children});

  final List<ChoiceTile> children;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpace.sm,
      children: [for (final tile in children) Expanded(child: tile)],
    );
  }
}
