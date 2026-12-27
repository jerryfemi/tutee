import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';

/// Confetti that falls once over the space it is given. Put it in a Stack,
/// filling it. Not there at all with "reduce motion" on.
class Confetti extends HookWidget {
  const Confetti({super.key, required this.background});

  /// Left out of the colours, because it wouldn't show.
  final Color background;

  static const _count = 60;

  @override
  Widget build(BuildContext context) {
    final fall = useAnimationController(duration: AppMotion.confetti);
    final pieces = useMemoized(() {
      final random = Random();
      return List.generate(_count, (_) => _Piece.random(random));
    });
    useEffect(() {
      fall.forward();
      return null;
    }, [fall]);

    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      return const SizedBox.shrink();
    }
    return IgnorePointer(
      child: CustomPaint(
        size: Size.infinite,
        painter: _ConfettiPainter(fall, pieces, [
          for (final color in [...AppColors.confetti, AppColors.surface])
            if (color != background) color,
        ]),
      ),
    );
  }
}

class _Piece {
  _Piece.random(Random random)
    : x = random.nextDouble(),
      delay = random.nextDouble() * 0.4,
      sway = random.nextDouble() * 2 * pi,
      turns = random.nextDouble() * 6 - 3,
      long = random.nextBool();

  /// Across, from 0 to 1.
  final double x;

  /// When it starts falling, as a share of the whole.
  final double delay;
  final double sway;
  final double turns;
  final bool long;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.fall, this.pieces, this.colors) : super(repaint: fall);

  final Animation<double> fall;
  final List<_Piece> pieces;
  final List<Color> colors;

  static const _size = 12.0;
  static const _sway = 16.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (fall.isCompleted) return;
    for (final (i, piece) in pieces.indexed) {
      // Every piece takes the same time, from above the top to past the
      // bottom.
      final done = (fall.value - piece.delay) / 0.6;
      if (done <= 0 || done >= 1) continue;
      canvas
        ..save()
        ..translate(
          piece.x * size.width + sin(piece.sway + done * 2 * pi) * _sway,
          done * (size.height + 2 * _size) - _size,
        )
        ..rotate(piece.turns * done * pi)
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: _size,
              height: piece.long ? _size * 0.6 : _size,
            ),
            const Radius.circular(AppSpace.xs),
          ),
          Paint()..color = colors[i % colors.length],
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.fall != fall;
}
