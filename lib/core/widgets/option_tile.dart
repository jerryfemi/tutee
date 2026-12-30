import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../text/french_text.dart';
import 'motion/nudge.dart';
import 'pop_in.dart';
import 'squishy_button.dart';

enum OptionTileState {
  idle,
  selected,
  correct,
  retry,

  /// Already paired up in a matching drill.
  matched;

  ({Color face, Color border, Color edge, Color content}) get colors =>
      switch (this) {
        idle => (
            face: AppColors.surface,
            border: AppColors.border,
            edge: AppColors.iconButtonEdge,
            content: AppColors.text,
          ),
        selected => (
            face: AppColors.primarySoft,
            border: AppColors.primary,
            edge: AppColors.primary,
            content: AppColors.primaryText,
          ),
        correct => (
            face: AppColors.successSoft,
            border: AppColors.successStrong,
            edge: AppColors.successStrong,
            content: AppColors.successText,
          ),
        retry => (
            face: AppColors.accentSoft,
            border: AppColors.accentText,
            edge: AppColors.accentSoftEdge,
            content: AppColors.accentText,
          ),
        matched => (
            face: AppColors.bg,
            border: AppColors.border,
            edge: AppColors.border,
            content: AppColors.textMuted,
          ),
      };

  /// Every meaning has an icon as well as a colour.
  AppIcons? get icon => switch (this) {
        correct => AppIcons.done,
        retry => AppIcons.replay,
        matched => AppIcons.tick,
        idle || selected => null,
      };

  /// What a screen reader says for [text] in this state.
  String spoken(String text) => switch (this) {
        idle => text,
        selected => '$text, selected',
        correct => '$text, correct',
        retry => '$text, not this one',
        matched => '$text, matched',
      };
}

/// One answer to tap. Pass no [onPressed] once the question has been answered.
class OptionTile extends StatelessWidget {
  const OptionTile(
    this.text, {
    super.key,
    this.state = OptionTileState.idle,
    this.dense = false,
    this.onPressed,
  });

  final String text;
  final OptionTileState state;

  /// Smaller text and margins, for two columns side by side.
  final bool dense;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = state.colors;

    final tile = SquishyPressable(
      onPressed: onPressed,
      face: colors.face,
      edgeColor: colors.edge,
      borderColor: colors.border,
      edge: 4,
      // Answered tiles can't be pressed but must keep their colours.
      fadeWhenDisabled: false,
      semanticLabel: state.spoken(text),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: dense ? AppSpace.md : AppSpace.lg,
              vertical: dense ? AppSpace.sm : AppSpace.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text.withFrenchSpacing,
                    style: (dense ? AppText.note : AppText.title)
                        .copyWith(color: colors.content),
                  ),
                ),
                if (state.icon case final icon?) ...[
                  const SizedBox(width: AppSpace.sm),
                  PopIn(
                    child: AppIcon(
                      icon,
                      size: dense ? 20 : 24,
                      color: state == OptionTileState.matched
                          ? AppColors.successStrong
                          : colors.content,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return Nudge(when: state == OptionTileState.retry, child: tile);
  }
}
