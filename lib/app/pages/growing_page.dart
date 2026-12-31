import 'package:flutter/material.dart';

import '../../core/widgets/motion/grow.dart';
import '../../core/widgets/motion/tap_spot.dart';
import '../theme.dart';

/// A page that grows out of what was tapped and folds back into it. The page
/// under it stays still.
///
/// Only for a level on the Road. On every tap it was too much.
///
/// Swiping back works as it does everywhere else on the phone: while a finger
/// drags the page, it moves the phone's own way.
class GrowingPage<T> extends Page<T> {
  const GrowingPage({super.key, super.name, required this.child});

  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) =>
      _GrowingRoute(this, from: TapSpot.of(context));
}

class _GrowingRoute<T> extends PageRoute<T>
    with MaterialRouteTransitionMixin<T> {
  _GrowingRoute(GrowingPage<T> page, {required this.from})
    : super(settings: page);

  final Offset? from;

  @override
  Widget buildContent(BuildContext context) =>
      (settings as GrowingPage<T>).child;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => AppMotion.open;

  @override
  Duration get reverseTransitionDuration => AppMotion.close;

  @override
  DelegatedTransitionBuilder get delegatedTransition => _stayStill;

  static Widget? _stayStill(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    bool allowSnapshotting,
    Widget? child,
  ) => child;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final swiping = popGestureInProgress;
    return Grow(
      animation: swiping ? kAlwaysCompleteAnimation : animation,
      from: from,
      // Always there, because it is also what notices the swipe.
      child: super.buildTransitions(
        context,
        swiping ? animation : kAlwaysCompleteAnimation,
        kAlwaysDismissedAnimation,
        child,
      ),
    );
  }
}
