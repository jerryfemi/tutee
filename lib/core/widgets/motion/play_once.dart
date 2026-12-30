import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Plays a short movement each time [when] turns true, and leaves its child as
/// it was. With "reduce motion" on, nothing moves.
class PlayOnce extends HookWidget {
  const PlayOnce({
    super.key,
    required this.when,
    required this.duration,
    this.delay = Duration.zero,
    this.origin = Alignment.center,
    required this.movement,
    required this.child,
  });

  final bool when;
  final Duration duration;

  /// Waits for something else to arrive first.
  final Duration delay;

  /// The point that stays put when it is stretched.
  final Alignment origin;

  /// From 0, the start, to 1, the end. Both look like no movement at all.
  final Matrix4 Function(double progress) movement;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final play = useAnimationController(duration: delay + duration);

    useEffect(() {
      when && !still ? play.forward(from: 0) : play.reset();
      return null;
    }, [when, still]);

    final wait = delay.inMicroseconds / (delay + duration).inMicroseconds;
    final progress = Interval(wait, 1);
    return AnimatedBuilder(
      animation: play,
      builder: (context, child) => Transform(
        alignment: origin,
        transform: movement(progress.transform(play.value)),
        child: child,
      ),
      child: child,
    );
  }
}
