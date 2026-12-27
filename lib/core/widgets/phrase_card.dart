import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../text/french_text.dart';
import 'squishy_button.dart';

/// The French phrase being learned, big, with a button to hear it.
///
/// The pronunciation guide and the English are optional: later in a lesson
/// they are left out so the learner has to remember.
class PhraseCard extends ConsumerWidget {
  const PhraseCard({
    super.key,
    required this.french,
    this.pronunciation,
    this.english,
    this.label = 'Say it back',
    this.audioAsset,
  });

  final String french;

  /// English-style spelling of the sound, for example "zhuh mah-pell".
  final String? pronunciation;
  final String? english;
  final String label;

  /// The recorded clip. Without one, the device's French voice is used.
  final String? audioAsset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final muted = AppText.caption.copyWith(color: AppColors.textMuted);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.phoneGutter),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style:
                          AppText.label.copyWith(color: AppColors.primaryText)),
                  const SizedBox(height: AppSpace.xs),
                  Text.rich(
                    TextSpan(
                      text: french.withFrenchSpacing,
                      // Asks screen readers to read it as French.
                      locale: const Locale('fr', 'FR'),
                    ),
                    style: AppText.frenchLine,
                  ),
                  if (pronunciation case final guide?) ...[
                    const SizedBox(height: AppSpace.xs),
                    Text(guide, style: muted),
                  ],
                  if (english case final meaning?) ...[
                    const SizedBox(height: AppSpace.xs),
                    Text(meaning, style: muted),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpace.lg),
            SquishyIconButton(
              icon: AppIcons.listen,
              label: 'Listen',
              variant: SquishyVariant.primary,
              onPressed: () => ref
                  .read(audioServiceProvider)
                  .play(french: french, assetPath: audioAsset),
            ),
          ],
        ),
      ),
    );
  }
}
