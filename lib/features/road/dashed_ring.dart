import 'dart:math';

import 'package:flutter/rendering.dart';

import '../../app/theme.dart';

/// The coral ring around the level the learner wants to reach.
class DashedRing extends CustomPainter {
  const DashedRing();

  static const _stroke = 3.0;
  static const _dashes = 30;

  @override
  void paint(Canvas canvas, Size size) {
    final ring = (Offset.zero & size).deflate(_stroke / 2);
    final paint = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke;
    const step = 2 * pi / _dashes;
    for (var i = 0; i < _dashes; i++) {
      canvas.drawArc(ring, i * step, step * 0.6, false, paint);
    }
  }

  @override
  bool shouldRepaint(DashedRing old) => false;
}
