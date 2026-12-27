import 'dart:math';

import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/squishy_button.dart';
import 'review_words.dart';

/// Words are waiting.
class ReviewHero extends StatelessWidget {
  const ReviewHero({super.key, required this.due, required this.onStart});

  final int due;
  final VoidCallback onStart;

  static const _secondsPerCard = 20;

  @override
  Widget build(BuildContext context) {
    final minutes = max(1, (due * _secondsPerCard / 60).round());
    TextStyle onBlue(TextStyle style) =>
        style.copyWith(color: AppColors.onPrimary);

    return HeroCard(
      children: [
        _WithPompon(
          children: [
            Text('Ready to review', style: onBlue(AppText.label)),
            Text(wordsText(due), style: onBlue(AppText.heading1)),
            Text(
              'About $minutes ${minutes == 1 ? 'minute' : 'minutes'}',
              style: onBlue(AppText.label),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.lg),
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

/// Nothing is due.
class AllFreshHero extends StatelessWidget {
  const AllFreshHero({super.key});

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      color: AppColors.successSoft,
      children: [
        _WithPompon(
          reaction: PomponReaction.happy,
          children: [
            Text(
              "C'est tout frais !".withFrenchSpacing,
              style: AppText.heading2,
            ),
            Text(
              'Your words are all fresh. Nothing to review right now.',
              style: AppText.note.copyWith(color: AppColors.successText),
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
          child: StandingPompon(height: 112, reaction: reaction),
        ),
      ],
    );
  }
}
