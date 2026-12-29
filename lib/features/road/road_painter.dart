import 'package:flutter/rendering.dart';

import '../../app/theme.dart';
import 'road_shape.dart';

/// The white road, blue as far as the learner has come and dotted after that.
class RoadPainter extends CustomPainter {
  const RoadPainter({required this.shape, required this.position});

  final RoadShape shape;

  /// How far the learner is, counted in stops.
  final double position;

  static const _width = 16.0;
  static const _dot = 6.0;
  static const _dotGap = 19.0;

  @override
  void paint(Canvas canvas, Size size) {
    final end = shape.stops - 1.0;
    final road = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = _width;
    canvas.drawPath(shape.between(0, end), road);

    final dot = Paint()..color = AppColors.iconButtonEdge;
    for (final metric in shape.between(position, end).computeMetrics()) {
      for (var d = _dotGap; d < metric.length; d += _dotGap) {
        canvas.drawCircle(
          metric.getTangentForOffset(d)!.position,
          _dot / 2,
          dot,
        );
      }
    }
    canvas.drawPath(
      shape.between(0, position),
      road..color = AppColors.primary,
    );
  }

  @override
  bool shouldRepaint(RoadPainter old) =>
      old.position != position ||
      old.shape.width != shape.width ||
      old.shape.height != shape.height;
}
