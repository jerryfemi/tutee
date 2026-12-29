import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import '../text/french_text.dart';
import 'confetti.dart';
import 'pompon/pompon.dart';
import 'pompon/standing_pompon.dart';
import 'size_to_space.dart';
import 'stage_and_panel.dart';

/// The blue screen after something is finished: a big French word, what it
/// means for the learner, a happy Pompon, and the details in the panel.
class Celebration extends StatelessWidget {
  const Celebration({
    super.key,
    required this.title,
    required this.message,
    this.confetti = false,
    required this.child,
  });

  final String title;
  final String message;

  /// For the big moments only.
  final bool confetti;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: AppColors.primary,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: AppSpace.xl),
              child: StageAndPanel(
                stage: [
                  // Long titles shrink to one line instead of breaking.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title.withFrenchSpacing,
                      style: AppText.display.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                  Text(
                    message,
                    style: AppText.title.copyWith(color: AppColors.onPrimary),
                    textAlign: TextAlign.center,
                  ),
                  // Room for his hair when he jumps for joy.
                  const SizedBox(height: AppSpace.xxxl),
                  SizeToSpace(
                    min: 120,
                    max: ScreenSize.of(context).tallestPompon,
                    builder: (height) => ExcludeSemantics(
                      child: StandingPompon(
                        height: height,
                        reaction: PomponReaction.happy,
                      ),
                    ),
                  ),
                ],
                panel: child,
              ),
            ),
            if (confetti)
              const Positioned.fill(
                child: Confetti(background: AppColors.primary),
              ),
          ],
        ),
      ),
    );
  }
}
