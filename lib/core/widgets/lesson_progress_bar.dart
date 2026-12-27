import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// How much of a lesson is done, from 0 to 1. With "reduce motion" on, it
/// jumps to the new value instead of filling up.
class LessonProgressBar extends StatelessWidget {
  const LessonProgressBar(this.value, {super.key});

  final double value;

  static const _height = 16.0;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return Semantics(
      label: 'Lesson progress',
      value: '${(value * 100).round()}%',
      child: Container(
        height: _height,
        alignment: AlignmentDirectional.centerStart,
        decoration: BoxDecoration(
          color: AppColors.border,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: AnimatedFractionallySizedBox(
          duration: reduceMotion ? Duration.zero : AppMotion.progress,
          curve: AppMotion.ease,
          widthFactor: value.clamp(0, 1).toDouble(),
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
          ),
        ),
      ),
    );
  }
}
