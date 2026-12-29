import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/services/app_lines.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/choice_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import 'speed_words.dart';

/// Pick how fast Pompon speaks. Each choice is heard straight away.
Future<void> showSpeedSheet(BuildContext context) =>
    showAppSheet<void>(context, builder: (_) => const _Speeds());

class _Speeds extends ConsumerWidget {
  const _Speeds();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(progressProvider).value?.settings ?? const LearnerSettings();

    Future<void> pick(SpeakingSpeed speed) async {
      await ref
          .read(progressProvider.notifier)
          .setSettings(settings.copyWith(speed: speed));
      const sample = AppLines.speedSample;
      await ref
          .read(audioServiceProvider)
          .play(Sound.french(sample.french, asset: sample.audio));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Speaking speed',
          style: AppText.heading2,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.xs),
        Text(
          'Tap one to hear it.',
          style: AppText.note.copyWith(color: AppColors.textMuted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.lg),
        ChoiceTiles(
          children: [
            for (final speed in SpeakingSpeed.values)
              ChoiceTile(
                title: speed.title,
                note: speed.note,
                selected: speed == settings.speed,
                onPressed: () => pick(speed),
              ),
          ],
        ),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(label: 'Done', onPressed: () => Navigator.pop(context)),
      ],
    );
  }
}
