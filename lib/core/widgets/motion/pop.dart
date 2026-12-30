import 'dart:math';

import 'package:flutter/widgets.dart';

import '../../../app/theme.dart';
import 'play_once.dart';

/// Swells for a moment when [when] turns true, for something that just got
/// done or received something.
class Pop extends StatelessWidget {
  const Pop({super.key, required this.when, required this.child});

  final bool when;
  final Widget child;

  static const _growth = 0.3;

  @override
  Widget build(BuildContext context) => PlayOnce(
    when: when,
    duration: AppMotion.tickPop,
    // Up, a little too small, and still again.
    movement: (progress) {
      final size = 1 + sin(progress * 2 * pi) * _growth * (1 - progress);
      return Matrix4.diagonal3Values(size, size, 1);
    },
    child: child,
  );
}
