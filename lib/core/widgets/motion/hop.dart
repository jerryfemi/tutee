import 'package:flutter/widgets.dart';

import '../../../app/theme.dart';
import 'play_once.dart';

/// A small jump for joy when [when] turns true. For Pompon.
class Hop extends StatelessWidget {
  const Hop({
    super.key,
    required this.when,
    this.delay = Duration.zero,
    required this.child,
  });

  final bool when;
  final Duration delay;
  final Widget child;

  static const _height = 22.0;

  static final _up = TweenSequence<double>([
    TweenSequenceItem(tween: ConstantTween(0), weight: 18),
    TweenSequenceItem(
      tween: Tween(
        begin: 0.0,
        end: -_height,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 32,
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: -_height,
        end: 0.0,
      ).chain(CurveTween(curve: Curves.easeIn)),
      weight: 28,
    ),
    TweenSequenceItem(tween: ConstantTween(0), weight: 22),
  ]);

  /// How tall he is: he ducks, stretches in the air, and lands softly.
  static final _tall = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1, end: 0.9), weight: 18),
    TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.06), weight: 32),
    TweenSequenceItem(tween: Tween(begin: 1.06, end: 0.93), weight: 28),
    TweenSequenceItem(tween: Tween(begin: 0.93, end: 1), weight: 22),
  ]);

  @override
  Widget build(BuildContext context) => PlayOnce(
    when: when,
    delay: delay,
    duration: AppMotion.hop,
    origin: Alignment.bottomCenter,
    movement: movement,
    child: child,
  );

  /// Where he is in one jump, from 0 to 1. Turns around his feet.
  static Matrix4 movement(double progress) {
    final tall = _tall.transform(progress);
    return Matrix4.translationValues(0, _up.transform(progress), 0)
      // Wider when he is shorter.
      ..scaleByDouble(2 - tall, tall, 1, 1);
  }
}
