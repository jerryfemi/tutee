import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/course/course_map.dart';

/// A1 to C2 in a row, to jump between levels.
class LevelChips extends StatelessWidget {
  const LevelChips({
    super.key,
    required this.levels,
    required this.selected,
    required this.onSelected,
  });

  final List<LevelProgress> levels;
  final LevelProgress selected;
  final ValueChanged<LevelProgress> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (i, level) in levels.indexed) ...[
          if (i > 0) const SizedBox(width: AppSpace.xs),
          Expanded(child: _chip(level)),
        ],
      ],
    );
  }

  Widget _chip(LevelProgress level) {
    final on = level == selected;
    final (face, edge, content) = switch (level.state) {
      _ when on => (
        AppColors.primary,
        AppColors.primaryEdge,
        AppColors.onPrimary,
      ),
      CourseState.done => (
        AppColors.successSoft,
        AppColors.successSoft,
        AppColors.successText,
      ),
      CourseState.now => (
        AppColors.surface,
        AppColors.iconButtonEdge,
        AppColors.primaryText,
      ),
      CourseState.later => (
        AppColors.surface,
        AppColors.iconButtonEdge,
        AppColors.textMuted,
      ),
    };
    return Semantics(
      selected: on,
      child: SquishyPressable(
        onPressed: () => onSelected(level),
        semanticLabel: level.code.code,
        face: face,
        edgeColor: edge,
        edge: 4,
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: ExcludeSemantics(
          child: SizedBox(
            height: AppSpace.minTouch,
            child: Center(
              child: FittedBox(
                child: Text(
                  level.code.code,
                  style: AppText.frenchSmall.copyWith(color: content),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
