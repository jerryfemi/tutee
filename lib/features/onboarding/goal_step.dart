import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../plan/plan_choices.dart';
import '../plan/plan_words.dart';
import 'onboarding_layout.dart';

/// Where the learner wants to be, and how long they study each day.
class GoalStep extends StatelessWidget {
  const GoalStep({
    super.key,
    required this.plan,
    required this.onChanged,
    required this.onBack,
    required this.onNext,
  });

  final LearnerPlan plan;
  final ValueChanged<LearnerPlan> onChanged;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      part: 4,
      onBack: onBack,
      actions: [
        SquishyButton(
          label: 'Build my plan',
          icon: AppIcons.next,
          onPressed: onNext,
        ),
      ],
      children: [
        const OnboardingQuestion(
          'Set your goal',
          note: 'Where do you want to be? You can change it any time.',
        ),
        PlanChoices(plan: plan, onChanged: onChanged),
        const SizedBox(height: AppSpace.lg),
        Container(
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Row(
            children: [
              const RowBadge(AppIcons.goal, tone: BadgeTone.onBlue),
              const SizedBox(width: AppSpace.md),
              Expanded(
                child: Text(
                  'Your plan: ${plan.goal.code}, '
                  '${plan.minutesPerDay} minutes a day. ${plan.goal.promise}.',
                  style: AppText.label.copyWith(color: AppColors.primaryText),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
