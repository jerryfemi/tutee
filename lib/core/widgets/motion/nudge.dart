import 'dart:math';

import 'package:flutter/widgets.dart';

import '../../../app/theme.dart';
import 'play_once.dart';

/// A small shake when [when] turns true, for an answer that isn't the one.
class Nudge extends StatelessWidget {
  const Nudge({super.key, required this.when, required this.child});

  final bool when;
  final Widget child;

  static const _reach = 6.0;

  @override
  Widget build(BuildContext context) => PlayOnce(
    when: when,
    duration: AppMotion.nudge,
    // Left, right, and still again.
    movement: (progress) => Matrix4.translationValues(
      -sin(progress * 2 * pi) * _reach * (1 - progress),
      0,
      0,
    ),
    child: child,
  );
}
