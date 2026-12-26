import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';

/// The speaker icon next to every French word or sentence.
class SpeakerButton extends ConsumerWidget {
  const SpeakerButton({super.key, required this.french, this.assetPath});

  final String french;
  final String? assetPath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      tooltip: 'Listen',
      icon: const Icon(Icons.volume_up_rounded),
      onPressed: () => ref
          .read(audioServiceProvider)
          .play(french: french, assetPath: assetPath),
    );
  }
}
