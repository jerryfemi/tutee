import 'package:flutter/animation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Counts down from 1 to 0 over [limit], then calls [onEnd]. Starts again
/// whenever [round] changes. With no [limit] it stays full and never ends, for
/// untimed practice or while feedback is showing.
///
/// Returns the animation so a bar can follow it. It keeps real time with
/// "reduce motion" on, where Flutter would otherwise rush it.
Animation<double> useCountdown({
  required Duration? limit,
  required Object round,
  required void Function() onEnd,
}) {
  final controller = useAnimationController(
    initialValue: 1,
    animationBehavior: AnimationBehavior.preserve,
  );
  final latestOnEnd = useRef(onEnd)..value = onEnd;

  useEffect(() {
    void ended(AnimationStatus status) {
      if (status.isDismissed) latestOnEnd.value();
    }

    controller.value = 1;
    if (limit == null) return null;
    controller
      ..addStatusListener(ended)
      ..reverseDuration = limit
      ..reverse();
    return () => controller.removeStatusListener(ended);
  }, [controller, limit, round]);

  return controller;
}
