import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/motion/hop.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';

/// Pompon hopping along the road, from the level that is done to the next one.
/// He is as far as the download is. For a blue screen.
///
/// With "reduce motion" on, he stands still and moves up without hopping.
class RoadToLevel extends HookWidget {
  const RoadToLevel({super.key, required this.level, required this.progress});

  /// Where he is going, such as "A2".
  final String level;

  /// From 0 to 1.
  final double progress;

  static const _width = 350.0;
  static const _pompon = 150.0;
  static const _start = 48.0;
  static const _end = 72.0;
  static const _road = 16.0;

  /// Room for his hair at the top of a hop.
  static const _air = 24.0;
  static const _roadTop = _air + _pompon;
  static const _middle = _roadTop + _road / 2;

  /// How far his left side goes: at the end he stands in front of the level.
  static const _way = 196.0;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final hop = useAnimationController(duration: AppMotion.hop);
    useEffect(() {
      still ? hop.reset() : hop.repeat();
      return null;
    }, [still]);

    return Semantics(
      container: true,
      label: 'Getting $level ready',
      value: '${(progress * 100).round()}%',
      child: ExcludeSemantics(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: _width,
            height: _middle + _end / 2 + AppSpace.sm,
            child: TweenAnimationBuilder(
              tween: Tween(end: progress.clamp(0.0, 1.0)),
              duration: still ? Duration.zero : AppMotion.progress,
              curve: AppMotion.ease,
              builder: (context, shown, pompon) => Stack(
                clipBehavior: Clip.none,
                children: [
                  _bar(_width - _start / 2 - _end / 2, AppColors.primaryEdge),
                  _bar(_pompon / 2 + shown * _way, AppColors.onPrimary),
                  const Positioned(
                    top: _middle - _start / 2,
                    child: _Stop(
                      size: _start,
                      color: AppColors.successStrong,
                      child: AppIcon(
                        AppIcons.tick,
                        size: 26,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: _middle - _end / 2,
                    child: _Stop(
                      size: _end,
                      color: AppColors.surface,
                      raised: true,
                      child: Text(
                        level,
                        textScaler: TextScaler.noScaling, // it has to fit
                        style: AppText.heading2.copyWith(
                          color: AppColors.primaryText,
                        ),
                      ),
                    ),
                  ),
                  Positioned(left: shown * _way, top: _air, child: pompon!),
                ],
              ),
              child: AnimatedBuilder(
                animation: hop,
                builder: (context, pompon) => Transform(
                  alignment: Alignment.bottomCenter,
                  transform: Hop.movement(hop.value),
                  child: pompon,
                ),
                child: const StandingPompon(
                  height: _pompon,
                  reaction: PomponReaction.happy,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The road, from the middle of the first stop.
  Widget _bar(double width, Color color) => Positioned(
    left: _start / 2,
    top: _roadTop,
    child: Container(
      width: width,
      height: _road,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    ),
  );
}

class _Stop extends StatelessWidget {
  const _Stop({
    required this.size,
    required this.color,
    this.raised = false,
    required this.child,
  });

  final double size;
  final Color color;

  /// Stands on a darker edge, as the levels on the road do.
  final bool raised;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          if (raised)
            const BoxShadow(color: AppColors.primaryEdge, offset: Offset(0, 6)),
        ],
      ),
      child: child,
    );
  }
}
