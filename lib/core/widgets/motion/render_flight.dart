import 'dart:math';

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../../../app/theme.dart';
import 'flight_area.dart';

/// Remembers where its child is each time it is painted. For a FlightStart.
class RenderPlace extends RenderProxyBox {
  RenderPlace(this._id, this._places);

  Object _id;
  FlightPlaces _places;

  void update(Object id, FlightPlaces places) {
    if (id == _id && places == _places) return;
    _places.leave(_id, this);
    _id = id;
    _places = places;
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_places.placeOf(this) case final place?) {
      _places.remember(_id, this, place);
    }
    super.paint(context, offset);
  }

  @override
  void detach() {
    _places.leave(_id, this);
    super.detach();
  }
}

/// Paints its child on the way to its place. For a Flight.
class RenderFlight extends RenderPlace implements InTheAir {
  RenderFlight(super.id, super.places, this._trip);

  final AnimationController _trip;
  bool resizes = false;
  bool still = false;

  /// Goes along with whatever moves it, such as a scrolling page, instead of
  /// sliding after it.
  bool follows = false;

  /// Off while its tab is closed. Shown again, it comes from wherever its [id]
  /// was seen last, as if it were new.
  bool get isShown => _isShown;
  bool _isShown = true;
  set isShown(bool value) {
    if (value == _isShown) return;
    _isShown = value;
    _home = null;
    _from = null;
    _places.land(this);
    if (value) markNeedsPaint();
  }

  static const _highest = 24.0;
  static const _growth = 0.06;

  /// Where it stands once it has landed.
  Rect? _home;

  /// Where this trip started. Null when it isn't travelling.
  Rect? _from;

  /// How high it goes. Null for a slide, which stays among the others.
  double? _height;

  /// The trip starts after the frame that noticed it.
  bool _isTakingOff = false;

  bool get _isFlying => _from != null && _height != null;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _trip.addListener(_move);
  }

  @override
  void detach() {
    _trip.removeListener(_move);
    _places.land(this);
    super.detach();
  }

  void _move() {
    if (_isFlying) _places.repaint();
    if (_trip.isCompleted) {
      _from = null;
      _places.land(this);
    }
    if (!_isFlying) markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final home = _places.placeOf(this);
    if (home == null) return context.paintChild(child!, offset);
    if (home != _home) _setOff(home);
    if (_isFlying) return; // the area paints it
    _paintAt(_placeNow(home), home, context, offset - home.topLeft);
  }

  @override
  void paintInTheAir(PaintingContext context, Offset area) {
    if (_home case final home?) {
      _paintAt(_placeNow(home), home, context, area);
    }
  }

  /// Notices that it has a new [home], and leaves for it from wherever it is.
  void _setOff(Rect home) {
    final isNew = _home == null;
    final from = _places.lastPlaceOf(_id);
    _home = home;
    if (follows && !isNew) return;
    if (still || from == null || from == home) {
      _from = null;
      _places.land(this);
      return;
    }
    _from = from;
    if (isNew) {
      _height = min(_highest, (home.center - from.center).distance / 4);
      _places.takeOff(this);
    } else {
      _height = null;
      _places.land(this);
    }
    if (_isTakingOff) return;
    _isTakingOff = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _isTakingOff = false;
      if (attached) _trip.forward(from: 0);
    });
  }

  Rect _placeNow(Rect home) {
    final from = _from;
    if (from == null) return home;
    final way = AppMotion.settle.transform(_isTakingOff ? 0 : _trip.value);
    final up = sin(pi * way) * (_height ?? 0);
    final size = resizes ? Size.lerp(from.size, home.size, way)! : home.size;
    // From its middle, so words of different lengths leave from their own spot.
    return Rect.fromCenter(
      center: Offset.lerp(from.center, home.center, way)! - Offset(0, up),
      width: size.width * (1 + up / _highest * _growth),
      height: size.height * (1 + up / _highest * _growth),
    );
  }

  void _paintAt(Rect now, Rect home, PaintingContext context, Offset area) {
    _places.remember(_id, this, now);
    final topLeft = area + now.topLeft;
    final scale = now.width / home.width;
    if (scale == 1) {
      layer = null;
      return context.paintChild(child!, topLeft);
    }
    layer = context.pushTransform(
      needsCompositing,
      topLeft,
      Matrix4.diagonal3Values(scale, scale, 1),
      (context, offset) => context.paintChild(child!, offset),
      oldLayer: layer as TransformLayer?,
    );
  }
}
