import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/srs/sm2.dart';

/// How well it went, each with when the word comes back.
class GradeButtons extends StatelessWidget {
  const GradeButtons({
    super.key,
    this.grades = ReviewGrade.values,
    required this.daysFor,
    required this.onGrade,
  });

  /// Which to offer.
  final List<ReviewGrade> grades;

  /// Days until the word returns after a grade.
  final int Function(ReviewGrade) daysFor;
  final ValueChanged<ReviewGrade> onGrade;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('How well did you know it?', style: AppText.label),
        const SizedBox(height: AppSpace.sm),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, grade) in grades.indexed) ...[
                if (i > 0) const SizedBox(width: AppSpace.sm),
                Expanded(
                  child: _GradeButton(
                    grade: grade,
                    days: daysFor(grade),
                    onPressed: () => onGrade(grade),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _GradeButton extends StatelessWidget {
  const _GradeButton({
    required this.grade,
    required this.days,
    required this.onPressed,
  });

  final ReviewGrade grade;
  final int days;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final (label, icon, face, edge, content) = switch (grade) {
      ReviewGrade.again => (
        'Again',
        AppIcons.replay,
        AppColors.accentSoft,
        AppColors.accentSoftEdge,
        AppColors.accentText,
      ),
      ReviewGrade.hard => (
        'Hard',
        AppIcons.hint,
        AppColors.surface,
        AppColors.iconButtonEdge,
        AppColors.text,
      ),
      ReviewGrade.good => (
        'Good',
        AppIcons.tick,
        AppColors.primary,
        AppColors.primaryEdge,
        AppColors.onPrimary,
      ),
      ReviewGrade.easy => (
        'Easy',
        AppIcons.star,
        AppColors.successSoft,
        AppColors.successSoftEdge,
        AppColors.successText,
      ),
    };
    // A forgotten word returns in this review first.
    final when = switch (days) {
      _ when grade == ReviewGrade.again => 'soon',
      1 => '1 day',
      _ => '$days days',
    };

    return SquishyPressable(
      onPressed: onPressed,
      semanticLabel: '$label, back $when',
      face: face,
      edgeColor: edge,
      edge: 4,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.xs,
            vertical: AppSpace.md,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(icon, size: 22, color: content),
              const SizedBox(height: AppSpace.xs),
              for (final (text, style) in [
                (label, AppText.label),
                (when, AppText.caption),
              ])
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(text, style: style.copyWith(color: content)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
