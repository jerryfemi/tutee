import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';

/// Draws a ring around [child] while the keyboard is on it or inside it.
///
/// The ring sits just outside the child and takes no space, so nothing moves.
/// It stays hidden for touch.
class FocusRing extends HookWidget {
  const FocusRing({super.key, required this.child, required this.borderRadius});

  final Widget child;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final focused = useState(false);
    final manager = FocusManager.instance;
    final mode = useState(manager.highlightMode);
    useEffect(() {
      void update(FocusHighlightMode value) => mode.value = value;
      manager.addHighlightModeListener(update);
      return () => manager.removeHighlightModeListener(update);
    }, [manager]);

    final visible =
        focused.value && mode.value == FocusHighlightMode.traditional;

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      includeSemantics: false,
      onFocusChange: (value) => focused.value = value,
      child: CustomPaint(
        foregroundPainter: visible ? FocusRingPainter(borderRadius) : null,
        child: child,
      ),
    );
  }
}

class FocusRingPainter extends CustomPainter {
  const FocusRingPainter(this.borderRadius);

  final BorderRadius borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    // The stroke is centred on this outline.
    const outset = AppFocus.gap + AppFocus.width / 2;
    final outline = borderRadius
        .toRRect(Offset.zero & size)
        .scaleRadii()
        .inflate(outset);
    canvas.drawRRect(
      outline,
      Paint()
        ..color = AppColors.focusRing
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppFocus.width,
    );
  }

  @override
  bool shouldRepaint(FocusRingPainter old) => old.borderRadius != borderRadius;
}
