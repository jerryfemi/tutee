import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/motion/arrive.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/squishy_button.dart';
import 'planned_day.dart';
import 'practice_words.dart';

/// A day of Pompon's week. Tapping it opens it: it swells, turns blue and shows
/// what he planned.
class DayRow extends StatelessWidget {
  const DayRow({
    super.key,
    required this.day,
    required this.isOpen,
    required this.onOpen,
    required this.onStart,
    required this.pompon,
  });

  final PlannedDay day;
  final bool isOpen;
  final VoidCallback onOpen;
  final VoidCallback onStart;

  /// Stands in the open day.
  final Widget pompon;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final radius = BorderRadius.circular(AppRadius.lg);
    return SquishyPressable(
      onPressed: isOpen ? null : onOpen,
      fadeWhenDisabled: false,
      face: isOpen ? AppColors.primary : AppColors.surface,
      edgeColor: isOpen ? AppColors.primaryEdge : AppColors.iconButtonEdge,
      edge: 4,
      borderRadius: radius,
      child: ClipRRect(
        borderRadius: radius,
        child: AnimatedSize(
          duration: still ? Duration.zero : AppMotion.fly,
          curve: AppMotion.spring,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Name(day, isOpen: isOpen),
              if (isOpen) _Plan(day, onStart: onStart, pompon: pompon),
            ],
          ),
        ),
      ),
    );
  }
}

class _Name extends StatelessWidget {
  const _Name(this.day, {required this.isOpen});

  final PlannedDay day;
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.xs,
        AppSpace.xs,
        AppSpace.lg,
        AppSpace.xs,
      ),
      child: Row(
        children: [
          if (day.isDone)
            const RowBadge.done()
          else
            RowBadge(
              day.theme.icon,
              tone: isOpen ? BadgeTone.onBlue : BadgeTone.soft,
            ),
          const SizedBox(width: AppSpace.md),
          Expanded(
            // On two lines when large text needs them.
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpace.sm,
              children: [
                Text(
                  day.name,
                  style: AppText.heading3.copyWith(
                    color: isOpen ? AppColors.onPrimary : null,
                  ),
                ),
                if (day.isToday)
                  Text(
                    'Today',
                    style: AppText.label.copyWith(
                      color: isOpen
                          ? AppColors.onPrimary
                          : AppColors.primaryText,
                    ),
                  ),
                if (!isOpen)
                  Text(
                    day.theme.title,
                    style: AppText.note.copyWith(color: AppColors.textMuted),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Plan extends StatelessWidget {
  const _Plan(this.day, {required this.onStart, required this.pompon});

  final PlannedDay day;
  final VoidCallback onStart;
  final Widget pompon;

  /// Larger text needs the whole width, so Pompon leaves.
  static const _mostTextWithPompon = 1.4;

  @override
  Widget build(BuildContext context) {
    final roomForPompon =
        MediaQuery.textScalerOf(context).scale(1) <= _mostTextWithPompon;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpace.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Arrive(
                    child: Text(
                      day.theme.french.withFrenchSpacing,
                      style: AppText.heading2.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                  Arrive(
                    order: 1,
                    child: Text(
                      '${day.theme.title} · ${day.note}',
                      style: AppText.label.copyWith(color: AppColors.onPrimary),
                    ),
                  ),
                  if (day.canStart) ...[
                    const SizedBox(height: AppSpace.sm),
                    Arrive(
                      order: 2,
                      child: SquishyButton(
                        label: day.isDone ? 'Again' : 'Start',
                        variant: SquishyVariant.onBlue,
                        onPressed: onStart,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (roomForPompon) ...[
            const SizedBox(width: AppSpace.sm),
            Arrive(
              order: 1,
              from: const Offset(0, AppSpace.xxxl),
              curve: AppMotion.spring,
              child: ExcludeSemantics(child: pompon),
            ),
          ],
        ],
      ),
    );
  }
}
