import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../domain/course/course_map.dart';

/// What a level is called, next to its stop.
class StopName extends StatelessWidget {
  const StopName({
    super.key,
    required this.level,
    required this.before,
    required this.state,
    this.isGoal = false,
    required this.align,
  });

  final LevelProgress level;

  /// The level it opens after. Null for the first.
  final LevelProgress? before;
  final CourseState state;
  final bool isGoal;

  /// Which side of its room the name stands against: its stop's.
  final Alignment align;

  @override
  Widget build(BuildContext context) {
    final textAlign = switch (align.x) {
      < 0 => TextAlign.left,
      > 0 => TextAlign.right,
      _ => TextAlign.center,
    };
    final (note, color) = switch (state) {
      CourseState.done => ('Done', AppColors.successText),
      CourseState.now when !level.isAvailable => ('Soon', AppColors.primaryText),
      CourseState.now => (
        'Unit ${level.now?.summary.number} of ${level.units.length}',
        AppColors.primaryText,
      ),
      CourseState.later when isGoal => ('Your goal', AppColors.accentText),
      CourseState.later when !level.isAvailable => (
        'Soon',
        AppColors.textMuted,
      ),
      CourseState.later => (
        before == null ? 'Coming up' : 'After ${before!.code.code}',
        AppColors.textMuted,
      ),
    };
    return ExcludeSemantics(
      child: Column(
        mainAxisAlignment: switch (align.y) {
          < 0 => MainAxisAlignment.start,
          > 0 => MainAxisAlignment.end,
          _ => MainAxisAlignment.center,
        },
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            level.summary.name,
            style: AppText.heading3,
            textAlign: textAlign,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            note,
            style: AppText.caption.copyWith(color: color),
            textAlign: textAlign,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
