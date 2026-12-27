import 'dart:math';

import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/text/french_text.dart';

/// The word inside a ring that empties as the time runs out.
class WordFlashRing extends StatelessWidget {
  const WordFlashRing({
    super.key,
    required this.countdown,
    required this.title,
    required this.caption,
  });

  final Animation<double> countdown;
  final String title;
  final String caption;

  static const _size = 236.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _size,
      child: CustomPaint(
        painter: _RingPainter(countdown),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.xxl),
          child: Semantics(
            container: true,
            liveRegion: true, // each new word is read out
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text.rich(
                      TextSpan(
                        text: title.withFrenchSpacing,
                        locale: const Locale('fr', 'FR'),
                      ),
                      style: AppText.heading1.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                ),
                Text(
                  caption,
                  style: AppText.label.copyWith(color: AppColors.onPrimary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.countdown) : super(repaint: countdown);

  final Animation<double> countdown;

  static const _stroke = 12.0;

  @override
  void paint(Canvas canvas, Size size) {
    final circle = Offset.zero & size;
    canvas.drawOval(circle, Paint()..color = AppColors.primaryEdge);
    canvas.drawArc(
      circle.deflate(_stroke / 2 + AppSpace.xs),
      -pi / 2, // from the top
      2 * pi * countdown.value,
      false,
      Paint()
        ..color = AppColors.onPrimary
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.countdown != countdown;
}
