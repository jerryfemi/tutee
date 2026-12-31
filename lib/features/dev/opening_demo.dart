import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon_landing.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/squishy_button.dart';
import '../opening/opening_curtain.dart';

/// The opening screen over a page with a place for Pompon. "Play again" opens the app once more.
class OpeningDemo extends HookWidget {
  const OpeningDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final times = useState(0);

    return SizedBox(
      height: 640,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: OpeningCurtain(
          key: ValueKey(times.value),
          child: ColoredBox(
            color: AppColors.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const SizedBox(height: AppSpace.xxl),
                PomponLanding(
                  figure: (size) => Offset.zero & size,
                  child: const StandingPompon(height: 150),
                ),
                const Spacer(),
                Center(
                  child: SquishyButton(
                    label: 'Play again',
                    onPressed: () => times.value++,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
