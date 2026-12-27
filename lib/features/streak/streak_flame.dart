import 'package:flutter/material.dart';

/// The big flame behind Pompon on the streak screen.
class StreakFlame extends StatelessWidget {
  const StreakFlame({super.key, required this.outer, required this.inner});

  final Color outer;
  final Color inner;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.infinite, painter: _FlamePainter(outer, inner));
}

class _FlamePainter extends CustomPainter {
  const _FlamePainter(this.outer, this.inner);

  final Color outer;
  final Color inner;

  /// The drawing's own frame, which the paths below are measured in.
  static const _frame = Rect.fromLTWH(2, 1.5, 20, 21.5);

  static final _outer = Path()
    ..moveTo(12.6, 2.6)
    ..cubicTo(13.2, 5.6, 14.9, 7.2, 16.4, 9)
    ..cubicTo(16.9, 8.2, 17.1, 7.4, 17.2, 6.4)
    ..cubicTo(19.6, 8.8, 21, 11.8, 21, 14.6)
    ..cubicTo(21, 19, 17.2, 22, 12, 22)
    ..cubicTo(6.8, 22, 3, 19, 3, 14.6)
    ..cubicTo(3, 12.2, 3.9, 10, 5.6, 8)
    ..cubicTo(5.9, 9.2, 6.5, 10.1, 7.4, 10.7)
    ..cubicTo(7.7, 7.4, 9.6, 4.6, 12.6, 2.6)
    ..close();

  static final _inner = Path()
    ..moveTo(12.4, 7.4)
    ..cubicTo(13.2, 9.8, 15, 11, 16.2, 12.4)
    ..cubicTo(17.4, 13.6, 18.4, 14.6, 18.4, 16.2)
    ..cubicTo(18.4, 19, 15.6, 20.6, 12, 20.6)
    ..cubicTo(8.4, 20.6, 5.6, 19, 5.6, 16.2)
    ..cubicTo(5.6, 14.8, 6.4, 13.8, 7.4, 13)
    ..cubicTo(9.4, 11.6, 11.4, 10, 12.4, 7.4)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / _frame.width, size.height / _frame.height)
      ..translate(-_frame.left, -_frame.top);
    _draw(canvas, _outer, outer, 1);
    _draw(canvas, _inner, inner, 0.8);
  }

  /// The outline rounds the tips.
  void _draw(Canvas canvas, Path path, Color color, double outline) {
    final paint = Paint()..color = color;
    canvas
      ..drawPath(path, paint)
      ..drawPath(
        path,
        paint
          ..style = PaintingStyle.stroke
          ..strokeWidth = outline
          ..strokeJoin = StrokeJoin.round,
      );
  }

  @override
  bool shouldRepaint(_FlamePainter old) =>
      old.outer != outer || old.inner != inner;
}
