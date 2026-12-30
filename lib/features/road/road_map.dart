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

/// The road from A1 to C2 with Pompon as far along it as the learner is.
///
/// Give it [from], where he stood last time, and he walks on from there: the
/// road turns blue behind him, and a new level lights up.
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
  final double? from;

  /// When he is there: straight away if he didn't have to walk.
  final VoidCallback? onArrived;

  static const _step = 100.0;
  static const _nameHeight = 76.0;
  static const _pompon = 74.0;

  /// He sets off once the page is there.
  static final _walk = CurveTween(
    curve: const Interval(0.25, 1, curve: AppMotion.ease),
  );

  /// How high he is off the ground, for a walk of that many little jumps.
  static double _bounce(double way, int jumps) =>
      AppSpace.md * sin(pi * jumps * way).abs();

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final here = course.currentIndex;
    final goal = course.position;
    // Kept, because [from] catches up as soon as he arrives.
    final start = useMemoized(() => min(from ?? goal, goal));
    final movesUp = start < here;
    final walk = useAnimationController(
      duration: movesUp ? AppMotion.levelUp : AppMotion.roadStep,
    );
    final done = useState(!movesUp);
    final hereKey = useMemoized(GlobalKey.new);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final stop = hereKey.currentContext;
        if (stop == null || !stop.mounted) return;
        Scrollable.ensureVisible(stop, alignment: 0.6);
        if (start != goal) {
          still ? walk.value = 1 : await walk.forward();
          if (!context.mounted) return;
          done.value = true;
        }
        onArrived?.call();
      });
      return null;
    }, const []);

    // Larger text needs more room for the names.
    final grow = (MediaQuery.textScalerOf(context).scale(_step) / _step).clamp(
      1.0,
      2.0,
    );

    return LayoutBuilder(
      builder: (context, box) {
        final width = box.maxWidth;
        final stops = course.levels.length;
        final shape = width < AppLayout.roadAcrossFrom * grow
            ? RoadUp(
                width: width,
                stops: stops,
                step: _step * grow,
                gutter: AppSpace.phoneGutter,
                here: here,
              )
            : RoadAcross(
                width: width,
                stops: stops,
                nameHeight: _nameHeight * grow,
              );
        return SizedBox(
          height: shape.height,
          child: AnimatedBuilder(
            animation: walk,
            builder: (context, _) {
              final way = _walk.transform(walk.value);
              final position = start + (goal - start) * way;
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
                    bounce: still ? 0 : _bounce(way, movesUp ? 6 : 2),
                    happy: done.value && movesUp,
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
      Positioned.fromRect(
        rect: shape.nameBox(i, gap: gap),
        child: StopName(
          level: level,
          before: i == 0 ? null : course.levels[i - 1],
          state: state,
          isGoal: level.code == course.progress.plan?.goal,
          align: shape.nameAlign(i),
        ),
      ),
    ];
  }

  /// On the side of his stop without its name, crossing over as he walks.
  Widget _walkingPompon(
    RoadShape shape,
    double position, {
    required double bounce,
    required bool happy,
  }) {
    const reach = RoadStop.size / 2 + _pompon / 2 - AppSpace.md;
    final centre = shape.walker(position, reach: reach, size: _pompon);
    return Positioned(
      left: centre.dx - _pompon / 2,
      top: centre.dy - _pompon / 2 - bounce,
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
