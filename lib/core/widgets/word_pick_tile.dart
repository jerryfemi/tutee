import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../services/sound.dart';
import '../text/french_text.dart';
import 'option_tile.dart';
import 'speaker_button.dart';
import 'squishy_button.dart';

/// A French word to pick from a grid, with a speaker to hear it first. Shares
/// its colours with [OptionTile].
class WordPickTile extends StatelessWidget {
  const WordPickTile(
    this.word, {
    super.key,
    this.audio,
    this.state = OptionTileState.idle,
    required this.onPressed,
  });

  final String word;

  /// Its recording. Without one, the device's voice says it.
  final String? audio;
  final OptionTileState state;

  /// Null once the question has been answered.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = state.colors;
    return SquishyPressable(
      onPressed: onPressed,
      face: colors.face,
      edgeColor: colors.edge,
      borderColor: colors.border,
      edge: 4,
      fadeWhenDisabled: false,
      semanticLabel: state.spoken(word),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tall enough that the middle of the tile picks the word, not the
            // speaker under it.
            Container(
              constraints: const BoxConstraints(minHeight: 60),
              padding: const EdgeInsets.only(top: AppSpace.sm),
              alignment: Alignment.center,
              child: ExcludeSemantics(
                child: Text(
                  word.withFrenchSpacing,
                  style: AppText.frenchSmall.copyWith(color: colors.content),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SpeakerButton(
                  Sound.french(word, asset: audio),
                  label: 'Hear $word',
                  size: 20,
                  color: AppColors.primaryText,
                ),
                if (state.icon case final icon?)
                  AppIcon(icon, size: 24, color: colors.content),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
