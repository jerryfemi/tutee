import 'dart:math';

import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'tour_arrow.dart';

/// Where the tour's bubble stands, seen from what it points at.
enum BubbleSide {
  /// Over a tab in the tab bar.
  above,

  /// Right of a tab in the sidebar.
  right,

  /// Under the lesson card.
  below,
}

/// Puts the bubble at the end of its arrow, and keeps it on the screen.
class BubblePlace extends SingleChildLayoutDelegate {
  const BubblePlace({
    required this.target,
    required this.side,
    required this.padding,
  });

  final Rect target;
  final BubbleSide side;
  final EdgeInsets padding;

  /// Between the tip of the arrow and the target.
  static const gap = AppSpace.xs;
  static const _reach = gap + TourArrow.length;
  static const _edge = AppSpace.phoneGutter;
  static const _maxWidth = 400.0;

  /// The top left corner of the arrow.
  Offset get arrow => switch (side) {
    BubbleSide.above => Offset(
      target.center.dx - TourArrow.width / 2,
      target.top - _reach,
    ),
    BubbleSide.right => Offset(gap, target.center.dy - TourArrow.width / 2),
    BubbleSide.below => Offset(
      target.center.dx - TourArrow.width / 2,
      target.bottom + gap,
    ),
  };

  double get _left => side == BubbleSide.right ? _reach : _edge;

  double get _top => side == BubbleSide.below
      ? target.bottom + _reach
      : padding.top + AppSpace.md;

  double _bottom(Size size) => side == BubbleSide.above
      ? target.top - _reach
      : size.height - padding.bottom - AppSpace.md;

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
    if (side == BubbleSide.right) {
      final middle = target.center.dy - childSize.height / 2;
      return Offset(_left, middle.clamp(_top, max(_top, lowest)));
    }
    // In line with its target when it is narrower than the window.
    final furthest = size.width - _edge - childSize.width;
    final middle = target.center.dx - childSize.width / 2;
    return Offset(
      middle.clamp(_edge, max(_edge, furthest)),
      side == BubbleSide.below ? _top : lowest,
    );
  }

  @override
  bool shouldRelayout(BubblePlace old) =>
      target != old.target || side != old.side || padding != old.padding;
}
