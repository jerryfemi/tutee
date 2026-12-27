import 'dart:ui';

/// Where the six stops are and the road that winds between them, from the
/// first at the bottom to the last at the top.
class RoadShape {
  RoadShape({required this.width, required this.step, required this.stops});

  final double width;

  /// From one stop to the next, upwards.
  final double step;
  final int stops;

  /// Room above the last stop and below the first one.
  static const _margin = 60.0;

  double get height => step * (stops - 1) + 2 * _margin;

  bool isLeft(int stop) => stop.isEven;

  Offset centre(int stop) => Offset(
    width * (isLeft(stop) ? 0.28 : 0.70),
    height - _margin - step * stop,
  );

  /// The road between two stops, which may lie halfway: 1.5 is between the
  /// second and the third.
  Path between(double from, double to) {
    final path = Path();
    for (var i = from.floor(); i < to; i++) {
      final metric = _piece(i).computeMetrics().single;
      path.addPath(
        metric.extractPath(
          metric.length * (from - i).clamp(0, 1),
          metric.length * (to - i).clamp(0, 1),
        ),
        Offset.zero,
      );
    }
    return path;
  }

  Offset at(double position) {
    final stop = position.floor().clamp(0, stops - 2);
    final metric = _piece(stop).computeMetrics().single;
    return metric
        .getTangentForOffset(metric.length * (position - stop))!
        .position;
  }

  Path _piece(int from) {
    final a = centre(from);
    final b = centre(from + 1);
    final bend = step * 0.6;
    return Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(a.dx, a.dy - bend, b.dx, b.dy + bend, b.dx, b.dy);
  }
}
