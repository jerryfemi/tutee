import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../services/sound.dart';
import 'sound_builder.dart';
import 'squishy_button.dart';
import 'text_link.dart';

/// The quiet speaker icon next to a French word or sentence. A stop icon while
/// it plays.
class SpeakerButton extends StatelessWidget {
  const SpeakerButton(
    this.sound, {
    super.key,
    this.label = 'Listen',
    this.icon = AppIcons.listen,
    this.size = 24,
    this.color,
  });

  final Sound sound;
  final String label;
  final AppIcons icon;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => SoundBuilder(
    sound,
    builder: (playing, toggle) => IconButton(
      tooltip: playing ? 'Stop' : label,
      icon: AppIcon(playing ? AppIcons.stop : icon, size: size, color: color),
      onPressed: toggle,
    ),
  );
}

/// The round squishy button that plays a sound. A stop icon while it plays.
class ListenButton extends StatelessWidget {
  const ListenButton(
    this.sound, {
    super.key,
    this.label = 'Listen',
    this.icon = AppIcons.listen,
    this.variant = SquishyVariant.primary,
    this.size = 56,
  });

  final Sound sound;
  final String label;
  final AppIcons icon;
  final SquishyVariant variant;
  final double size;

  @override
  Widget build(BuildContext context) => SoundBuilder(
    sound,
    builder: (playing, toggle) => SquishyIconButton(
      icon: playing ? AppIcons.stop : icon,
      label: playing ? 'Stop' : label,
      variant: variant,
      size: size,
      onPressed: toggle,
    ),
  );
}

/// A sound behind a line of text, such as "Slower". Says "Stop" while it plays.
class SoundLink extends StatelessWidget {
  const SoundLink(
    this.label, {
    super.key,
    required this.sound,
    required this.icon,
    this.color = AppColors.primaryText,
  });

  final String label;
  final Sound sound;
  final AppIcons icon;
  final Color color;

  @override
  Widget build(BuildContext context) => SoundBuilder(
    sound,
    builder: (playing, toggle) => TextLink(
      playing ? 'Stop' : label,
      icon: playing ? AppIcons.stop : icon,
      color: color,
      onPressed: toggle,
    ),
  );
}
