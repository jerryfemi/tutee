import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/wordmark.dart';

/// What the app opens with: Pompon pops up on blue, over the app's name.
///
/// The phone's own launch screen, before Flutter has started, is the same blue
/// (`opening_blue` on Android, LaunchScreen.storyboard on iPhone, index.html on
/// the web).
class OpeningScreen extends StatelessWidget {
  const OpeningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: Material(
        color: AppColors.primary,
        child: SafeArea(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.all(AppSpace.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Pompon(
                      reaction: reduceMotion
                          ? PomponReaction.wave
                          : PomponReaction.splash,
                      hideWhileLoading: true,
                    ),
                    const Wordmark.big(),
                    const SizedBox(height: AppSpace.xs),
                    Text(
                      'Speak French from day one.',
                      style: AppText.bodyBold.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
