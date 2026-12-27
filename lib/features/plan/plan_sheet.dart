import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import 'plan_choices.dart';
import 'plan_summary.dart';

/// Change the goal and the minutes a day. Saved with every tap.
Future<void> showPlanSheet(BuildContext context) =>
    showAppSheet<void>(context, builder: (_) => const _Plan());

class _Plan extends ConsumerWidget {
  const _Plan();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(progressProvider).value?.plan ?? const LearnerPlan();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Your plan', style: AppText.heading2, textAlign: TextAlign.center),
        const SizedBox(height: AppSpace.lg),
        PlanChoices(
          plan: plan,
          onChanged: ref.read(progressProvider.notifier).setPlan,
        ),
        const SizedBox(height: AppSpace.lg),
        PlanSummary(plan: plan),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(label: 'Done', onPressed: () => Navigator.pop(context)),
      ],
    );
  }
}
