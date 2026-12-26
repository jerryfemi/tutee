import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/squishy_button.dart';
import 'tutor_prompt_builder.dart';

/// Live conversation with Pompon.
///
/// Placeholder for now: it shows Pompon, the scenario, and the system prompt
/// he will receive, so you can check and tweak it before live sessions are
/// connected (Phase 5 in docs/PLAN.md, after the Serverpod backend).
class TutorScreen extends ConsumerStatefulWidget {
  const TutorScreen({super.key, required this.unitId});

  final String unitId;

  @override
  ConsumerState<TutorScreen> createState() => _TutorScreenState();
}

class _TutorScreenState extends ConsumerState<TutorScreen> {
  final _pompon = PomponController();

  @override
  void dispose() {
    _pompon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final unitId = widget.unitId;
    return Scaffold(
      appBar: AppBar(title: const Text('Talk with Pompon')),
      body: AsyncView(
        value: ref.watch(unitProvider(unitId)),
        builder: (unit) {
          final scenario = unit.roleplay;
          if (scenario == null) {
            return const Center(child: Text('No role-play for this unit yet.'));
          }
          final prompt = const TutorPromptBuilder()
              .build(unit: unit, scenario: scenario);
          return ListView(
            padding: const EdgeInsets.all(AppSpace.phoneGutter),
            children: [
              Center(child: PomponOrb(controller: _pompon, size: 240)),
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
                icon: Icons.mic_rounded,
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
