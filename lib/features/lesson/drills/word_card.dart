import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/pompon/standing_pompon.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/text_link.dart';
import '../../../data/models/models.dart';
import '../drill_layout.dart';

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
        LessonSheet(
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
                _Example(french: french, english: item.exampleEnglish),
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

class _Example extends ConsumerWidget {
  const _Example({required this.french, required this.english});

  final String french;
  final String? english;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          const ExcludeSemantics(child: StandingPompon(height: 46)),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(french.withFrenchSpacing, style: AppText.title),
                if (english case final english?)
                  Text(
                    english,
                    style: AppText.caption.copyWith(color: AppColors.textMuted),
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Hear the example',
            icon: const AppIcon(
              AppIcons.playCircle,
              size: 28,
              color: AppColors.primaryText,
            ),
            onPressed: () =>
                ref.read(audioServiceProvider).play(french: french),
          ),
        ],
      ),
    );
  }
}
