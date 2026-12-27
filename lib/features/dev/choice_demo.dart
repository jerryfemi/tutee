import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/choice_row.dart';
import '../../data/models/models.dart';
import '../plan/plan_choices.dart';
import '../plan/plan_summary.dart';

/// Choices about the learner, as in the welcome. Tap them.
class ChoiceDemo extends HookWidget {
  const ChoiceDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final plan = useState(const LearnerPlan());
    final zero = useState(true);
    const gap = SizedBox(height: AppSpace.md);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChoiceRow(
          icon: AppIcons.leaf,
          title: 'Zero. Not even bonjour.',
          note: 'We start from the very first word.',
          selected: zero.value,
          onPressed: () => zero.value = true,
        ),
        gap,
        ChoiceRow(
          title: 'Without an icon',
          selected: !zero.value,
          onPressed: () => zero.value = false,
        ),
        gap,
        PlanChoices(
          plan: plan.value,
          onChanged: (changed) => plan.value = changed,
        ),
        gap,
        PlanSummary(plan: plan.value),
      ],
    );
  }
}
