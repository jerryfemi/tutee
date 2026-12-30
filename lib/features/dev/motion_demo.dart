import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/pages/growing_page.dart';
import '../../app/theme.dart';
import '../../core/widgets/motion/flight.dart';
import '../../core/widgets/motion/flight_area.dart';
import '../../core/widgets/motion/hop.dart';
import '../../core/widgets/motion/nudge.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/word_chip.dart';

/// Things that move, to try on the test bench.
class MotionDemo extends HookWidget {
  const MotionDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final isUp = useState(false);
    final happy = useState(false);
    final missed = useState(false);
    const word = Flight(id: 'word', child: WordChip('bonjour'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FlightArea(
          child: SizedBox(
            height: 140,
            child: Stack(
              children: [
                if (isUp.value)
                  const Align(alignment: Alignment.topRight, child: word)
                else
                  const Align(alignment: Alignment.bottomLeft, child: word),
              ],
            ),
          ),
        ),
        SquishyButton(label: 'Fly', onPressed: () => isUp.value = !isUp.value),
        const SizedBox(height: AppSpace.xl),
        Center(
          child: Hop(
            when: happy.value,
            child: const StandingPompon(height: 120),
          ),
        ),
        SquishyButton(
          label: happy.value ? 'Rest' : 'Hop',
          onPressed: () => happy.value = !happy.value,
        ),
        const SizedBox(height: AppSpace.xl),
        Center(
          child: Nudge(when: missed.value, child: const WordChip('almost')),
        ),
        SquishyButton(
          label: missed.value ? 'Rest' : 'Nudge',
          onPressed: () => missed.value = !missed.value,
        ),
        const SizedBox(height: AppSpace.xl),
        SquishyButton(
          label: 'Open a page',
          onPressed: () => Navigator.of(
            context,
          ).push(const GrowingPage<void>(child: _Page()).createRoute(context)),
        ),
      ],
    );
  }
}

class _Page extends StatelessWidget {
  const _Page();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: SquishyButton(
        label: 'Fold back',
        onPressed: () => Navigator.of(context).pop(),
      ),
    ),
  );
}
