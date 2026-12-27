import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import '../text/french_text.dart';
import 'bottom_panel.dart';
import 'confetti.dart';
import 'fill_or_scroll.dart';
import 'pompon/pompon.dart';
import 'pompon/standing_pompon.dart';
import 'size_to_space.dart';

/// The blue screen after something is finished: a big French word, what it
/// means for the learner, a happy Pompon, and the details below.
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
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
                child: FillOrScroll(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: SafeArea(
                          bottom: false,
                          child: _Cheer(title: title, message: message),
                        ),
                      ),
                      BottomPanel(child: SafeArea(top: false, child: child)),
                    ],
                  ),
                ),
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

class _Cheer extends StatelessWidget {
  const _Cheer({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.phoneGutter,
        AppSpace.xl,
        AppSpace.phoneGutter,
        0,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Long titles shrink to one line instead of breaking.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title.withFrenchSpacing,
              style: AppText.display.copyWith(color: AppColors.onPrimary),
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
            max: 240,
            builder: (height) => ExcludeSemantics(
              child: StandingPompon(
                height: height,
                reaction: PomponReaction.happy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
