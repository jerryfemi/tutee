import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon_controller.dart';

/// Pompon waves when Home opens, then rests.
PomponReaction useHelloWave() {
  final waving = useState(true);
  useEffect(() {
    final timer = Timer(AppMotion.wave, () => waving.value = false);
    return timer.cancel;
  }, const []);
  return waving.value ? PomponReaction.wave : PomponReaction.none;
}
