import 'package:flutter/material.dart';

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
class PlanReady extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final name = plan.name;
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
            title: '${plan.minutesPerDay} minutes a day',
            note: plan.start == StartingPoint.zero
                ? 'From the very first word'
                : 'From lesson 1, quick if you know it',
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
