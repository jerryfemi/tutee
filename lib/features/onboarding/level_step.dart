import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/choice_row.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import 'onboarding_layout.dart';

/// How much French the learner has already.
///
/// Not in the welcome for now: every answer starts at lesson 1. It comes back
/// with the level check (step 5.9 in docs/PLAN.md), as part 3 of 4.
class LevelStep extends StatelessWidget {
  const LevelStep({
    super.key,
    required this.start,
    required this.onChanged,
    required this.onBack,
    required this.onNext,
  });

  final StartingPoint start;
  final ValueChanged<StartingPoint> onChanged;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      part: 3,
      onBack: onBack,
      actions: [
        SquishyButton(
          label: 'Continue',
          icon: AppIcons.next,
          onPressed: onNext,
        ),
      ],
      children: [
        const OnboardingQuestion(
          'How much French do you have?',
          note: 'Pick the closest.',
        ),
        for (final point in StartingPoint.values) ...[
          _row(point),
          const SizedBox(height: AppSpace.md),
        ],
      ],
    );
  }

  Widget _row(StartingPoint point) {
    final (icon, title, note) = switch (point) {
      StartingPoint.zero => (
        AppIcons.leaf,
        'Zero. Not even bonjour.',
        'We start from the very first word.',
      ),
      StartingPoint.fewWords => (
        AppIcons.chat,
        'A few words.',
        'Bonjour, merci, croissant. That kind of thing.',
      ),
      StartingPoint.simpleSentences => (
        AppIcons.cup,
        'I can order a croissant.',
        'Simple sentences, if I take my time.',
      ),
      StartingPoint.shortChat => (
        AppIcons.captions,
        'I can hold a short chat.',
        'About my day, or my weekend.',
      ),
    };
    return ChoiceRow(
      icon: icon,
      title: title,
      note: note,
      selected: point == start,
      onPressed: () => onChanged(point),
    );
  }
}
