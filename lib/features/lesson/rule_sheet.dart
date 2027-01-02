import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import '../../data/models/models.dart';
import 'drills/rule_points.dart';

/// A drill's question, with a way back to the rule it practises.
class RuleLink extends StatelessWidget {
  const RuleLink(this.rule, {super.key, required this.child});

  final RuleCardExercise rule;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        child,
        const SizedBox(height: AppSpace.xs),
        TextLink(
          'See the rule',
          icon: AppIcons.book,
          onPressed: () => showRuleSheet(context, rule),
        ),
      ],
    );
  }
}

/// The rule again. Looking costs nothing.
Future<void> showRuleSheet(BuildContext context, RuleCardExercise rule) =>
    showAppSheet<void>(
      context,
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(rule.title.withFrenchSpacing, style: AppText.heading2),
          const SizedBox(height: AppSpace.lg),
          RulePoints(rule.points),
          const SizedBox(height: AppSpace.lg),
          SquishyButton(
            label: 'Back to the question',
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
