import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../icons/app_icons.dart';

/// The speaker icon next to every French word or sentence.
class SpeakerButton extends ConsumerWidget {
  const SpeakerButton({super.key, required this.french, this.assetPath});

  final String french;
  final String? assetPath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      tooltip: 'Listen',
      icon: const AppIcon(AppIcons.listen),
      onPressed: () => ref
          .read(audioServiceProvider)
          .play(french: french, assetPath: assetPath),
    );
  }
}
