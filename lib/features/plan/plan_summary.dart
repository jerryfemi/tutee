import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../data/models/models.dart';
import 'plan_words.dart';

/// The plan in a sentence, and about how long the next level takes with it.
class PlanSummary extends ConsumerWidget {
  const PlanSummary({super.key, required this.plan});

  final LearnerPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = ref.watch(courseMapProvider).value?.nextLevelWith(plan);

    return Container(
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
              [
                'Your plan: ${plan.goal.code}, ${plan.pace}.',
                if (next != null) 'Next stop: $next.',
              ].join(' '),
              style: AppText.label.copyWith(color: AppColors.primaryText),
            ),
          ),
        ],
      ),
    );
  }
}
