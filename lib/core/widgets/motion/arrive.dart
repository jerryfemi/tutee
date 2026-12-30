import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';

/// Fades and slides its child in when it appears. Give it a new key to bring in
/// something new. With "reduce motion" on, the child is simply there.
class Arrive extends HookWidget {
  const Arrive({
    super.key,
    this.from = const Offset(0, AppSpace.xl),
    this.size = 1,
    this.order = 0,
    this.duration = AppMotion.arrive,
    this.curve = AppMotion.settle,
    required this.child,
  });

  /// Comes in from the side, as the next question does.
  const Arrive.next({super.key, required this.child})
    : from = const Offset(AppSpace.xxxl, 0),
      size = 1,
      order = 0,
      duration = AppMotion.arrive,
      curve = AppMotion.settle;

  /// How far from its place it starts.
  final Offset from;

  /// How big it starts. 1 is its own size.
  final double size;

  /// Its turn in a group: each one starts a moment after the one before.
  final int order;

  /// Without the wait for its turn.
  final Duration duration;
  final Curve curve;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final wait = AppMotion.arriveStep * order;
    final whole = wait + duration;
    final arrival = useAnimationController(duration: whole);

    useEffect(() {
      still ? arrival.value = 1 : arrival.forward();
      return null;
    }, [still]);

    final way = CurveTween(
      curve: Interval(
        wait.inMicroseconds / whole.inMicroseconds,
        1,
        curve: curve,
      ),
    ).animate(arrival);
    return FadeTransition(
      // A spring goes past 1, which an opacity can't.
      opacity: way.drive(const _UpToOne()),
      child: AnimatedBuilder(
        animation: way,
        builder: (context, child) => Transform.translate(
          offset: from * (1 - way.value),
          child: size == 1
              ? child
              : Transform.scale(
                  scale: size + (1 - size) * way.value,
                  child: child,
                ),
        ),
        child: child,
      ),
    );
  }
}

class _UpToOne extends Animatable<double> {
  const _UpToOne();

  @override
  double transform(double t) => t.clamp(0, 1);
}
