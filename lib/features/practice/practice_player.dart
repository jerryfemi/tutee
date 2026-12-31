import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/providers.dart';
import '../../data/models/models.dart';
import '../../domain/practice/practice_book.dart';
import '../../domain/practice/practice_theme.dart';
import '../../domain/streak.dart';
import '../lesson/drill_player.dart';
import '../lesson/drill_tag.dart';
import '../streak/streak_screen.dart';
import 'practice_done.dart';
import 'practice_words.dart';

/// One practice, from its first drill to its end screen, then the streak on
/// the first study of the day.
class PracticePlayer extends HookConsumerWidget {
  const PracticePlayer({
    super.key,
    required this.book,
    required this.theme,
    required this.topic,
    required this.onLeave,
    required this.onAgain,
  });

  final PracticeBook book;
  final PracticeTheme theme;

  /// Which words, when [theme] is a topic.
  final String? topic;
  final VoidCallback onLeave;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = topic ?? theme.title;
    // Decided once: answers change the book while the practice goes on.
    final lesson = useMemoized(
      () => Lesson(
        id: 'practice-${theme.name}',
        title: name,
        items: const [],
        exercises: book.session(theme, topic: topic, random: Random()),
      ),
    );
    final isPick = useMemoized(() => theme == book.pick);
    final finished = useRef<LessonRun?>(null);
    final streak = useRef<StreakDay?>(null);
    // Where to go once the streak was celebrated.
    final goOn = useState<VoidCallback?>(null);
    final items = ref.watch(lessonItemsProvider).value ?? const {};

    void save(LessonRun run) {
      final progress = ref.read(progressProvider.notifier);
      if (!run.isFinished(lesson)) {
        unawaited(progress.savePractice(run));
        return;
      }
      final now = DateTime.now();
      final before = ref.read(progressProvider).value ?? const UserProgress();
      finished.value = run;
      streak.value = StreakDay.after(
        before,
        before.finishPractice(run, isPick: isPick, now: now),
        now: now,
      );
      unawaited(progress.finishPractice(run, isPick: isPick, now: now));
    }

    if ((streak.value, goOn.value) case (final streak?, final goOn?)) {
      return StreakScreen(streak: streak, onDone: goOn);
    }
    void go(VoidCallback there) =>
        streak.value == null ? there() : goOn.value = there;

    return DrillPlayer(
      lesson: lesson,
      tag: DrillTag(topic == null ? theme.icon : topicIcon(topic!), name),
      leaving: (
        title: 'Stop practicing?',
        message: 'What you did so far is saved.',
      ),
      onLeave: onLeave,
      onAnswered: save,
      end: (context) {
        final run = finished.value ?? const LessonRun();
        final nothingLeft =
            theme == PracticeTheme.mistakes && book.mistakes == 0;
        return PracticeDone(
          message: theme.praise,
          drills: run.doneIds.difference(run.skippedIds).length,
          minutes: run.minutes,
          score: run.score(lesson),
          missed: {
            for (final exercise in lesson.exercises)
              if (run.everMissedIds.contains(exercise.id))
                mistakeName(exercise, items),
          }.toList(),
          againLabel: 'Practice ${topic?.toLowerCase() ?? theme.object} again',
          onDone: () => go(onLeave),
          onAgain: nothingLeft ? null : () => go(onAgain),
        );
      },
    );
  }
}
