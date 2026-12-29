import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/services/sound.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/speaker_button.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/waveform.dart';
import '../../core/widgets/word_chip.dart';
import '../lesson/drills/speaking/use_recorder.dart';
import 'settings_page.dart';

/// Say something, and see that it is heard.
class MicCheck extends HookConsumerWidget {
  const MicCheck({super.key});

  /// Louder than a quiet room.
  static const _voice = 0.35;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(audioServiceProvider);
    final service = ref.watch(recordingServiceProvider);
    final recorder = useRecorder(service);
    final recording = recorder.status == RecorderStatus.recording;
    final level = useState(0.0);
    final heard = useState(false);

    useEffect(() {
      if (!recording) return null;
      heard.value = false;
      return service.loudness.listen((loudness) {
        level.value = loudness;
        if (loudness > _voice) heard.value = true;
      }).cancel;
    }, [recording]);
    useEffect(() => audio.stop, const []);

    void toggle() {
      audio.stop();
      recorder.toggle();
    }

    return SettingsCard(
      children: [
        Center(
          child: SquishyIconButton(
            icon: AppIcons.mic,
            label: recording ? 'Stop' : 'Test the mic',
            variant: recording ? SquishyVariant.coral : SquishyVariant.primary,
            size: 72,
            onPressed: recorder.status == RecorderStatus.starting
                ? null
                : toggle,
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Text(
          recording
              ? 'Say « Bonjour, Pompon ! »'.withFrenchSpacing
              : 'Tap the mic to test it',
          style: AppText.title,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.md),
        SizedBox(
          height: 40,
          child: Center(
            child: Waveform(
              color: AppColors.success,
              level: recording ? level.value : 0,
            ),
          ),
        ),
        Semantics(
          liveRegion: true,
          child: switch (recorder.status) {
            RecorderStatus.failed => Padding(
              padding: const EdgeInsets.only(top: AppSpace.md),
              child: Text(
                "The mic is off, or Tutee isn't allowed to use it.",
                style: AppText.label.copyWith(color: AppColors.accentText),
                textAlign: TextAlign.center,
              ),
            ),
            _ when heard.value => const Padding(
              padding: EdgeInsets.only(top: AppSpace.md),
              child: Center(
                child: WordChip('We can hear you', state: WordChipState.good),
              ),
            ),
            _ when recorder.take != null => Padding(
              padding: const EdgeInsets.only(top: AppSpace.md),
              child: Text(
                'We heard nothing. Come closer and try again.',
                style: AppText.label.copyWith(color: AppColors.accentText),
                textAlign: TextAlign.center,
              ),
            ),
            _ => const SizedBox.shrink(),
          },
        ),
        if (recorder.take case final take? when !recording)
          SoundLink(
            'Hear yourself',
            sound: Sound.recording(take.path),
            icon: AppIcons.playCircle,
          ),
      ],
    );
  }
}
