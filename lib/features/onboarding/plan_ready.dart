import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/celebration.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import '../../data/models/models.dart';
import '../plan/plan_words.dart';

/// The end of the welcome: the plan, and the first lesson one tap away.
class PlanReady extends ConsumerWidget {
  const PlanReady({
    super.key,
    required this.plan,
    required this.onStart,
    required this.onChange,
  });

  final LearnerPlan plan;
  final VoidCallback onStart;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = plan.name;
    final next = ref.watch(courseMapProvider).value?.nextLevelWith(plan);
    return Celebration(
      title: 'Ton plan est prêt !',
      message: name == null
          ? 'Your plan is ready.'
          : 'Your plan is ready, $name.',
      child: Column(
        children: [
          RowTile(
            leading: const RowBadge(AppIcons.goal),
            title: 'Goal: ${plan.goal.code}',
            note: plan.goal.promise,
          ),
          RowTile(
            leading: const RowBadge(AppIcons.clock),
            title: plan.pace,
            note: next ?? 'From the very first word',
          ),
          const RowTile(
            leading: RowBadge(AppIcons.mic),
            title: 'You speak in every lesson',
            note: 'Starting with the first one',
          ),
          const SizedBox(height: AppSpace.md),
          SquishyButton(
            label: 'Start lesson 1',
            icon: AppIcons.play,
            onPressed: onStart,
          ),
          TextLink('Change my plan', onPressed: onChange),
        ],
      ),
    );
  }
}
