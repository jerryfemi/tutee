import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../domain/course/course_map.dart';
import 'road_painter.dart';
import 'road_shape.dart';
import 'road_stop.dart';
import 'stop_name.dart';

/// The road from A1 to C2 with Pompon beside the learner's level.
///
/// Give it [from], the level he stood at last time, and he walks from there:
/// the road turns blue behind him and the new level lights up.
class RoadMap extends HookWidget {
  const RoadMap({
    super.key,
    required this.course,
    required this.onLevel,
    this.from,
    this.onArrived,
  });

  final CourseMap course;
  final ValueChanged<LevelProgress> onLevel;
  final int? from;

  /// When he stands beside his level: straight away if he didn't have to walk.
  final VoidCallback? onArrived;

  static const _step = 100.0;
  static const _pompon = 74.0;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final here = course.currentIndex;
    // Kept, because [from] catches up as soon as he arrives.
    final start = useMemoized(() => min(from ?? here, here));
    final walk = useAnimationController(duration: AppMotion.levelUp);
    final done = useState(start == here);
    final hereKey = useMemoized(GlobalKey.new);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final stop = hereKey.currentContext;
        if (stop == null || !stop.mounted) return;
        Scrollable.ensureVisible(stop, alignment: 0.6);
        if (start != here) {
          still ? walk.value = 1 : await walk.forward();
          if (!context.mounted) return;
          done.value = true;
        }
        onArrived?.call();
      });
      return null;
    }, const []);

    // Larger text needs more room between the names.
    final step = MediaQuery.textScalerOf(
      context,
    ).scale(_step).clamp(_step, 2 * _step);

    return LayoutBuilder(
      builder: (context, box) {
        final shape = RoadShape(
          width: box.maxWidth,
          step: step,
          stops: course.levels.length,
        );
        return SizedBox(
          height: shape.height,
          child: AnimatedBuilder(
            animation: walk,
            builder: (context, _) {
              final position =
                  start +
                  (here - start) * AppMotion.ease.transform(walk.value);
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: RoadPainter(shape: shape, position: position),
                    ),
                  ),
                  for (final (i, level) in course.levels.indexed)
                    ..._stop(
                      shape,
                      i,
                      level,
                      state: switch (level.state) {
                        CourseState.now when !done.value => CourseState.later,
                        final state => state,
                      },
                      key: i == here ? hereKey : null,
                    ),
                  _walkingPompon(
                    shape,
                    position,
                    happy: done.value && start != here,
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  List<Widget> _stop(
    RoadShape shape,
    int i,
    LevelProgress level, {
    required CourseState state,
    Key? key,
  }) {
    final centre = shape.centre(i);
    const gap = RoadStop.size / 2 + AppSpace.md;
    final left = shape.isLeft(i);
    return [
      Positioned(
        key: key,
        left: centre.dx - RoadStop.size / 2,
        top: centre.dy - RoadStop.size / 2,
        child: RoadStop(
          level: level,
          state: state,
          isGoal: level.code == course.progress.plan?.goal,
          onPressed: () => onLevel(level),
        ),
      ),
      Positioned(
        left: left ? centre.dx + gap : AppSpace.phoneGutter,
        right: left ? AppSpace.phoneGutter : shape.width - centre.dx + gap,
        top: centre.dy - shape.step / 2,
        height: shape.step,
        child: StopName(
          level: level,
          before: i == 0 ? null : course.levels[i - 1],
          state: state,
          isGoal: level.code == course.progress.plan?.goal,
          alignRight: !left,
        ),
      ),
    ];
  }

  /// On the outer side of his stop, crossing over as he walks.
  Widget _walkingPompon(
    RoadShape shape,
    double position, {
    required bool happy,
  }) {
    final onRoad = shape.at(position);
    final stop = position.floor();
    final side = position == stop
        ? (shape.isLeft(stop) ? -1.0 : 1.0)
        : (shape.isLeft(stop) ? -1 : 1) * (1 - 2 * (position - stop));
    const reach = RoadStop.size / 2 + _pompon / 2 - AppSpace.md;
    final x = (onRoad.dx + side * reach).clamp(
      _pompon / 2,
      shape.width - _pompon / 2,
    );
    return Positioned(
      left: x - _pompon / 2,
      top: onRoad.dy - _pompon * 0.7,
      width: _pompon,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: Center(
            child: StandingPompon(
              height: _pompon,
              reaction: happy ? PomponReaction.happy : PomponReaction.none,
            ),
          ),
        ),
      ),
    );
  }
}
