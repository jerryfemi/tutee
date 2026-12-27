import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../speech_bubble.dart';
import 'standing_pompon.dart';

/// Pompon beside a short French line of his, and what it means.
class PomponSays extends StatelessWidget {
  const PomponSays(this.french, this.english, {super.key});

  final String french;
  final String english;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const ExcludeSemantics(child: StandingPompon(height: 104)),
        const SizedBox(width: AppSpace.sm),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.xl),
            child: SpeechBubble.line(french, english),
          ),
        ),
      ],
    );
  }
}
