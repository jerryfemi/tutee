import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/widgets/async_view.dart';
import 'tutor_prompt_builder.dart';

/// Live conversation with the AI tutor.
///
/// Placeholder for now: it shows the scenario and the system prompt the
/// tutor will receive, so you can check and tweak it before wiring up
/// Gemini Live (Phase 3 in docs/PLAN.md).
class TutorScreen extends ConsumerWidget {
  const TutorScreen({super.key, required this.unitId});

  final String unitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Talk with your tutor')),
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
            padding: const EdgeInsets.all(16),
            children: [
              Text(scenario.title,
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(scenario.learnerGoal),
              const SizedBox(height: 24),
              Center(
                child: FilledButton.icon(
                  icon: const Icon(Icons.mic_rounded),
                  label: const Text('Start conversation'),
                  onPressed: null, // enabled once Gemini Live is connected
                ),
              ),
              const SizedBox(height: 24),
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
