import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/course/course_map.dart';
import 'dashed_ring.dart';

/// One level on the road: a round button, with a tick or a lock.
class RoadStop extends StatelessWidget {
  const RoadStop({
    super.key,
    required this.level,
    required this.state,
    this.isGoal = false,
    required this.onPressed,
  });

  final LevelProgress level;

  /// Not always [level]'s own: a new level lights up only once Pompon gets
  /// there.
  final CourseState state;

  /// The level the learner wants to reach: a flag and a dashed ring, until
  /// they are there.
  final bool isGoal;
  final VoidCallback onPressed;

  /// Including the halo of the current stop.
  static const size = 92.0;
  static const _button = 76.0;
  static const _badge = 28.0;

  @override
  Widget build(BuildContext context) {
    final goalAhead = isGoal && state == CourseState.later;
    final (face, edge, content, badge) = switch (state) {
      CourseState.done => (
        AppColors.successStrong,
        AppColors.successStrongEdge,
        AppColors.onPrimary,
        AppIcons.tick,
      ),
      CourseState.now => (
        AppColors.primary,
        AppColors.primaryEdge,
        AppColors.onPrimary,
        null,
      ),
      CourseState.later when isGoal => (
        AppColors.surface,
        AppColors.accentSoftEdge,
        AppColors.accentText,
        AppIcons.goal,
      ),
      CourseState.later => (
        AppColors.surface,
        AppColors.iconButtonEdge,
        AppColors.textMuted,
        AppIcons.lock,
      ),
    };
    final status = switch (state) {
      CourseState.done => 'done',
      CourseState.now => 'you are here',
      CourseState.later => 'locked',
    };
    final goal = isGoal ? ', your goal' : '';

    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (state == CourseState.now)
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.iconButtonEdge,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          if (goalAhead)
            const Positioned.fill(child: CustomPaint(painter: DashedRing())),
          SquishyPressable(
            onPressed: onPressed,
            semanticLabel: '${level.code.code}, ${level.summary.name}, $status$goal',
            face: face,
            edgeColor: edge,
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: SizedBox.square(
              dimension: _button,
              child: ExcludeSemantics(
                child: Center(
                  child: Text(
                    level.code.code,
                    // The circle can't grow with the text.
                    textScaler: MediaQuery.textScalerOf(
                      context,
                    ).clamp(maxScaleFactor: 1.3),
                    style: AppText.button.copyWith(color: content),
                  ),
                ),
              ),
            ),
          ),
          if (badge != null)
            Positioned(
              top: 0,
              right: AppSpace.xs,
              child: IgnorePointer(
                child: Container(
                  width: _badge,
                  height: _badge,
                  decoration: BoxDecoration(
                    color: goalAhead ? AppColors.accentSoft : AppColors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.border, width: 2),
                  ),
                  child: AppIcon(
                    badge,
                    size: 16,
                    color: switch (state) {
                      CourseState.done => AppColors.successStrong,
                      _ when goalAhead => AppColors.accentText,
                      _ => AppColors.textMuted,
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
