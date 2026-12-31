import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/theme.dart';

/// The outer ring of Pompon's orb filling up, clockwise from the top.
/// With "reduce motion" on, it jumps to the new value.
class OrbProgress extends StatelessWidget {
  const OrbProgress(this.value, {super.key, required this.size});

  /// From 0 to 1.
  final double value;

  /// The whole orb.
  final double size;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return TweenAnimationBuilder(
      tween: Tween(end: value.clamp(0.0, 1.0)),
      duration: still ? Duration.zero : AppMotion.progress,
      curve: AppMotion.ease,
      builder: (context, shown, _) => CustomPaint(
        size: Size.square(size),
        painter: _RingPainter(shown),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.value);

  final double value;

  /// As thick as the outer ring shows around the inner one.
  static const _thickness = 0.08;

  @override
  void paint(Canvas canvas, Size size) {
    if (value == 0) return;
    final stroke = size.width * _thickness;
    canvas.drawArc(
      (Offset.zero & size).deflate(stroke / 2),
      -math.pi / 2,
      value * 2 * math.pi,
      false,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.value != value;
}
