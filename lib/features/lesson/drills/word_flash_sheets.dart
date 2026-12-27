import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../domain/drills/speed_round.dart';

/// The word just answered. No pick means the time ran out. The ring stays at
/// [timeLeft], from 1 to 0.
typedef WordFlashResult = ({SpeedWord word, String? pick, double timeLeft});

/// Says how it works, so the timer never starts by surprise.
class WordFlashStart extends StatelessWidget {
  const WordFlashStart({
    super.key,
    required this.seconds,
    required this.onStart,
  });

  /// For each word. Null without a timer.
  final int? seconds;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Word flash', style: AppText.heading2),
        Text(
          seconds == null
              ? 'Tap what each word means. Take your time.'
              : 'Tap what each word means before the ring runs out. You have '
                    '$seconds seconds for each.',
          style: AppText.note.copyWith(color: AppColors.textMuted),
        ),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(label: 'Start', icon: AppIcons.play, onPressed: onStart),
      ],
    );
  }
}

/// The meanings to pick from, and how the pick went.
class WordFlashOptions extends StatelessWidget {
  const WordFlashOptions({
    super.key,
    required this.word,
    required this.answer,
    required this.result,
    required this.onPick,
  });

  final SpeedWord word;
  final String answer;
  final WordFlashResult? result;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    OptionTileState stateOf(String option) => switch (result) {
      null => OptionTileState.idle,
      _ when option == answer => OptionTileState.correct,
      (word: _, :final pick, timeLeft: _) when option == pick =>
        OptionTileState.retry,
      _ => OptionTileState.idle,
    };

    return Column(
      children: [
        for (final (i, option) in word.options.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpace.md),
          OptionTile(
            option,
            state: stateOf(option),
            onPressed: result == null ? () => onPick(option) : null,
          ),
        ],
      ],
    );
  }
}

/// How it went, and the words worth another look.
class WordFlashSummary extends StatelessWidget {
  const WordFlashSummary(this.round, {super.key});

  final SpeedRound round;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${round.points} points · best streak ${round.bestStreak}',
          style: AppText.title,
        ),
        if (round.missed.isNotEmpty) ...[
          const SizedBox(height: AppSpace.sm),
          Text('Worth another look', style: AppText.label),
        ],
        for (final french in round.missed) ...[
          const SizedBox(height: AppSpace.xs),
          Text(
            '$french · ${round.pairs[french]}'.withFrenchSpacing,
            style: AppText.note.copyWith(color: AppColors.textMuted),
          ),
        ],
      ],
    );
  }
}
