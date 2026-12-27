import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';

/// Pops its child in once when it appears (0.6 → 1.1 → 1), for ticks and
/// other small rewards. With "reduce motion" on, the child is simply there.
class PopIn extends HookWidget {
  const PopIn({super.key, required this.child});

  final Widget child;

  static final _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.6, end: 1.1), weight: 60),
    TweenSequenceItem(tween: Tween(begin: 1.1, end: 1.0), weight: 40),
  ]);

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final animation = useAnimationController(duration: AppMotion.tickPop);

    useEffect(() {
      animation.forward();
      return null;
    }, const []);

    if (reduceMotion) return child;
    return ScaleTransition(scale: _scale.animate(animation), child: child);
  }
}
