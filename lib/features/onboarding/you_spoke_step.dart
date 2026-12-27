import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/confetti.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/squishy_button.dart';
import 'onboarding_layout.dart';
import 'pompon_says.dart';

/// After the first word out loud. It praises speaking, not how it sounded:
/// nothing checks that yet.
class YouSpokeStep extends StatelessWidget {
  const YouSpokeStep({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        OnboardingLayout(
          part: 1,
          actions: [
            SquishyButton(
              label: 'Keep going',
              icon: AppIcons.next,
              onPressed: onNext,
            ),
          ],
          children: [
            const PomponSays(
              'Bravo ! Tu parles français !',
              "Well done! You're speaking French!",
              reaction: PomponReaction.happy,
            ),
            const SizedBox(height: AppSpace.lg),
            Semantics(
              header: true,
              child: Text(
                'You just spoke French.',
                style: AppText.heading1,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpace.sm),
            Text(
              "That was your first word out loud. You'll speak in every "
              'lesson.',
              style: AppText.note.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        const Positioned.fill(child: Confetti(background: AppColors.bg)),
      ],
    );
  }
}
