import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../text/french_text.dart';
import 'pop_in.dart';
import 'squishy_button.dart';

enum OptionTileState { idle, selected, correct, retry }

/// One answer to tap. Correct and retry always show an icon as well as a
/// colour. Pass no [onPressed] once the question has been answered.
class OptionTile extends StatelessWidget {
  const OptionTile(
    this.text, {
    super.key,
    this.state = OptionTileState.idle,
    this.onPressed,
  });

  final String text;
  final OptionTileState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final (face, border, edge, content) = switch (state) {
      OptionTileState.idle => (
          AppColors.surface,
          AppColors.border,
          AppColors.iconButtonEdge,
          AppColors.text,
        ),
      OptionTileState.selected => (
          AppColors.primarySoft,
          AppColors.primary,
          AppColors.primaryEdge,
          AppColors.primaryText,
        ),
      OptionTileState.correct => (
          AppColors.successSoft,
          AppColors.successStrong,
          AppColors.successStrongEdge,
          AppColors.successText,
        ),
      OptionTileState.retry => (
          AppColors.accentSoft,
          AppColors.accentEdge,
          AppColors.accentEdge,
          AppColors.accentText,
        ),
    };
    final icon = switch (state) {
      OptionTileState.correct => AppIcons.tick,
      OptionTileState.retry => AppIcons.replay,
      _ => null,
    };
    final spoken = switch (state) {
      OptionTileState.idle => text,
      OptionTileState.selected => '$text, selected',
      OptionTileState.correct => '$text, correct',
      OptionTileState.retry => '$text, not this one',
    };

    return SquishyPressable(
      onPressed: onPressed,
      face: face,
      edgeColor: edge,
      borderColor: border,
      edge: 4,
      // Answered tiles can't be pressed but must keep their colours.
      fadeWhenDisabled: false,
      semanticLabel: spoken,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpace.lg, vertical: AppSpace.md),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text.withFrenchSpacing,
                    style: AppText.bodyBold.copyWith(color: content),
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: AppSpace.sm),
                  PopIn(child: AppIcon(icon, size: 24, color: content)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
