import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/speaker_button.dart';
import '../lesson/drills/speaking/compare_takes.dart';
import '../lesson/drills/speaking/mic_controls.dart';
import '../lesson/drills/speaking/phrase_to_say.dart';
import '../lesson/drills/speaking/use_recorder.dart';

/// The first half of a review card: say the word, then hear Pompon and
/// yourself. Nothing is marked, since speech isn't checked yet.
class SayStep extends HookConsumerWidget {
  const SayStep({
    super.key,
    required this.sound,
    required this.onDone,
    required this.onSkip,
  });

  final FrenchSound sound;
  final VoidCallback onDone;

  /// The learner can't speak now.
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(audioServiceProvider);
    final service = ref.watch(recordingServiceProvider);
    final recorder = useRecorder(service);
    final recording = recorder.status == RecorderStatus.recording;
    final loudness = useMemoized(() => recording ? service.loudness : null, [
      recording,
    ]);

    if (recorder.take case final take?) {
      return CompareTakes(
        pompon: sound,
        mine: Sound.recording(take.path),
        seconds: take.seconds,
        onAgain: () {
          player.stop();
          recorder.clear();
        },
        onDone: () {
          player.stop();
          onDone();
        },
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 72,
          child: Center(
            child: loudness == null
                ? ListenButton(sound, size: 72)
                : LiveWaveform(loudness),
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        MicControls(
          status: recorder.status,
          onMic: () {
            player.stop(); // or the mic would record Pompon
            recorder.toggle();
          },
          onSkip: () {
            player.stop();
            onSkip();
          },
        ),
      ],
    );
  }
}
