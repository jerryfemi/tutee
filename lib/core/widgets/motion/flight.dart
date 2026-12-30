import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import 'flight_area.dart';
import 'render_flight.dart';

/// Something that travels to its new place instead of jumping there, inside a
/// [FlightArea].
///
/// - A new widget with the [id] of one that just left, or of a [FlightStart],
///   flies over from there in a small arc.
/// - One that is moved by the things around it slides.
///
/// Only the picture moves. The layout, taps and screen readers are at the new
/// place at once, so nobody waits. With "reduce motion" on, nothing moves.
class Flight extends HookWidget {
  const Flight({
    super.key,
    required this.id,
    this.resizes = false,
    required this.child,
  }) : _hasTabs = false;

  /// For something with a place in several tabs, such as Pompon: each time a
  /// tab opens, he runs there from where he was in the one before. The page can
  /// scroll without leaving him behind.
  const Flight.betweenTabs({super.key, required this.id, required this.child})
    : resizes = true,
      _hasTabs = true;

  final Object id;

  /// Whether it also grows or shrinks from its old size.
  final bool resizes;
  final bool _hasTabs;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final places = FlightArea.maybeOf(context);
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final trip = useAnimationController(
      duration: _hasTabs ? AppMotion.run : AppMotion.fly,
      initialValue: 1,
    );

    if (places == null) return child;
    return _FlightPainter(
      id: id,
      places: places,
      trip: trip,
      resizes: resizes,
      still: still,
      follows: _hasTabs,
      // A closed tab has its tickers off.
      isShown: !_hasTabs || TickerMode.valuesOf(context).enabled,
      child: child,
    );
  }
}

/// Where a [Flight] with the same [id] takes off, for something that stays
/// where it is, such as an answer that is copied into a sentence.
class FlightStart extends StatelessWidget {
  const FlightStart({super.key, required this.id, required this.child});

  final Object id;
  final Widget child;

  @override
  Widget build(BuildContext context) => switch (FlightArea.maybeOf(context)) {
    final places? => _StartPainter(id: id, places: places, child: child),
    null => child,
  };
}

class _StartPainter extends SingleChildRenderObjectWidget {
  const _StartPainter({required this.id, required this.places, super.child});

  final Object id;
  final FlightPlaces places;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      RenderPlace(id, places);

  @override
  void updateRenderObject(BuildContext context, RenderPlace renderObject) =>
      renderObject.update(id, places);
}

class _FlightPainter extends SingleChildRenderObjectWidget {
  const _FlightPainter({
    required this.id,
    required this.places,
    required this.trip,
    required this.resizes,
    required this.still,
    required this.follows,
    required this.isShown,
    super.child,
  });

  final Object id;
  final FlightPlaces places;
  final AnimationController trip;
  final bool resizes;
  final bool still;
  final bool follows;
  final bool isShown;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      RenderFlight(id, places, trip)
        ..resizes = resizes
        ..still = still
        ..follows = follows
        ..isShown = isShown;

  @override
  void updateRenderObject(BuildContext context, RenderFlight renderObject) =>
      renderObject
        ..update(id, places)
        ..resizes = resizes
        ..still = still
        ..follows = follows
        ..isShown = isShown;
}
