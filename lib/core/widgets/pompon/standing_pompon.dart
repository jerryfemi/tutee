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
    this.hideWhileLoading = false,
    this.onReady,
  });

  final double height;
  final PomponController? controller;

  /// Used when there is no [controller].
  final PomponReaction reaction;

  /// See [Pompon].
  final bool hideWhileLoading;
  final VoidCallback? onReady;

  // Measured from the drawing, as shares of [Pompon]'s round frame.
  static const _figure = 0.74;
  static const _width = 0.70;
  static const _belowFeet = 0.115;

  /// Where he stands in a [Pompon] of this [size], from hair to feet.
  static Rect figureIn(Size size) => Rect.fromLTRB(
    size.width * (1 - _width) / 2,
    size.height * (1 - _belowFeet - _figure),
    size.width * (1 + _width) / 2,
    size.height * (1 - _belowFeet),
  );

  @override
  Widget build(BuildContext context) {
    final frame = height / _figure;
    return SizedBox(
      width: frame * _width,
      height: height,
      child: ClipPath(
        clipper: const _AboveTheFloor(),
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
                hideWhileLoading: hideWhileLoading,
                onReady: onReady,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Hides what the file draws around his feet: the tips of its letter buttons
/// (see [Pompon]). His hands and hair may still reach past the box.
class _AboveTheFloor extends CustomClipper<Path> {
  const _AboveTheFloor();

  @override
  Path getClip(Size size) {
    final height = size.height;
    return Path()
      ..addRect(
        Rect.fromLTRB(-height, -height, size.width + height, height * 0.96),
      )
      ..addRect(
        Rect.fromCenter(
          center: Offset(size.width / 2, height * 0.99),
          width: height * 0.72,
          height: height * 0.06,
        ),
      );
  }

  @override
  bool shouldReclip(_AboveTheFloor old) => false;
}
