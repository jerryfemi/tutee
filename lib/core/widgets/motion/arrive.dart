import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';

/// Fades and slides its child in when it appears. Give it a new key to bring in
/// something new. With "reduce motion" on, the child is simply there.
class Arrive extends HookWidget {
  const Arrive({
    super.key,
    this.from = const Offset(0, AppSpace.xl),
    this.order = 0,
    required this.child,
  });

  /// Comes in from the side, as the next question does.
  const Arrive.next({super.key, required this.child})
    : from = const Offset(AppSpace.xxxl, 0),
      order = 0;

  /// How far from its place it starts.
  final Offset from;

  /// Its turn in a group: each one starts a moment after the one before.
  final int order;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final wait = AppMotion.arriveStep * order;
    final duration = wait + AppMotion.arrive;
    final arrival = useAnimationController(duration: duration);

    useEffect(() {
      still ? arrival.value = 1 : arrival.forward();
      return null;
    }, [still]);

    final way = CurveTween(
      curve: Interval(
        wait.inMicroseconds / duration.inMicroseconds,
        1,
        curve: AppMotion.settle,
      ),
    ).animate(arrival);
    return FadeTransition(
      opacity: way,
      child: AnimatedBuilder(
        animation: way,
        builder: (context, child) =>
            Transform.translate(offset: from * (1 - way.value), child: child),
        child: child,
      ),
    );
  }
}
