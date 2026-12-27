import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/pompon/use_pompon_controller.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/status_view.dart';
import 'tutor_prompt_builder.dart';

/// Live conversation with Pompon.
///
/// Placeholder for now: it shows Pompon, the scenario, and the system prompt
/// he will receive, so you can check and tweak it before live sessions are
/// connected (Phase 7 in docs/PLAN.md, after the Serverpod backend).
class TutorScreen extends HookConsumerWidget {
  const TutorScreen({super.key, required this.unitId});

  final String unitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pompon = usePomponController();
    return Scaffold(
      appBar: AppBar(title: const Text('Talk with Pompon')),
      body: AsyncView(
        value: ref.watch(unitProvider(unitId)),
        onRetry: () => ref.invalidate(unitProvider(unitId)),
        empty: (unit) => unit.roleplay == null
            ? const StatusView.empty(
                french: 'Bientôt !',
                message: 'There is no role-play in this unit yet.',
              )
            : null,
        builder: (unit) {
          final scenario = unit.roleplay!; // no role-play: see empty
          final prompt = const TutorPromptBuilder()
              .build(unit: unit, scenario: scenario);
          return ListView(
            padding: const EdgeInsets.all(AppSpace.phoneGutter),
            children: [
              Center(child: PomponOrb(controller: pompon, size: 240)),
              const SizedBox(height: AppSpace.lg),
              Text(scenario.title,
                  style: AppText.heading2, textAlign: TextAlign.center),
              const SizedBox(height: AppSpace.xs),
              Text(scenario.learnerGoal,
                  style: AppText.body.copyWith(color: AppColors.textMuted),
                  textAlign: TextAlign.center),
              const SizedBox(height: AppSpace.xl),
              const SquishyButton(
                label: 'Start conversation',
                icon: AppIcons.mic,
                onPressed: null, // enabled once live sessions are connected
              ),
              const SizedBox(height: AppSpace.xl),
              ExpansionTile(
                title: const Text('Tutor instructions (debug)'),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: SelectableText(prompt),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
