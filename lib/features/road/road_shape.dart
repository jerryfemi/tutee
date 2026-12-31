import 'dart:math';

import 'package:flutter/painting.dart';

/// Where the stops are and the road that winds between them. It runs up a
/// phone ([RoadUp]) and across a wide screen ([RoadAcross]).
sealed class RoadShape {
  const RoadShape({required this.width, required this.stops});

  final double width;
  final int stops;

  double get height;

  Offset centre(int stop);

  /// The room for a stop's name, with [gap] between it and the stop's centre.
  Rect nameBox(int stop, {required double gap});

  /// Where the name stands in its box: against its stop.
  Alignment nameAlign(int stop);

  /// The middle of someone [size] big who walks beside the road, [reach] away
  /// from it, on the side without names.
  Offset walker(double position, {required double reach, required double size});

  /// The road from [from] to the next stop.
  Path piece(int from);

  /// The road between two stops, which may lie halfway: 1.5 is between the
  /// second and the third.
  Path between(double from, double to) {
    final path = Path();
    for (var i = from.floor(); i < to; i++) {
      final metric = piece(i).computeMetrics().single;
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
    final metric = piece(stop).computeMetrics().single;
    return metric
        .getTangentForOffset(metric.length * (position - stop))!
        .position;
  }

  /// -1 beside an even stop and 1 beside an odd one, crossing over between.
  static double _side(double position) {
    final stop = position.floor();
    return (stop.isEven ? -1 : 1) * (1 - 2 * (position - stop));
  }
}

/// From the first stop at the bottom to the last at the top. The names stand
/// on the inner side.
class RoadUp extends RoadShape {
  const RoadUp({
    required super.width,
    required super.stops,
    required this.step,
    required this.gutter,
    required this.here,
  });

  /// From one stop to the next, upwards.
  final double step;

  /// The stop the learner has reached. The road after it is longer, so that
  /// Pompon has room between the names.
  final int here;

  /// Between a name and the edge.
  final double gutter;

  /// Room above the last stop and below the first one.
  static const _margin = 60.0;

  /// How much longer the road after [here] is, in steps.
  static const _extra = 0.6;

  @override
  double get height => _up(stops - 1) + 2 * _margin;

  /// From the first stop up to this one.
  double _up(int stop) => step * (stop > here ? stop + _extra : stop);

  bool _isLeft(int stop) => stop.isEven;

  @override
  Offset centre(int stop) => Offset(
    width * (_isLeft(stop) ? 0.28 : 0.70),
    height - _margin - _up(stop),
  );

  @override
  Rect nameBox(int stop, {required double gap}) {
    final Offset(:dx, :dy) = centre(stop);
    final (left, right) = _isLeft(stop)
        ? (dx + gap, width - gutter)
        : (gutter, dx - gap);
    return Rect.fromLTRB(left, dy - step / 2, right, dy + step / 2);
  }

  @override
  Alignment nameAlign(int stop) =>
      _isLeft(stop) ? Alignment.centerLeft : Alignment.centerRight;

  @override
  Offset walker(
    double position, {
    required double reach,
    required double size,
  }) {
    final Offset(:dx, :dy) = at(position);
    final x = dx + RoadShape._side(position) * reach;
    return Offset(x.clamp(size / 2, width - size / 2), dy - size * 0.2);
  }

  @override
  Path piece(int from) {
    final a = centre(from);
    final b = centre(from + 1);
    final bend = (a.dy - b.dy) * 0.6;
    return Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(a.dx, a.dy - bend, b.dx, b.dy + bend, b.dx, b.dy);
  }
}

/// From the first stop on the left to the last on the right, up and down. The
/// names stand above the high stops and below the low ones.
class RoadAcross extends RoadShape {
  const RoadAcross({
    required super.width,
    required super.stops,
    required this.nameHeight,
  });

  final double nameHeight;

  /// From the names to the centre of their stops.
  static const _toName = 56.0;

  /// From a low stop up to a high one.
  static const _rise = 130.0;

  @override
  double get height => 2 * (nameHeight + _toName) + _rise;

  /// Half a name has to fit beside the first and the last stop.
  double get _margin => max(68, width * 0.09);

  double get _step => (width - 2 * _margin) / (stops - 1);

  bool _isLow(int stop) => stop.isEven;

  @override
  Offset centre(int stop) => Offset(
    _margin + _step * stop,
    nameHeight + _toName + (_isLow(stop) ? _rise : 0),
  );

  @override
  Rect nameBox(int stop, {required double gap}) {
    final Offset(:dx, :dy) = centre(stop);
    // The next name on this side is two stops away.
    final half = [_step - gap / 4, dx, width - dx].reduce(min);
    return Rect.fromLTWH(
      dx - half,
      _isLow(stop) ? dy + _toName : dy - _toName - nameHeight,
      2 * half,
      nameHeight,
    );
  }

  @override
  Alignment nameAlign(int stop) =>
      _isLow(stop) ? Alignment.topCenter : Alignment.bottomCenter;

  @override
  Offset walker(
    double position, {
    required double reach,
    required double size,
  }) => at(position) + Offset(0, RoadShape._side(position) * reach);

  @override
  Path piece(int from) {
    final a = centre(from);
    final b = centre(from + 1);
    final bend = _step * 0.5;
    return Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(a.dx + bend, a.dy, b.dx - bend, b.dy, b.dx, b.dy);
  }
}
