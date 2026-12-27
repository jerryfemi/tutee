import 'package:flutter/material.dart';

import '../../../../app/theme.dart';
import '../../../../core/icons/app_icons.dart';
import '../../../../core/widgets/mic_help_sheet.dart';
import '../../../../core/widgets/squishy_button.dart';
import '../../../../core/widgets/text_link.dart';
import 'use_recorder.dart';

/// The mic button, what to do with it, and the way out for a learner who can't
/// speak right now.
class MicControls extends StatelessWidget {
  const MicControls({
    super.key,
    required this.status,
    required this.onMic,
    required this.onSkip,
    this.onHint,
  });

  final RecorderStatus status;
  final VoidCallback onMic;
  final VoidCallback onSkip;

  /// Null when there is no hint, or it is showing already.
  final VoidCallback? onHint;

  @override
  Widget build(BuildContext context) {
    final recording = status == RecorderStatus.recording;
    final skip = TextLink("I can't speak now", onPressed: onSkip);

    return Column(
      children: [
        SquishyIconButton(
          icon: AppIcons.mic,
          label: recording ? 'Stop recording' : 'Start recording',
          variant: recording ? SquishyVariant.coral : SquishyVariant.primary,
          size: 84,
          onPressed: status == RecorderStatus.starting ? null : onMic,
        ),
        const SizedBox(height: AppSpace.sm),
        Semantics(
          liveRegion: true,
          child: Text(
            switch (status) {
              RecorderStatus.recording => "Tap when you're done",
              RecorderStatus.failed =>
                "I can't hear you. Check that Tutee may use the microphone, "
                    'then tap again.',
              _ => 'Tap and talk',
            },
            style: AppText.label.copyWith(color: AppColors.textMuted),
            textAlign: TextAlign.center,
          ),
        ),
        if (status == RecorderStatus.failed)
          TextLink('Fix my mic', onPressed: () => showMicHelp(context)),
        const SizedBox(height: AppSpace.xs),
        if (onHint == null)
          skip
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: TextLink('Hint', icon: AppIcons.hint, onPressed: onHint),
              ),
              Flexible(child: skip),
            ],
          ),
      ],
    );
  }
}
