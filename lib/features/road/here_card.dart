import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/course/course_map.dart';

/// Under the road on a wide screen: the unit the learner is on, and the way
/// into it.
class HereCard extends StatelessWidget {
  const HereCard({
    super.key,
    required this.level,
    required this.onLook,
    required this.onContinue,
  });

  final LevelProgress level;
  final VoidCallback onLook;

  /// Null when every written lesson is done.
  final VoidCallback? onContinue;

  /// How wide the card needs to be for the buttons beside the words.
  static const _besideFrom = 760.0;

  @override
  Widget build(BuildContext context) {
    final unit = level.now?.summary;
    final code = level.code.code;
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "You're here · $code",
          style: AppText.label.copyWith(color: AppColors.primaryText),
        ),
        Text(
          unit == null
              ? level.summary.name
              : 'Unit ${unit.number}: ${unit.title}',
          style: AppText.heading3,
        ),
        const SizedBox(height: AppSpace.sm),
        LessonProgressBar(
          label: '$code progress',
          value: level.unitsDone / level.units.length,
        ),
        const SizedBox(height: AppSpace.xs),
        Text(
          '${level.unitsDone} of ${level.units.length} units done',
          style: AppText.caption.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
    final buttons = [
      SquishyButton(
        label: 'Look inside $code',
        variant: SquishyVariant.soft,
        onPressed: onLook,
      ),
      if (onContinue != null)
        SquishyButton(
          label: 'Continue',
          icon: AppIcons.play,
          onPressed: onContinue,
        ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpace.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.float,
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final row = Row(
            children: [
              for (final (i, button) in buttons.indexed) ...[
                if (i > 0) const SizedBox(width: AppSpace.md),
                Expanded(child: button),
              ],
            ],
          );
          return box.maxWidth < _besideFrom
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [words, const SizedBox(height: AppSpace.lg), row],
                )
              : Row(
                  children: [
                    Expanded(child: words),
                    const SizedBox(width: AppSpace.xxl),
                    Expanded(child: row),
                  ],
                );
        },
      ),
    );
  }
}
