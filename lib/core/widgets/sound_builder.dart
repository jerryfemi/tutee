import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../services/sound.dart';

/// Builds a button for [sound], again whenever it starts or ends. Every play
/// button goes through this, so none can miss that its sound is playing.
class SoundBuilder extends HookConsumerWidget {
  const SoundBuilder(this.sound, {super.key, required this.builder});

  final Sound sound;

  /// `toggle` plays the sound, or stops it while it plays.
  final Widget Function(bool playing, VoidCallback toggle) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(audioServiceProvider);
    final playing = useListenableSelector(
      audio.playing,
      () => audio.playing.value == sound,
    );
    return builder(playing, () => playing ? audio.stop() : audio.play(sound));
  }
}
