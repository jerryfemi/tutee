import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/text/time_text.dart';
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
  static const _short = {10: 'Easy', 20: 'Steady', 30: 'Serious'};
  static const _long = {60: 'Fast', 120: 'Intense'};

  /// B2 and up take hundreds of hours, so short days don't get there.
  static const _suggested = 60;
  bool get _suggestsLong => plan.goal.index >= CefrLevel.b2.index;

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
        _paces(_short),
        const SizedBox(height: AppSpace.sm),
        _paces(_long),
      ],
    );
  }

  Widget _paces(Map<int, String> paces) => ChoiceTiles(
    children: [
      for (final MapEntry(key: minutes, value: pace) in paces.entries)
        ChoiceTile(
          title: minutes < 60 ? '$minutes min' : minutesInWords(minutes),
          note: minutes == _suggested && _suggestsLong
              ? 'Suggested for ${plan.goal.code}'
              : pace,
          selected: minutes == plan.minutesPerDay,
          onPressed: () => onChanged(plan.copyWith(minutesPerDay: minutes)),
        ),
    ],
  );
}
