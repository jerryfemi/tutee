import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme.dart';
import '../../../../core/lip_sync/use_lip_sync.dart';
import '../../../../core/widgets/bottom_panel.dart';
import '../../../../core/widgets/pompon/pompon.dart';
import '../../../../core/widgets/pompon/pompon_orb.dart';
import '../../../../core/widgets/pompon/use_pompon_controller.dart';
import '../../../../core/widgets/size_to_space.dart';
import '../../../../core/widgets/word_chip.dart';
import '../../../../data/models/models.dart';
import '../../drill_layout.dart';
import '../../drill_text.dart';
import 'checked_words.dart';
import 'compare_takes.dart';
import 'mic_controls.dart';
import 'phrase_to_say.dart';
import 'use_recorder.dart';
import 'use_speech_check.dart';

/// Say it out loud, then hear Pompon and yourself. For shadowing, "Say it
/// back" and, with only the English to go by, "Say it in French".
class SpeakingDrill extends HookConsumerWidget {
  const SpeakingDrill({
    super.key,
    required this.exercise,
    required this.item,
    required this.onDone,
    required this.onSkip,
    this.bubble,
  });

  final Exercise exercise;
  final LessonItem? item;
  final VoidCallback onDone;
  final VoidCallback onSkip;

  /// Something for Pompon to say above his orb.
  final Widget? bubble;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(audioServiceProvider);
    final service = ref.watch(recordingServiceProvider);
    final recorder = useRecorder(service);
    final hinted = useState(false);
    final recording = recorder.status == RecorderStatus.recording;
    final loudness = useMemoized(() => recording ? service.loudness : null, [
      recording,
    ]);

    final (french, asset) = spokenLine(exercise);
    final check = useSpeechCheck(
      ref.watch(speechCheckerProvider),
      recorder.take,
      french,
    );
    void playPompon() => audio.play(french: french, assetPath: asset);
    void toggleMic() {
      audio.stop(); // or the mic would record Pompon
      recorder.toggle();
    }

    if (recorder.take case final take?) {
      return DrillLayout(
        label: 'Listen to both',
        question: Text(
          switch (check) {
            (result: final result?, isChecking: _) => checkedLine(result),
            (result: _, isChecking: true) => 'Let me think about that…',
            _ => 'Hear Pompon, then you. How close was it?',
          },
          style: AppText.button,
        ),
        // Never sad about a word: he only shows when it went well.
        reaction: check.result?.isClear ?? false
            ? PomponReaction.happy
            : PomponReaction.none,
        compact: false,
        answers: CompareTakes(
          french: french,
          seconds: take.seconds,
          check: check.result,
          onPlayPompon: playPompon,
          onPlayMine: () => audio.playRecording(take.path),
          onAgain: () {
            audio.stop();
            recorder.clear();
          },
          onDone: onDone,
        ),
      );
    }

    if (exercise case SayItExercise(:final english)) {
      return DrillLayout(
        label: drillLabel(exercise),
        question: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(english, style: AppText.button),
            Text(
              'From memory. You know this one.',
              style: AppText.caption.copyWith(color: AppColors.textMuted),
            ),
          ],
        ),
        compact: false,
        answers: Column(
          children: [
            if (recording)
              LiveWaveform(loudness!)
            else if (hinted.value)
              Wrap(
                spacing: AppSpace.sm,
                children: [
                  WordChip(french.split(RegExp('[ ,]')).first),
                  if (french.contains(' ')) const WordChip('…'),
                ],
              ),
            const SizedBox(height: AppSpace.md),
            MicControls(
              status: recorder.status,
              onMic: toggleMic,
              onSkip: onSkip,
              onHint: hinted.value || recording
                  ? null
                  : () => hinted.value = true,
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ?bubble,
              SizeToSpace(
                min: 120,
                max: 290,
                builder: (height) => _Orb(size: height, listening: recording),
              ),
            ],
          ),
        ),
        BottomPanel(
          child: Column(
            children: [
              PhraseToSay(
                label: drillLabel(exercise),
                french: french,
                help: phraseHelp(
                  french,
                  item,
                  showEnglish: ref.watch(showEnglishProvider),
                ),
                loudness: loudness,
                onListen: playPompon,
              ),
              const SizedBox(height: AppSpace.lg),
              MicControls(
                status: recorder.status,
                onMic: toggleMic,
                onSkip: onSkip,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Pompon, who says the line and whose rings breathe while he listens.
class _Orb extends HookConsumerWidget {
  const _Orb({required this.size, required this.listening});

  final double size;
  final bool listening;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pompon = usePomponController();
    useLipSync(pompon, ref.watch(audioServiceProvider).speaking);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        pompon.state = listening ? PomponState.listening : PomponState.idle;
      });
      return null;
    }, [listening]);
    return PomponOrb(controller: pompon, size: size);
  }
}
