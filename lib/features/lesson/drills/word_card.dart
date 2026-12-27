import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/bottom_panel.dart';
import '../../../core/widgets/example_card.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/text_link.dart';
import '../../../data/models/models.dart';

/// Meeting a word: big and out loud on blue, its meaning and an example below.
/// Belongs on [AppColors.primary].
class WordCard extends ConsumerWidget {
  const WordCard({
    super.key,
    required this.item,
    required this.position,
    required this.onDone,
  });

  final LessonItem item;

  /// Which new word this is, such as "1 of 9".
  final String position;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void listen({bool slow = false}) => ref
        .read(audioServiceProvider)
        .play(french: item.french, assetPath: item.audio, slow: slow);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(AppSpace.phoneGutter),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpace.lg,
                    vertical: AppSpace.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(
                    'New word · $position',
                    style: AppText.label.copyWith(color: AppColors.primaryText),
                  ),
                ),
                const SizedBox(height: AppSpace.sm),
                // Long phrases shrink to one line instead of breaking.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text.rich(
                    TextSpan(
                      text: item.french.withFrenchSpacing,
                      locale: const Locale('fr', 'FR'),
                    ),
                    style: AppText.bigWord.copyWith(color: AppColors.onPrimary),
                  ),
                ),
                if (item.pronunciation case final guide?)
                  Text(
                    guide,
                    style: AppText.title.copyWith(color: AppColors.onPrimary),
                    textAlign: TextAlign.center,
                  ),
                const SizedBox(height: AppSpace.xl),
                SquishyIconButton(
                  icon: AppIcons.listen,
                  label: 'Listen',
                  variant: SquishyVariant.onBlue,
                  size: 88,
                  onPressed: listen,
                ),
                const SizedBox(height: AppSpace.sm),
                TextLink(
                  'Slower',
                  icon: AppIcons.slower,
                  color: AppColors.onPrimary,
                  onPressed: () => listen(slow: true),
                ),
              ],
            ),
          ),
        ),
        BottomPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(item.english, style: AppText.heading2),
              if (item.note case final note?)
                Text(
                  note,
                  style: AppText.note.copyWith(color: AppColors.textMuted),
                ),
              if (item.exampleFrench case final french?) ...[
                const SizedBox(height: AppSpace.lg),
                ExampleCard(french: french, english: item.exampleEnglish),
              ],
              const SizedBox(height: AppSpace.lg),
              SquishyButton(label: 'Got it', onPressed: onDone),
            ],
          ),
        ),
      ],
    );
  }
}
