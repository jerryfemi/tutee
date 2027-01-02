import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/pompon/standing_pompon.dart';
import '../../../core/widgets/size_to_space.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stage_and_panel.dart';
import '../../../core/widgets/tag.dart';
import '../../../data/models/models.dart';
import 'rule_points.dart';

/// A grammar rule in plain words, with an example for each part.
///
/// Belongs on [AppColors.primary].
class RuleCard extends StatelessWidget {
  const RuleCard({super.key, required this.exercise, required this.onDone});

  final RuleCardExercise exercise;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return StageAndPanel(
      stageAlignment: MainAxisAlignment.center,
      stage: [
        const Tag('The rule'),
        const SizedBox(height: AppSpace.md),
        Text(
          exercise.title.withFrenchSpacing,
          textAlign: TextAlign.center,
          style: AppText.heading1.copyWith(color: AppColors.surface),
        ),
        const SizedBox(height: AppSpace.md),
        SizeToSpace(
          min: 56,
          max: 120,
          builder: (height) =>
              ExcludeSemantics(child: StandingPompon(height: height)),
        ),
      ],
      panel: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RulePoints(exercise.points),
          const SizedBox(height: AppSpace.lg),
          SquishyButton(label: 'Got it', onPressed: onDone),
        ],
      ),
    );
  }
}
