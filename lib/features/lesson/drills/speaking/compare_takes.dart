import 'package:flutter/material.dart';

import '../../../../app/theme.dart';
import '../../../../core/icons/app_icons.dart';
import '../../../../core/text/french_text.dart';
import '../../../../core/widgets/squishy_button.dart';
import '../../../../core/widgets/waveform.dart';

/// Pompon's version and the learner's, one above the other. The learner
/// decides if it sounds right: nothing scores them yet.
class CompareTakes extends StatelessWidget {
  const CompareTakes({
    super.key,
    required this.french,
    required this.seconds,
    required this.onPlayPompon,
    required this.onPlayMine,
    required this.onAgain,
    required this.onDone,
  });

  final String french;
  final int seconds;
  final VoidCallback onPlayPompon;
  final VoidCallback onPlayMine;
  final VoidCallback onAgain;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _Take(
          title: 'Pompon',
          detail: french.withFrenchSpacing,
          button: AppColors.primary,
          edge: AppColors.primaryEdge,
          wave: AppColors.primary,
          onPlay: onPlayPompon,
        ),
        const SizedBox(height: AppSpace.md),
        _Take(
          title: 'You',
          detail: seconds == 1 ? '1 second' : '$seconds seconds',
          button: AppColors.successStrong,
          edge: AppColors.successStrongEdge,
          wave: AppColors.success,
          onPlay: onPlayMine,
        ),
        const SizedBox(height: AppSpace.lg),
        Row(
          children: [
            Expanded(
              child: SquishyButton(
                label: 'Again',
                icon: AppIcons.replay,
                variant: SquishyVariant.soft,
                onPressed: onAgain,
              ),
            ),
            const SizedBox(width: AppSpace.md),
            Expanded(
              child: SquishyButton(label: 'Sounds good', onPressed: onDone),
            ),
          ],
        ),
      ],
    );
  }
}

class _Take extends StatelessWidget {
  const _Take({
    required this.title,
    required this.detail,
    required this.button,
    required this.edge,
    required this.wave,
    required this.onPlay,
  });

  final String title;
  final String detail;
  final Color button;
  final Color edge;
  final Color wave;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          SquishyPressable(
            onPressed: onPlay,
            face: button,
            edgeColor: edge,
            edge: 4,
            semanticLabel: 'Play $title',
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: const SizedBox.square(
              dimension: 52,
              child: AppIcon(
                AppIcons.play,
                size: 24,
                color: AppColors.onPrimary,
              ),
            ),
          ),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.title),
                Text(
                  detail,
                  style: AppText.caption.copyWith(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpace.sm),
          SizedBox(width: 64, child: Waveform(color: wave, bars: 8)),
        ],
      ),
    );
  }
}
