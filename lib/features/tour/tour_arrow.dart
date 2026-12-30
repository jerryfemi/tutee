import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// The tip of the tour's bubble.
class TourArrow extends StatelessWidget {
  const TourArrow.down({super.key}) : _turns = 0;
  const TourArrow.left({super.key}) : _turns = 1;
  const TourArrow.up({super.key}) : _turns = 2;

  final int _turns;

  /// Along the bubble, and away from it.
  static const width = 36.0;
  static const length = 18.0;

  @override
  Widget build(BuildContext context) => RotatedBox(
    quarterTurns: _turns,
    child: const CustomPaint(size: Size(width, length), painter: _Tip()),
  );
}

class _Tip extends CustomPainter {
  const _Tip();

  @override
  void paint(Canvas canvas, Size size) {
    final Size(:width, :height) = size;
    final middle = width / 2;
    canvas.drawPath(
      Path()
        // A little into the bubble, so no line shows between them.
        ..moveTo(0, -1)
        ..lineTo(width, -1)
        ..lineTo(middle + AppSpace.xs, height - AppSpace.xs)
        ..quadraticBezierTo(
          middle,
          height,
          middle - AppSpace.xs,
          height - AppSpace.xs,
        )
        ..close(),
      Paint()..color = AppColors.surface,
    );
  }

  @override
  bool shouldRepaint(_Tip old) => false;
}
