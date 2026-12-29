import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../data/models/models.dart';
import '../lesson/pause/first_break.dart';
import '../tour/tour.dart';
import '../tour/tour_bubble.dart';

/// The break in the first lesson, and every step of the tour after it.
class TourDemo extends HookWidget {
  const TourDemo({super.key});

  static const _lesson = Lesson(
    id: 'demo',
    title: 'Hello and goodbye',
    exercises: [],
    items: [
      LessonItem(
        id: 'bonjour',
        type: LessonItemType.word,
        french: 'Bonjour',
        english: 'Hello',
      ),
      LessonItem(
        id: 'salut',
        type: LessonItemType.word,
        french: 'Salut',
        english: 'Hi',
      ),
      LessonItem(
        id: 'merci',
        type: LessonItemType.word,
        french: 'Merci',
        english: 'Thank you',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final step = useState(TourStep.home);
    void next() => step.value =
        TourStep.values[(step.value.index + 1) % TourStep.values.length];

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: SizedBox(
            height: 760,
            child: FirstBreak(
              lesson: _lesson,
              run: const LessonRun(),
              onContinue: () {},
              onTour: () => step.value = TourStep.home,
            ),
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        TourBubble(
          step: step.value,
          onNext: next,
          onSkip: next,
          onLesson: next,
        ),
      ],
    );
  }
}
