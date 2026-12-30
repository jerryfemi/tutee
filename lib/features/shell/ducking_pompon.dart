import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/motion/flight.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/pompon/tab_pompon.dart';

/// On Me, Pompon dives behind the tab bar, because settings stay calm. He comes
/// up from there when another tab opens.
class DuckingPompon extends HookWidget {
  const DuckingPompon({super.key});

  static const _height = 96.0;

  @override
  Widget build(BuildContext context) {
    final isGone = useState(false);
    useEffect(() {
      // Out of sight he has nothing to do, so he isn't drawn.
      final timer = Timer(AppMotion.run * 2, () => isGone.value = true);
      return timer.cancel;
    }, const []);

    return Positioned(
      right: AppSpace.xxxl,
      bottom: -_height,
      child: ExcludeSemantics(
        child: Flight.betweenTabs(
          id: TabPompon.flight,
          child: isGone.value
              ? const SizedBox.square(dimension: _height)
              : const StandingPompon(height: _height),
        ),
      ),
    );
  }
}
