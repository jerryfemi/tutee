import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../text/french_text.dart';
import 'squishy_button.dart';

/// A word to tap when building a sentence. Once [used], it leaves an empty
/// slot of the same size, so the other words don't jump around.
class WordTile extends StatelessWidget {
  const WordTile(
    this.word, {
    super.key,
    required this.onPressed,
    this.used = false,
  });

  final String word;
  final VoidCallback? onPressed;
  final bool used;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.sm);
    final label = ConstrainedBox(
      constraints: const BoxConstraints(minWidth: AppSpace.minTouch),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.md, vertical: AppSpace.sm),
        child: Text(
          word.withFrenchSpacing,
          style: AppText.bodyBold,
          textAlign: TextAlign.center,
        ),
      ),
    );

    if (used) {
      return ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 4), // room for the edge
          child: Container(
            // Same 2px outline as the tile, so both are the same size.
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: radius,
              border: Border.all(color: AppColors.border, width: 2),
            ),
            child: Visibility.maintain(visible: false, child: label),
          ),
        ),
      );
    }

    return SquishyPressable(
      onPressed: onPressed,
      face: AppColors.surface,
      edgeColor: AppColors.iconButtonEdge,
      borderColor: AppColors.border,
      edge: 4,
      semanticLabel: word,
      borderRadius: radius,
      child: ExcludeSemantics(child: label),
    );
  }
}
