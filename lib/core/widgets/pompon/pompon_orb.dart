import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import 'orb_progress.dart';
import 'pompon.dart';
import 'pompon_landing.dart';
import 'standing_pompon.dart';

/// Pompon standing inside his soft rings. The rings are the status:
///
/// * idle: calm, still rings
/// * listening: rings breathe (scale 1 → 1.04, 2.4 s loop)
/// * thinking: a dashed inner ring turns slowly (3 s per turn)
/// * speaking: rings pulse with his voice loudness
///
/// With a [progress], the outer ring fills up instead, as for a download.
///
/// With "reduce motion" on, the rings change colour and opacity only.
/// Size: 400 on desktop, 200–270 on phone.
class PomponOrb extends HookWidget {
  const PomponOrb({
    super.key,
    required this.controller,
    this.size = 270,
    this.progress,
  });

  final PomponController controller;
  final double size;

  /// How much is ready, from 0 to 1.
  final double? progress;

  @override
  Widget build(BuildContext context) {
    useListenable(controller); // rebuild when Pompon's state or voice changes
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final state = controller.state;

    // Grows then shrinks back: half the loop each way.
    final breathe = useAnimationController(
      duration: AppMotion.listeningBreathe ~/ 2,
    );
    final spin = useAnimationController(duration: AppMotion.thinkingRotate);

    useEffect(() {
      if (!reduceMotion && state == PomponState.listening) {
        breathe.repeat(reverse: true);
      } else {
        breathe.stop();
      }
      if (!reduceMotion && state == PomponState.thinking) {
        spin.repeat();
      } else {
        spin.stop();
      }
      return null;
    }, [state, reduceMotion]);

    final label = switch (state) {
      PomponState.idle => 'Pompon',
      PomponState.listening => 'Pompon is listening',
      PomponState.thinking => 'Pompon is thinking',
      PomponState.speaking => 'Pompon is speaking',
    };

    return Semantics(
      // Screen readers get the status in words; sighted users see the rings.
      label: label,
      value: progress == null ? null : '${(progress! * 100).round()}% ready',
      // Reading out every percent would never stop.
      liveRegion: progress == null,
      child: SizedBox.square(
        dimension: size,
        child: AnimatedBuilder(
          animation: Listenable.merge([breathe, spin]),
          builder: (context, child) {
            double scale = 1;
            if (state == PomponState.listening && !reduceMotion) {
              scale = 1 + 0.04 * Curves.easeInOut.transform(breathe.value);
            } else if (state == PomponState.speaking && !reduceMotion) {
              scale = 1 + 0.06 * controller.loudness;
            }

            final outerOpacity = switch (state) {
              PomponState.idle => 0.35,
              PomponState.listening => 0.6,
              PomponState.thinking => 0.45,
              PomponState.speaking => 0.5 + 0.4 * controller.loudness,
            };

            return Stack(
              alignment: Alignment.center,
              children: [
                // Outer ring
                Transform.scale(
                  scale: scale,
                  child: _Ring(
                    size: size,
                    color: AppColors.orbOuter.withValues(alpha: outerOpacity),
                  ),
                ),
                // Inner ring
                Transform.scale(
                  scale: 1 + (scale - 1) * 0.6,
                  child: _Ring(size: size * 0.84, color: AppColors.primarySoft),
                ),
                // Thinking: dashed ring turning
                if (progress case final progress?)
                  OrbProgress(progress, size: size)
                else if (state == PomponState.thinking)
                  Transform.rotate(
                    angle: spin.value * 2 * math.pi,
                    child: CustomPaint(
                      size: Size.square(size * 0.92),
                      painter: _DashedRingPainter(AppColors.orbInner),
                    ),
                  ),
                child!,
              ],
            );
          },
          child: ExcludeSemantics(
            child: PomponLanding(
              figure: StandingPompon.figureIn,
              child: Pompon(controller: controller, size: size * 0.78),
            ),
          ),
        ),
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppMotion.pressRelease,
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _DashedRingPainter extends CustomPainter {
  _DashedRingPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final rect = Offset.zero & size;
    const dashes = 24;
    const sweep = 2 * math.pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(rect.deflate(2), i * sweep, sweep * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRingPainter old) => old.color != color;
}
