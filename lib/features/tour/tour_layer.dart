import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import 'tour.dart';
import 'tour_arrow.dart';
import 'tour_bubble.dart';

/// Dims the page and points at one tab: down at the tab bar, or left at the
/// sidebar.
class TourLayer extends HookWidget {
  const TourLayer({
    super.key,
    required this.step,
    required this.tab,
    required this.side,
    required this.onNext,
    required this.onSkip,
    required this.onLesson,
  });

  final TourStep step;

  /// On the tab to point at.
  final GlobalKey tab;

  /// Whether the tabs are down the left side.
  final bool side;
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final VoidCallback onLesson;

  @override
  Widget build(BuildContext context) {
    final target = useState<Rect?>(null);

    // Where the tab is, is only known once everything has its place.
    void find() {
      final tabContext = tab.currentContext;
      if (!context.mounted || tabContext == null) return;
      // The sidebar scrolls on a phone held sideways.
      Scrollable.ensureVisible(tabContext, alignment: 0.5);
      final layer = context.findRenderObject()! as RenderBox;
      final box = tabContext.findRenderObject()! as RenderBox;
      final topLeft = layer.globalToLocal(box.localToGlobal(Offset.zero));
      target.value = topLeft & box.size;
    }

    useEffect(
      () {
        WidgetsBinding.instance.addPostFrameCallback((_) => find());
        return null;
      },
      [
        step,
        side,
        MediaQuery.sizeOf(context),
        MediaQuery.paddingOf(context),
        MediaQuery.textScalerOf(context),
      ],
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) onSkip();
      },
      child: Stack(
        children: [
          const ModalBarrier(dismissible: false, color: AppColors.scrim),
          if (target.value case final tab?) ...[
            Positioned.fill(
              child: CustomSingleChildLayout(
                delegate: _BesideTab(
                  tab: tab,
                  side: side,
                  padding: MediaQuery.paddingOf(context),
                ),
                child: TourBubble(
                  step: step,
                  onNext: onNext,
                  onSkip: onSkip,
                  onLesson: onLesson,
                ),
              ),
            ),
            if (side)
              Positioned(
                left: _BesideTab.gap,
                top: tab.center.dy - TourArrow.width / 2,
                child: const TourArrow.left(),
              )
            else
              Positioned(
                left: tab.center.dx - TourArrow.width / 2,
                top: tab.top - _BesideTab.gap - TourArrow.length,
                child: const TourArrow.down(),
              ),
          ],
        ],
      ),
    );
  }
}

/// Puts the bubble at the end of the arrow, and keeps it on the screen.
class _BesideTab extends SingleChildLayoutDelegate {
  const _BesideTab({
    required this.tab,
    required this.side,
    required this.padding,
  });

  final Rect tab;
  final bool side;
  final EdgeInsets padding;

  /// Between the tip of the arrow and the tab.
  static const gap = AppSpace.xs;
  static const _edge = AppSpace.phoneGutter;
  static const _maxWidth = 400.0;

  double get _left => side ? gap + TourArrow.length : _edge;
  double get _top => padding.top + AppSpace.md;
  double _bottom(Size size) => side
      ? size.height - padding.bottom - AppSpace.md
      : tab.top - gap - TourArrow.length;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final size = constraints.biggest;
    return BoxConstraints(
      maxWidth: (size.width - _left - _edge).clamp(0, _maxWidth),
      maxHeight: (_bottom(size) - _top).clamp(0, double.infinity),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final lowest = _bottom(size) - childSize.height;
    if (side) {
      final middle = tab.center.dy - childSize.height / 2;
      return Offset(_left, middle.clamp(_top, max(_top, lowest)));
    }
    // Over its tab when it is narrower than the window.
    final furthest = size.width - _edge - childSize.width;
    final middle = tab.center.dx - childSize.width / 2;
    return Offset(middle.clamp(_edge, max(_edge, furthest)), lowest);
  }

  @override
  bool shouldRelayout(_BesideTab old) =>
      tab != old.tab || side != old.side || padding != old.padding;
}
