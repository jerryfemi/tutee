import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../streak/streak_screen.dart';
import 'lesson_complete.dart';
import 'lesson_result.dart';

/// Lesson complete, then the streak on the first lesson of the day, then
/// wherever the learner chose to go.
class LessonFinished extends HookWidget {
  const LessonFinished({
    super.key,
    required this.result,
    required this.onNext,
    required this.onDone,
  });

  final LessonResult result;
  final VoidCallback? onNext;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final goOn = useState<VoidCallback?>(null);
    final streak = result.streak;

    if ((streak, goOn.value) case (final streak?, final goOn?)) {
      return StreakScreen(streak: streak, onDone: goOn);
    }

    void go(VoidCallback there) =>
        streak == null ? there() : goOn.value = there;

    return LessonComplete(
      result: result,
      onNext: switch (onNext) {
        final onNext? => () => go(onNext),
        null => null,
      },
      onDone: () => go(onDone),
    );
  }
}
