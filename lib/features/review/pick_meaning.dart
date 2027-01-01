import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/option_tile.dart';
import '../../core/widgets/speaker_button.dart';

/// The second half of a review card: which of these does the word mean?
class PickMeaning extends StatelessWidget {
  const PickMeaning({
    super.key,
    required this.sound,
    required this.choices,
    required this.onPick,
  });

  final FrenchSound sound;
  final List<String> choices;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: ListenButton(sound)),
        for (final choice in choices) ...[
          const SizedBox(height: AppSpace.md),
          OptionTile(choice, onPressed: () => onPick(choice)),
        ],
      ],
    );
  }
}
