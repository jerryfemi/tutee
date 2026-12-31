import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/services/sound.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/speaker_button.dart';

/// Something new, big and out loud: the front of a word or sound card.
class WordFace extends StatelessWidget {
  const WordFace({
    super.key,
    required this.tag,
    required this.word,
    required this.sound,
    this.guide,
    this.action,
  });

  /// What it is, such as "New word · 1 of 9".
  final String tag;
  final String word;

  /// A line under it: how it sounds, or where it is heard.
  final String? guide;
  final FrenchSound sound;

  /// Something more to do with the word, under "Slower".
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpace.phoneGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.lg,
              vertical: AppSpace.xs,
            ),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Text(
              tag,
              style: AppText.label.copyWith(color: AppColors.primaryText),
            ),
          ),
          const SizedBox(height: AppSpace.sm),
          // Long phrases shrink to one line instead of breaking.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text.rich(
              TextSpan(
                text: word.withFrenchSpacing,
                locale: const Locale('fr', 'FR'),
              ),
              style: AppText.bigWord,
              // Or it is measured as if it broke, and pushes the panel down.
              softWrap: false,
            ),
          ),
          if (guide case final guide?)
            Text(
              guide,
              style: AppText.title.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          const SizedBox(height: AppSpace.xl),
          ListenButton(sound, size: 88),
          const SizedBox(height: AppSpace.sm),
          SoundLink(
            'Slower',
            sound: sound.copyWith(slow: true),
            icon: AppIcons.slower,
          ),
          if (action case final action?) ...[
            const SizedBox(height: AppSpace.xs),
            action,
          ],
        ],
      ),
    );
  }
}
