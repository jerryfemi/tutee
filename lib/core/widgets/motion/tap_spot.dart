import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Remembers where the learner last touched, so that a page can grow out of
/// there. Wrap the whole app in one.
class TapSpot extends HookWidget {
  const TapSpot({super.key, required this.child});

  final Widget child;

  /// Null when nothing was touched yet, such as a page opened from a link.
  static Offset? of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_Spot>()?.spot.value;

  @override
  Widget build(BuildContext context) {
    final spot = useRef<Offset?>(null);
    return Listener(
      onPointerDown: (event) => spot.value = event.localPosition,
      child: _Spot(spot: spot, child: child),
    );
  }
}

class _Spot extends InheritedWidget {
  const _Spot({required this.spot, required super.child});

  final ObjectRef<Offset?> spot;

  @override
  bool updateShouldNotify(_Spot old) => false; // read when needed
}
