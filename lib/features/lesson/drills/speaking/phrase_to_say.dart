import 'package:flutter/material.dart';

import '../../../../app/theme.dart';
import '../../../../core/icons/app_icons.dart';
import '../../../../core/text/french_text.dart';
import '../../../../core/widgets/squishy_button.dart';
import '../../../../core/widgets/waveform.dart';

/// The French to say out loud, with a button to hear it. While the learner
/// speaks, bars show that the mic hears them.
class PhraseToSay extends StatelessWidget {
  const PhraseToSay({
    super.key,
    required this.label,
    required this.french,
    required this.help,
    required this.loudness,
    required this.onListen,
  });

  final String label;
  final String french;

  /// How it sounds and what it means. Hidden while speaking.
  final String help;

  /// Null when not recording.
  final Stream<double>? loudness;
  final VoidCallback onListen;

  @override
  Widget build(BuildContext context) {
    final speaking = loudness != null;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                speaking ? "You're speaking" : label,
                style: AppText.label.copyWith(
                  color: speaking
                      ? AppColors.successText
                      : AppColors.primaryText,
                ),
              ),
              Text.rich(
                TextSpan(
                  text: french.withFrenchSpacing,
                  locale: const Locale('fr', 'FR'),
                ),
                style: AppText.frenchLine,
              ),
              if (!speaking && help.isNotEmpty)
                Text(
                  help,
                  style: AppText.caption.copyWith(color: AppColors.textMuted),
                ),
            ],
          ),
        ),
        const SizedBox(width: AppSpace.md),
        SizedBox(
          width: 56,
          child: speaking
              ? LiveWaveform(loudness!, bars: 6)
              : SquishyIconButton(
                  icon: AppIcons.listen,
                  label: 'Listen',
                  onPressed: onListen,
                ),
        ),
      ],
    );
  }
}

/// Moves with the learner's voice.
class LiveWaveform extends StatelessWidget {
  const LiveWaveform(this.loudness, {super.key, this.bars = 12});

  final Stream<double> loudness;
  final int bars;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: loudness,
      builder: (context, level) => Waveform(
        color: AppColors.success,
        level: level.data ?? 0,
        bars: bars,
      ),
    );
  }
}
