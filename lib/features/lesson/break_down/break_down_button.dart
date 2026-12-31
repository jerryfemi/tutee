import 'package:flutter/material.dart';

import '../../../app/pages/growing_page.dart';
import '../../../app/theme.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../data/models/models.dart';
import 'break_down_page.dart';

/// Opens a word part by part. A single word shows what that is: "mer·ci".
class BreakDownButton extends StatelessWidget {
  const BreakDownButton(this.item, {super.key});

  final LessonItem item;

  @override
  Widget build(BuildContext context) {
    const color = AppColors.primaryText;
    final parts = item.french.contains(' ')
        ? null
        : item.syllables.map((part) => part.text).join('·');
    return SquishyPressable(
      onPressed: () => Navigator.of(context, rootNavigator: true).push(
        GrowingPage<void>(child: BreakDownPage(item)).createRoute(context),
      ),
      face: AppColors.primarySoft,
      edgeColor: AppColors.iconButtonEdge,
      edge: 4,
      semanticLabel: 'Break it down',
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpace.minTouch),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
            // A long phrase shrinks to stay on one line.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (parts != null) ...[
                    Text(
                      parts,
                      style: AppText.heading3.copyWith(color: color),
                      softWrap: false,
                    ),
                    const SizedBox(width: AppSpace.md),
                  ],
                  Text(
                    'Break it down',
                    softWrap: false,
                    style: AppText.label.copyWith(color: color),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
