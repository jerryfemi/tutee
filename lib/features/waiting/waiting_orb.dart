import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/pompon/use_pompon_controller.dart';

/// Pompon in his orb: busy while its ring fills up, or looking around for a
/// signal when there is no [progress].
class WaitingOrb extends HookWidget {
  const WaitingOrb({super.key, this.progress});

  /// How much is downloaded, from 0 to 1.
  final double? progress;

  static const _size = 230.0;

  @override
  Widget build(BuildContext context) {
    final pompon = usePomponController();
    final busy = progress != null;
    useEffect(() {
      // After this frame: the orb rebuilds when the state changes.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        pompon.state = busy ? PomponState.thinking : PomponState.idle;
        pompon.reaction = busy ? PomponReaction.none : PomponReaction.offline;
      });
      return null;
    }, [pompon, busy]);

    return PomponOrb(controller: pompon, size: _size, progress: progress);
  }
}
