import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../domain/course/course_map.dart';

/// What a level is called, beside its stop.
class StopName extends StatelessWidget {
  const StopName({
    super.key,
    required this.level,
    required this.before,
    required this.state,
    this.isGoal = false,
    required this.alignRight,
  });

  final LevelProgress level;

  /// The level it opens after. Null for the first.
  final LevelProgress? before;
  final CourseState state;
  final bool isGoal;
  final bool alignRight;

  @override
  Widget build(BuildContext context) {
    final align = alignRight ? TextAlign.right : TextAlign.left;
    final (note, color) = switch (state) {
      CourseState.done => ('Done', AppColors.successText),
      CourseState.now => (
        'Unit ${level.now?.summary.number} of ${level.units.length}',
        AppColors.primaryText,
      ),
      CourseState.later when isGoal => ('Your goal', AppColors.accentText),
      CourseState.later => (
        before == null ? 'Coming up' : 'After ${before!.code.code}',
        AppColors.textMuted,
      ),
    };
    return ExcludeSemantics(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            level.summary.name,
            style: AppText.heading3,
            textAlign: align,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            note,
            style: AppText.caption.copyWith(color: color),
            textAlign: align,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
