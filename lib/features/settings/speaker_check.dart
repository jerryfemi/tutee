import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import 'settings_page.dart';

/// Plays a short line and asks if the learner heard it.
class SpeakerCheck extends HookConsumerWidget {
  const SpeakerCheck({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heard = useState<bool?>(null);

    Widget answer(String label, bool value) => Expanded(
      child: SquishyButton(
        label: label,
        variant: heard.value == value
            ? SquishyVariant.primary
            : SquishyVariant.soft,
        onPressed: () => heard.value = value,
      ),
    );

    return SettingsCard(
      children: [
        Row(
          children: [
            SquishyIconButton(
              icon: AppIcons.listen,
              label: 'Play a short line',
              variant: SquishyVariant.primary,
              onPressed: () => ref
                  .read(audioServiceProvider)
                  .play(french: "Bonjour ! Tu m'entends ?"),
            ),
            const SizedBox(width: AppSpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Can you hear Pompon?', style: AppText.title),
                  Text(
                    'Play a short line',
                    style: AppText.caption.copyWith(color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.md),
        Row(
          spacing: AppSpace.md,
          children: [answer('Yes', true), answer('No', false)],
        ),
        if (heard.value case final heard?)
          Padding(
            padding: const EdgeInsets.only(top: AppSpace.md),
            child: Semantics(
              liveRegion: true,
              child: Text(
                heard
                    ? 'Good. You are ready to go.'
                    : 'Turn the volume up, take your phone off silent, and '
                          'check that no headset is connected.',
                style: AppText.note.copyWith(color: AppColors.textMuted),
              ),
            ),
          ),
      ],
    );
  }
}
