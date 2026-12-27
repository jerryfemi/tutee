import 'package:flutter_hooks/flutter_hooks.dart';

import 'pompon.dart';

/// Gives a screen its own [PomponController] and disposes it with the screen.
///
/// Call it at the top of `build` in a HookWidget or HookConsumerWidget.
PomponController usePomponController() {
  final controller = useMemoized(PomponController.new);
  useEffect(() => controller.dispose, [controller]);
  return controller;
}
