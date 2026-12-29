import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import 'tour.dart';

/// One step of the tour, in Pompon's words. Its arrow is drawn by the layer
/// around it, which knows where the tab is.
class TourBubble extends StatelessWidget {
  const TourBubble({
    super.key,
    required this.step,
    required this.onNext,
    required this.onSkip,
    required this.onLesson,
  });

  final TourStep step;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  /// Back to where the tour started, from its last step.
  final VoidCallback onLesson;

  static const _pomponHeight = 76.0;

  @override
  Widget build(BuildContext context) {
    final dots = _Dots(step);
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpace.phoneGutter),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                ExcludeSemantics(
                  child: StandingPompon(
                    height: _pomponHeight,
                    reaction: switch (step) {
                      TourStep.home => PomponReaction.wave,
                      TourStep.me => PomponReaction.happy,
                      _ => PomponReaction.none,
                    },
                  ),
                ),
                const SizedBox(width: AppSpace.lg),
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(step.title, style: AppText.heading3),
                        Text(
                          step.message,
                          style: AppText.note.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.md),
            if (step.isLast) ...[
              SquishyButton(label: 'Back to my lesson', onPressed: onLesson),
              const SizedBox(height: AppSpace.md),
              Center(child: dots),
            ] else
              // The buttons go under the dots when large text needs the room.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  dots,
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpace.sm,
                    children: [
                      TextLink('Skip', onPressed: onSkip),
                      SquishyButton(
                        label: 'Next',
                        expand: false,
                        onPressed: onNext,
                      ),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots(this.step);

  final TourStep step;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${step.index + 1} of ${TourStep.values.length}',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpace.sm,
        children: [
          for (final other in TourStep.values)
            Container(
              width: other == step ? AppSpace.phoneGutter : AppSpace.sm,
              height: AppSpace.sm,
              decoration: BoxDecoration(
                color: other == step
                    ? AppColors.primary
                    : AppColors.iconButtonEdge,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
            ),
        ],
      ),
    );
  }
}
