import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/row_tile.dart';
import '../../domain/course/course_map.dart';

/// One unit of a level.
class UnitRow extends StatelessWidget {
  const UnitRow({
    super.key,
    required this.unit,
    required this.levelIsOpen,
    required this.onTap,
    this.unlocked = false,
  });

  final UnitProgress unit;
  final bool levelIsOpen;
  final VoidCallback onTap;

  /// Opens it before the learner gets there, in a test build.
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final UnitProgress(:summary, :state) = unit;
    final (circle, number) = switch (state) {
      CourseState.done => (AppColors.successSoft, AppColors.successText),
      CourseState.now => (AppColors.primary, AppColors.onPrimary),
      CourseState.later => (AppColors.primarySoft, AppColors.textMuted),
    };
    final end = switch (state) {
      CourseState.done => 'Replay',
      // Still being written or recorded.
      _ when !summary.isAvailable => 'Soon',
      CourseState.now => 'Now',
      CourseState.later when unlocked => 'Open',
      CourseState.later when !levelIsOpen => 'Locked',
      CourseState.later => 'Next',
    };
    final open =
        (state != CourseState.later || unlocked) && summary.isAvailable;

    return RowTile(
      leading: Container(
        width: AppSpace.minTouch,
        height: AppSpace.minTouch,
        decoration: BoxDecoration(color: circle, shape: BoxShape.circle),
        child: Center(
          child: FittedBox(
            child: Text(
              '${summary.number}',
              style: AppText.heading3.copyWith(color: number),
            ),
          ),
        ),
      ),
      title: summary.title,
      note: summary.focus,
      muted: levelIsOpen && state == CourseState.later && !open,
      outlined: state == CourseState.now,
      trailing: Text(
        end,
        style: AppText.label.copyWith(
          color: open ? AppColors.primaryText : AppColors.textMuted,
        ),
      ),
      onTap: open ? onTap : null,
    );
  }
}
