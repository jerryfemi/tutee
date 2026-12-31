import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/services/sound.dart';
import '../../../core/widgets/sound_builder.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../data/models/models.dart';

/// One part of a word, to tap and hear. Letters nobody says are pale.
/// Belongs on [AppColors.primary].
class PartTile extends StatelessWidget {
  const PartTile(
    this.part, {
    super.key,
    required this.sound,
    required this.isLit,
    this.isSmall = false,
    required this.onPlay,
    required this.onStop,
  });

  final Syllable part;
  final Sound sound;

  /// The one the learner is at.
  final bool isLit;

  /// For when many share the width.
  final bool isSmall;
  final VoidCallback onPlay;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final name = part.text.trim();
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 150),
      child: SoundBuilder(
        sound,
        builder: (playing, _) => SquishyPressable(
          onPressed: playing ? onStop : onPlay,
          face: isLit ? AppColors.surface : AppColors.iconButtonEdge,
          edgeColor: AppColors.primaryEdge,
          borderColor: isLit ? AppColors.orbOuter : AppColors.iconButtonEdge,
          semanticLabel: playing ? 'Stop $name' : 'Hear $name',
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: ExcludeSemantics(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpace.sm,
                vertical: AppSpace.lg,
              ),
              child: Column(
                children: [
                  _OneLine(
                    height: AppSpace.xxxl,
                    child: Text.rich(
                      TextSpan(
                        locale: const Locale('fr', 'FR'),
                        children: [
                          for (final run in part.runs)
                            TextSpan(
                              text: run.text,
                              style: run.silent
                                  ? TextStyle(
                                      color: AppColors.textMuted.withValues(
                                        alpha: 0.7,
                                      ),
                                    )
                                  : null,
                            ),
                        ],
                      ),
                      style: isSmall ? AppText.heading2 : AppText.heading1,
                      softWrap: false,
                    ),
                  ),
                  _OneLine(
                    height: AppSpace.xl,
                    child: Text(
                      part.guide,
                      softWrap: false,
                      style: AppText.note.copyWith(color: AppColors.textMuted),
                    ),
                  ),
                  const SizedBox(height: AppSpace.xs),
                  AppIcon(
                    playing ? AppIcons.stop : AppIcons.listen,
                    size: 22,
                    color: AppColors.primaryText,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shrinks what is too wide, but keeps its height, so the tiles stay level.
class _OneLine extends StatelessWidget {
  const _OneLine({required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: FittedBox(fit: BoxFit.scaleDown, child: child),
  );
}
