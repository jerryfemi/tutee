import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/speech_bubble.dart';
import '../../data/models/models.dart';
import '../lesson/drills/speaking/speaking_drill.dart';

/// The learner says "Bonjour" before anything else is asked of them.
class FirstWordStep extends StatelessWidget {
  const FirstWordStep({super.key, required this.onDone, required this.onSkip});

  final VoidCallback onDone;
  final VoidCallback onSkip;

  static const _bonjour = LessonItem(
    id: 'bonjour',
    type: LessonItemType.word,
    french: 'Bonjour',
    english: 'Hello',
    pronunciation: 'bon-ZHOOR',
    audio: 'assets/audio/a1/u01/bonjour.mp3',
  );

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.bg,
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpace.phoneGutter),
        child: SpeakingDrill(
          exercise: RepeatAfterMeExercise(
            id: 'welcome',
            prompt: '',
            answer: _bonjour.french,
            audio: _bonjour.audio,
          ),
          item: _bonjour,
          bubble: Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.phoneGutter),
            child: IntrinsicWidth(
              child: SpeechBubble.line(
                'À toi ! Dis « Bonjour ».',
                'Your turn! Say "Bonjour".',
              ),
            ),
          ),
          onDone: onDone,
          onSkip: onSkip,
        ),
      ),
    );
  }
}
