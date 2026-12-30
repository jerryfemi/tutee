import 'package:flutter/widgets.dart';

import '../../../app/theme.dart';

/// A page that opens as a circle growing from [from], with its content fading
/// in on top. Played backwards, it folds into the same spot.
///
/// The circle is painted and nothing is clipped, so it stays light. With
/// "reduce motion" on, the page only fades.
class Grow extends StatelessWidget {
  const Grow({
    super.key,
    required this.animation,
    required this.from,
    required this.child,
  });

  final Animation<double> animation;

  /// Null grows from the middle.
  final Offset? from;
  final Widget child;

  static final _content = CurveTween(curve: const Interval(0.35, 0.85));

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return CustomPaint(
      painter: still ? null : _Circle(animation, from),
      child: FadeTransition(
        opacity: still ? animation : animation.drive(_content),
        child: child,
      ),
    );
  }
}

class _Circle extends CustomPainter {
  _Circle(this.animation, this.from) : super(repaint: animation);

  final Animation<double> animation;
  final Offset? from;

  /// Blue like the buttons it comes from, then the colour of a page.
  static final _color = ColorTween(
    begin: AppColors.primary,
    end: AppColors.primarySoft,
  ).chain(CurveTween(curve: const Interval(0.2, 0.8)));
  static final _size = CurveTween(curve: AppMotion.settle);

  @override
  void paint(Canvas canvas, Size size) {
    // Once open, the page covers it.
    if (animation.isCompleted || animation.isDismissed) return;
    final center = from ?? size.center(Offset.zero);
    final reach = [
      for (final corner in [
        Offset.zero,
        size.topRight(Offset.zero),
        size.bottomLeft(Offset.zero),
        size.bottomRight(Offset.zero),
      ])
        (corner - center).distance,
    ].reduce((a, b) => a > b ? a : b);
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..drawCircle(
        center,
        reach * _size.evaluate(animation),
        Paint()..color = _color.evaluate(animation)!,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_Circle old) =>
      old.animation != animation || old.from != from;
}
