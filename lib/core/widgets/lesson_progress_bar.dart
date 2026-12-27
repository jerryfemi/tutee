import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// How much of a lesson, unit or level is done. A lesson has one part per
/// phase. With "reduce motion"
/// on, it jumps to the new value instead of filling up.
class LessonProgressBar extends StatelessWidget {
  const LessonProgressBar({
    super.key,
    required this.value,
    this.label = 'Lesson progress',
    this.parts = const [],
    this.onBlue = false,
  });

  /// The whole lesson, from 0 to 1. Read out to screen readers.
  final double value;

  /// What screen readers call it.
  final String label;

  /// How full each phase is, from 0 to 1. Empty shows [value] as one bar.
  final List<double> parts;
  final bool onBlue;

  static const _height = 10.0;

  @override
  Widget build(BuildContext context) {
    final shown = parts.isEmpty ? [value] : parts;

    return Semantics(
      label: label,
      value: '${(value * 100).round()}%',
      child: Row(
        children: [
          for (final (i, part) in shown.indexed) ...[
            if (i > 0) const SizedBox(width: AppSpace.xs),
            Expanded(child: _Part(part, onBlue: onBlue)),
          ],
        ],
      ),
    );
  }
}

class _Part extends StatelessWidget {
  const _Part(this.value, {required this.onBlue});

  final double value;
  final bool onBlue;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return Container(
      height: LessonProgressBar._height,
      clipBehavior: Clip.antiAlias,
      alignment: AlignmentDirectional.centerStart,
      decoration: BoxDecoration(
        color: onBlue ? AppColors.primaryEdge : AppColors.iconButtonEdge,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: AnimatedFractionallySizedBox(
        duration: reduceMotion ? Duration.zero : AppMotion.progress,
        curve: AppMotion.ease,
        widthFactor: value.clamp(0, 1).toDouble(),
        heightFactor: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: onBlue ? AppColors.onPrimary : AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
        ),
      ),
    );
  }
}
