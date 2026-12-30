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
  });

  final UnitProgress unit;
  final bool levelIsOpen;
  final VoidCallback onTap;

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
      CourseState.now when summary.isAvailable => 'Now',
      CourseState.now => 'Soon', // still being written
      CourseState.later when !levelIsOpen => 'Locked',
      CourseState.later => unit.isSkipped ? 'Soon' : 'Next',
    };
    final open = state != CourseState.later && summary.isAvailable;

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
      muted: levelIsOpen && state == CourseState.later,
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
