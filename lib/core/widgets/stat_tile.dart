import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'motion/count_up.dart';

/// One result, such as "92%" over "right first time". The number counts up.
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.xs,
          vertical: AppSpace.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.successSoft,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: CountUp(
                value,
                style: AppText.heading2.copyWith(color: AppColors.successText),
              ),
            ),
            Text(
              label,
              style: AppText.caption.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Results side by side, all as tall as the tallest. Each is a value and what
/// it counts.
class StatRow extends StatelessWidget {
  const StatRow(this.stats, {super.key});

  final List<(String, String)> stats;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, (value, label)) in stats.indexed) ...[
            if (i > 0) const SizedBox(width: AppSpace.sm),
            Expanded(
              child: StatTile(value: value, label: label),
            ),
          ],
        ],
      ),
    );
  }
}
