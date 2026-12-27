import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Sound bars. A decoration beside a play button, or with [level], a sign that
/// the mic hears the learner.
class Waveform extends StatelessWidget {
  const Waveform({
    super.key,
    this.color = AppColors.primary,
    this.level,
    this.bars = 12,
  });

  final Color color;

  /// How loud it is now, from 0 to 1. Null keeps the bars still.
  final double? level;

  /// Up to 12. Fewer for a narrow space.
  final int bars;

  static const _heights = [
    10.0, 22.0, 34.0, 18.0, 40.0, 26.0, 14.0, 30.0, 20.0, 36.0, 12.0, 24.0, //
  ];
  static const _quiet = 0.2;

  @override
  Widget build(BuildContext context) {
    final scale = _quiet + (1 - _quiet) * (level ?? 1);
    return ExcludeSemantics(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          height: 40,
          child: Row(
            children: [
              for (final height in _heights.take(bars))
                AnimatedContainer(
                  duration: AppMotion.soundLevel,
                  width: 7,
                  height: height * scale,
                  margin: const EdgeInsets.only(right: AppSpace.xs),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
