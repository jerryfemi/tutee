import 'package:flutter/material.dart';

import 'pompon.dart';

/// Pompon without his orb, his feet on the bottom edge, so he can stand on a
/// sheet or beside a speech bubble. [height] is his own, from hair to feet.
///
/// The box is as wide as his body. His hands may reach past it when he talks.
class StandingPompon extends StatelessWidget {
  const StandingPompon({
    super.key,
    required this.height,
    this.controller,
    this.reaction = PomponReaction.none,
  });

  final double height;
  final PomponController? controller;

  /// Used when there is no [controller].
  final PomponReaction reaction;

  // Measured from the drawing, as shares of [Pompon]'s round frame.
  static const _figure = 0.74;
  static const _width = 0.70;
  static const _belowFeet = 0.115;

  @override
  Widget build(BuildContext context) {
    final frame = height / _figure;
    return SizedBox(
      width: frame * _width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: frame * (_width - 1) / 2,
            bottom: -frame * _belowFeet,
            child: Pompon(
              controller: controller,
              reaction: reaction,
              size: frame,
            ),
          ),
        ],
      ),
    );
  }
}
