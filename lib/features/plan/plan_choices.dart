import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/choice_tile.dart';
import '../../data/models/models.dart';
import 'plan_words.dart';

/// The goal and the minutes a day, to pick from.
class PlanChoices extends StatelessWidget {
  const PlanChoices({super.key, required this.plan, required this.onChanged});

  final LearnerPlan plan;
  final ValueChanged<LearnerPlan> onChanged;

  static const _goals = [
    CefrLevel.a2,
    CefrLevel.b1,
    CefrLevel.b2,
    CefrLevel.c1,
  ];
  static const _minutes = {10: 'Easy', 20: 'Steady', 30: 'Intense'};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChoiceTiles(
          children: [
            for (final goal in _goals)
              ChoiceTile(
                title: goal.code,
                note: goal.inShort,
                selected: goal == plan.goal,
                onPressed: () => onChanged(plan.copyWith(goal: goal)),
              ),
          ],
        ),
        const SizedBox(height: AppSpace.lg),
        Text('How long each day?', style: AppText.heading3),
        const SizedBox(height: AppSpace.md),
        ChoiceTiles(
          children: [
            for (final MapEntry(key: minutes, value: pace) in _minutes.entries)
              ChoiceTile(
                title: '$minutes min',
                note: pace,
                selected: minutes == plan.minutesPerDay,
                onPressed: () =>
                    onChanged(plan.copyWith(minutesPerDay: minutes)),
              ),
          ],
        ),
      ],
    );
  }
}
