import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Where the Pompon of the opening screen is heading: his place on the page
/// that opens. Until he [arrive]s, that place is empty, so there is never more
/// than one of him.
class PomponArrival extends ChangeNotifier {
  final _spots = <BuildContext, Rect Function(Size)>{};
  bool _hasArrived = false;

  bool get hasArrived => _hasArrived;

  void arrive() {
    if (_hasArrived) return;
    _hasArrived = true;
    notifyListeners();
  }

  /// His figure, from hair to feet, as seen from [ancestor]. Null on a page
  /// without a place for him.
  Rect? placeIn(RenderBox ancestor) {
    for (final MapEntry(key: context, value: figure) in _spots.entries) {
      final box = context.mounted ? context.findRenderObject() : null;
      if (box is! RenderBox || !box.attached || !box.hasSize) continue;
      return MatrixUtils.transformRect(
        box.getTransformTo(ancestor),
        figure(box.size),
      );
    }
    return null;
  }
}

/// Hands the [PomponArrival] to the page under the opening screen.
class PomponArrivalScope extends InheritedNotifier<PomponArrival> {
  const PomponArrivalScope({
    super.key,
    required PomponArrival arrival,
    required super.child,
  }) : super(notifier: arrival);

  static PomponArrival? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<PomponArrivalScope>()
      ?.notifier;
}

/// A Pompon the opening screen can land on. Everywhere else it is just its
/// [child].
class PomponLanding extends HookWidget {
  const PomponLanding({super.key, required this.figure, required this.child});

  /// The part of the child's box that he fills.
  final Rect Function(Size size) figure;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final arrival = PomponArrivalScope.maybeOf(context);
    useEffect(() {
      if (arrival == null) return null;
      arrival._spots[context] = figure;
      return () => arrival._spots.remove(context);
    }, [arrival]);

    return Opacity(
      opacity: arrival == null || arrival.hasArrived ? 1 : 0,
      child: child,
    );
  }
}
