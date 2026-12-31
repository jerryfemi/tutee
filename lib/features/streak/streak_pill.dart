import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/motion/arrive.dart';
import '../../core/widgets/motion/flight.dart';
import '../../core/widgets/motion/pop.dart';
import '../../core/widgets/squishy_button.dart';

/// The day streak in a corner. Tapping it opens the streak sheet.
///
/// When the streak grows, the flame of today's plan flies in first (see
/// FlightArea), and then the number rolls on.
class StreakPill extends HookWidget {
  const StreakPill({super.key, required this.days, required this.onPressed});

  final int days;
  final VoidCallback onPressed;

  /// What the FlightStart of the flame is called.
  static const Object flame = #streakFlame;

  static final _whole = AppMotion.flameWait + AppMotion.fly;
  static final _leaves =
      AppMotion.flameWait.inMicroseconds / _whole.inMicroseconds;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final rise = useAnimationController(duration: _whole, initialValue: 1);
    // The streak before the last change.
    final before =
        useValueChanged<int, int>(days, (old, _) {
          // Waits by itself while another page covers this one.
          days > old && !still ? rise.forward(from: 0) : rise.value = 1;
          return old;
        }) ??
        days;
    final grew = days > before;
    final hasLanded = useListenableSelector(rise, () => rise.isCompleted);
    final isFlying = useListenableSelector(
      rise,
      () => rise.value >= _leaves && !rise.isCompleted,
    );
    final number = hasLanded ? days : before;
    const icon = AppIcon(
      AppIcons.streak,
      size: 22,
      color: AppColors.accentText,
    );

    return Pop(
      when: grew && hasLanded,
      child: SquishyPressable(
        onPressed: onPressed,
        semanticLabel: '$days day streak',
        face: AppColors.surface,
        edgeColor: AppColors.iconButtonEdge,
        edge: 4,
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpace.minTouch),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.lg,
              vertical: AppSpace.sm,
            ),
            child: ExcludeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    children: [
                      icon,
                      if (isFlying)
                        const Flight(id: flame, resizes: true, child: icon),
                    ],
                  ),
                  const SizedBox(width: AppSpace.xs),
                  if (number == days && grew)
                    Arrive(
                      key: ValueKey(days),
                      child: Text('$number', style: AppText.heading3),
                    )
                  else
                    Text('$number', style: AppText.heading3),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
