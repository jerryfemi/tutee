import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../text/french_text.dart';

/// How one word of the learner's sentence went.
enum WordChipState { good, retry, neutral }

/// One word in a soft pill. Good and retry always carry an icon as well as a
/// colour, so nobody has to tell them apart by colour alone.
class WordChip extends StatelessWidget {
  const WordChip(this.word, {super.key, this.state = WordChipState.neutral});

  final String word;
  final WordChipState state;

  @override
  Widget build(BuildContext context) {
    final (background, content, iconColor, icon, spoken) = switch (state) {
      WordChipState.good => (
          AppColors.successSoft,
          AppColors.successText,
          AppColors.successStrong,
          AppIcons.tick,
          '$word, good',
        ),
      WordChipState.retry => (
          AppColors.accentSoft,
          AppColors.accentText,
          AppColors.accentText,
          AppIcons.replay,
          '$word, try again',
        ),
      WordChipState.neutral => (
          AppColors.primarySoft,
          AppColors.primaryText,
          AppColors.primaryText,
          null,
          word,
        ),
    };

    return Semantics(
      label: spoken,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.md, vertical: AppSpace.sm),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                AppIcon(icon, size: 16, color: iconColor),
                const SizedBox(width: AppSpace.xs),
              ],
              Flexible(
                child: Text(
                  word.withFrenchSpacing,
                  style: AppText.label.copyWith(color: content),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
