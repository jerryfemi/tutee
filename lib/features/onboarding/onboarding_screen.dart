import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../data/models/models.dart';
import '../tour/tour.dart';
import 'first_word_step.dart';
import 'goal_step.dart';
import 'name_step.dart';
import 'plan_ready.dart';
import 'welcome_step.dart';
import 'you_spoke_step.dart';

enum _Step {
  welcome,
  firstWord,
  youSpoke,
  name,
  goal,
  ready;

  /// Where Back goes. The first word isn't said twice.
  _Step? get before => switch (this) {
    welcome || ready => null,
    firstWord || youSpoke || name => welcome,
    goal => name,
  };
}

/// The first time the app opens: meet Pompon, say a first word, and make a
/// plan. Nothing is saved until the plan is ready.
class OnboardingScreen extends HookConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = useState(_Step.welcome);
    final plan = useState(const LearnerPlan());
    final recording = ref.watch(recordingServiceProvider);

    void go(_Step to) => step.value = to;
    void back() => go(step.value.before!);

    Future<void> save() async {
      await ref.read(progressProvider.notifier).setPlan(plan.value);
      if (context.mounted) go(_Step.ready);
    }

    void lookAround() {
      ref.read(tourProvider.notifier).start();
      context.go('/');
    }

    return PopScope(
      canPop: step.value.before == null,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) back();
      },
      child: Scaffold(
        body: switch (step.value) {
          _Step.welcome => WelcomeStep(
            askForMic: recording.askForMic,
            onMic: () => go(_Step.firstWord),
            onSkip: () => go(_Step.name),
          ),
          _Step.firstWord => FirstWordStep(
            onDone: () => go(_Step.youSpoke),
            onSkip: () => go(_Step.name),
          ),
          _Step.youSpoke => YouSpokeStep(onNext: () => go(_Step.name)),
          _Step.name => NameStep(
            name: plan.value.name,
            onBack: back,
            onNext: (name) {
              plan.value = plan.value.copyWith(name: name);
              go(_Step.goal);
            },
          ),
          _Step.goal => GoalStep(
            plan: plan.value,
            onChanged: (changed) => plan.value = changed,
            onBack: back,
            onNext: save,
          ),
          _Step.ready => PlanReady(
            plan: plan.value,
            onStart: lookAround,
            onChange: () => go(_Step.goal),
          ),
        },
      ),
    );
  }
}
