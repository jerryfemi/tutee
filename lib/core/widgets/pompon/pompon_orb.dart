import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import 'pompon.dart';

/// Pompon standing inside his soft rings. The rings are the status:
///
/// * idle: calm, still rings
/// * listening: rings breathe (scale 1 → 1.04, 2.4 s loop)
/// * thinking: a dashed inner ring turns slowly (3 s per turn)
/// * speaking: rings pulse with his voice loudness
///
/// With "reduce motion" on, the rings change colour and opacity only.
/// Size: 400 on desktop, 200–270 on phone.
class PomponOrb extends StatefulWidget {
  const PomponOrb({super.key, required this.controller, this.size = 270});

  final PomponController controller;
  final double size;

  @override
  State<PomponOrb> createState() => _PomponOrbState();
}

class _PomponOrbState extends State<PomponOrb> with TickerProviderStateMixin {
  late final AnimationController _breathe = AnimationController(
    vsync: this,
    // Grows then shrinks back: half the loop each way.
    duration: AppMotion.listeningBreathe ~/ 2,
  );
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: AppMotion.thinkingRotate,
  );

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChange);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimations(); // reduce-motion setting may have changed
  }

  bool get _reduceMotion =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  void _onChange() {
    if (!mounted) return;
    _syncAnimations();
    setState(() {});
  }

  void _syncAnimations() {
    final s = widget.controller.state;
    if (!_reduceMotion && s == PomponState.listening) {
      if (!_breathe.isAnimating) _breathe.repeat(reverse: true);
    } else {
      _breathe.stop();
      _breathe.value = 0;
    }
    if (!_reduceMotion && s == PomponState.thinking) {
      if (!_spin.isAnimating) _spin.repeat();
    } else {
      _spin.stop();
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChange);
    _breathe.dispose();
    _spin.dispose();
    super.dispose();
  }

  String get _label => switch (widget.controller.state) {
        PomponState.idle => 'Pompon',
        PomponState.listening => 'Pompon is listening',
        PomponState.thinking => 'Pompon is thinking',
        PomponState.speaking => 'Pompon is speaking',
      };

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final size = widget.size;

    return Semantics(
      // Screen readers get the status in words; sighted users see the rings.
      label: _label,
      liveRegion: true,
      child: SizedBox.square(
        dimension: size,
        child: AnimatedBuilder(
          animation: Listenable.merge([_breathe, _spin]),
          builder: (context, child) {
            final state = c.state;
            double scale = 1;
            if (state == PomponState.listening) {
              scale = 1 + 0.04 * Curves.easeInOut.transform(_breathe.value);
            } else if (state == PomponState.speaking && !_reduceMotion) {
              scale = 1 + 0.06 * c.loudness;
            }

            final outerOpacity = switch (state) {
              PomponState.idle => 0.35,
              PomponState.listening => 0.6,
              PomponState.thinking => 0.45,
              PomponState.speaking => 0.5 + 0.4 * c.loudness,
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
                  child: _Ring(
                    size: size * 0.84,
                    color: AppColors.primarySoft,
                  ),
                ),
                // Thinking: dashed ring turning
                if (state == PomponState.thinking)
                  Transform.rotate(
                    angle: _spin.value * 2 * math.pi,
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
            child: Pompon(controller: c, size: size * 0.78),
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
