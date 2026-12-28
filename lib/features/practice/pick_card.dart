import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/practice/practice_theme.dart';
import 'practice_words.dart';

/// What Pompon would practise today.
class PickCard extends StatelessWidget {
  const PickCard({
    super.key,
    required this.theme,
    required this.day,
    required this.minutes,
    required this.onStart,
  });

  final PracticeTheme theme;
  final DateTime day;
  final int minutes;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    TextStyle onBlue(TextStyle style) =>
        style.copyWith(color: AppColors.onPrimary);

    return HeroCard(
      children: [
        _WithPompon(
          children: [
            Text("${dayName(day)}, Pompon's pick", style: onBlue(AppText.label)),
            Text(
              theme.french.withFrenchSpacing,
              style: onBlue(AppText.heading2),
            ),
            Text(
              '${theme.title} · about $minutes '
              '${minutes == 1 ? 'minute' : 'minutes'}',
              style: onBlue(AppText.label),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Start',
          icon: AppIcons.play,
          variant: SquishyVariant.onBlue,
          onPressed: onStart,
        ),
      ],
    );
  }
}

/// Today's pick is finished.
class PickDoneCard extends StatelessWidget {
  const PickDoneCard({super.key, required this.tomorrow});

  /// Null when nothing is planned.
  final PracticeTheme? tomorrow;

  @override
  Widget build(BuildContext context) {
    final note = switch (tomorrow) {
      final theme? => 'Nice work! Tomorrow: ${theme.object}.',
      null => 'Nice work!',
    };
    return HeroCard(
      color: AppColors.successSoft,
      children: [
        _WithPompon(
          reaction: PomponReaction.happy,
          children: [
            Text(
              "Today's practice is done",
              style: AppText.label.copyWith(color: AppColors.successText),
            ),
            Text('Bien joué !'.withFrenchSpacing, style: AppText.heading2),
            Text(
              note,
              style: AppText.caption.copyWith(color: AppColors.successText),
            ),
          ],
        ),
      ],
    );
  }
}

class _WithPompon extends StatelessWidget {
  const _WithPompon({
    required this.children,
    this.reaction = PomponReaction.none,
  });

  final List<Widget> children;
  final PomponReaction reaction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
        const SizedBox(width: AppSpace.sm),
        ExcludeSemantics(
          child: StandingPompon(height: 96, reaction: reaction),
        ),
      ],
    );
  }
}
