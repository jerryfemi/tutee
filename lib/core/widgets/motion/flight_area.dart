import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// The space things can fly in (see Flight). It remembers where each of them
/// was, and paints whatever is in the air above everything else in it.
///
/// Put it inside a scrolling part, not around it, or scrolling would look like
/// a move.
class FlightArea extends HookWidget {
  const FlightArea({super.key, required this.child});

  final Widget child;

  /// Null outside an area, where nothing flies.
  static FlightPlaces? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_FlightScope>()?.places;

  @override
  Widget build(BuildContext context) {
    final places = useMemoized(FlightPlaces.new);
    return _FlightScope(
      places: places,
      child: _AreaPainter(places: places, child: child),
    );
  }
}

/// Something on its way through a [FlightArea].
abstract interface class InTheAir {
  /// [area] is where the area starts.
  void paintInTheAir(PaintingContext context, Offset area);
}

/// Where everything in a [FlightArea] was last painted.
class FlightPlaces {
  RenderBox? _area;
  final _seen = <Object, ({RenderBox owner, Rect place})>{};
  final _inTheAir = <InTheAir>{};

  /// Where [box] stands in the area. Null before the area is painted.
  Rect? placeOf(RenderBox box) {
    final area = _area;
    if (area == null || !area.attached) return null;
    return MatrixUtils.transformRect(
      box.getTransformTo(area),
      Offset.zero & box.size,
    );
  }

  /// Where the thing called [id] was last seen, whoever painted it.
  Rect? lastPlaceOf(Object id) => _seen[id]?.place;

  void remember(Object id, RenderBox owner, Rect place) =>
      _seen[id] = (owner: owner, place: place);

  /// Called when [owner] leaves. Its place is kept until the frame is done, for
  /// whatever takes over the same [id].
  void leave(Object id, RenderBox owner) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (_seen[id]?.owner == owner) _seen.remove(id);
    });
  }

  /// From now on the area paints [flight], above everything else.
  void takeOff(InTheAir flight) => _inTheAir.add(flight);

  void land(InTheAir flight) => _inTheAir.remove(flight);

  /// Something in the air moved.
  void repaint() {
    if (_area case final area? when area.attached) area.markNeedsPaint();
  }
}

class _FlightScope extends InheritedWidget {
  const _FlightScope({required this.places, required super.child});

  final FlightPlaces places;

  @override
  bool updateShouldNotify(_FlightScope old) => old.places != places;
}

class _AreaPainter extends SingleChildRenderObjectWidget {
  const _AreaPainter({required this.places, super.child});

  final FlightPlaces places;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderFlightArea(places);
}

class _RenderFlightArea extends RenderProxyBox {
  _RenderFlightArea(this._places);

  final FlightPlaces _places;

  @override
  void paint(PaintingContext context, Offset offset) {
    _places._area = this;
    super.paint(context, offset);
    for (final flight in _places._inTheAir) {
      flight.paintInTheAir(context, offset);
    }
  }
}
