import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../tour/tour.dart';
import '../tour/tour_bubble.dart';

/// Every step of the tour. Skip on the last one starts it again.
class TourDemo extends HookWidget {
  const TourDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final step = useState(TourStep.home);
    void next() => step.value =
        TourStep.values[(step.value.index + 1) % TourStep.values.length];

    return TourBubble(step: step.value, onNext: next, onSkip: next);
  }
}
