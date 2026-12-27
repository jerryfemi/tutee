import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/mic_help_sheet.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import 'onboarding_layout.dart';
import 'pompon_says.dart';

/// The only place Pompon introduces himself, and where he asks for the mic.
class WelcomeStep extends HookWidget {
  const WelcomeStep({
    super.key,
    required this.askForMic,
    required this.onMic,
    required this.onSkip,
  });

  final Future<bool> Function() askForMic;

  /// The mic is on.
  final VoidCallback onMic;

  /// Not now, or it can't be turned on.
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final asking = useState(false);
    final blocked = useState(false);

    Future<void> turnOn() async {
      asking.value = true;
      final allowed = await askForMic();
      if (!context.mounted) return;
      asking.value = false;
      blocked.value = !allowed;
      if (allowed) onMic();
    }

    return OnboardingLayout(
      part: 1,
      actions: [
        if (blocked.value)
          SquishyButton(
            label: 'Go on without it',
            icon: AppIcons.next,
            onPressed: onSkip,
          )
        else
          SquishyButton(
            label: 'Turn on my mic',
            icon: AppIcons.mic,
            onPressed: asking.value ? null : turnOn,
          ),
        if (blocked.value)
          TextLink('Try again', onPressed: turnOn)
        else
          TextLink('Not now', onPressed: onSkip),
      ],
      children: [
        const PomponSays(
          'Salut ! Je suis Pompon.',
          "Hi! I'm Pompon, your French tutor.",
          reaction: PomponReaction.wave,
          size: 250,
        ),
        const SizedBox(height: AppSpace.lg),
        Semantics(
          header: true,
          child: Text(
            "Let's talk French together.",
            style: AppText.heading1,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        Semantics(
          liveRegion: true,
          child: blocked.value
              ? RowTile(
                  leading: const RowBadge(
                    AppIcons.micOff,
                    tone: BadgeTone.coral,
                  ),
                  title: 'The mic is off',
                  note:
                      'See how to turn it on, now or later. Until then, skip '
                      'what you would say out loud.',
                  tone: RowTone.coral,
                  onTap: () => showMicHelp(context),
                )
              : const RowTile(
                  leading: RowBadge(AppIcons.mic),
                  title: 'Pompon needs your mic',
                  note:
                      'You learn by talking. Your recordings stay on this '
                      'device.',
                ),
        ),
      ],
    );
  }
}
