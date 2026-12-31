import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/practice_providers.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/status_view.dart';
import '../../domain/practice/practice_theme.dart';
import 'practice_player.dart';

/// Loads what the learner can practise, then plays [theme]. Playing it again
/// starts over with other drills.
class PracticeSessionScreen extends HookConsumerWidget {
  const PracticeSessionScreen({super.key, required this.theme, this.topic});

  final PracticeTheme theme;
  final String? topic;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final round = useState(0);
    // Closing the last mistake empties the list: the end screen stays.
    final started = useRef(false);
    void leave() => context.canPop() ? context.pop() : context.go('/practice');

    return Scaffold(
      body: AsyncView(
        value: ref.watch(practiceBookProvider),
        onRetry: () => reloadCourse(ref),
        builder: (book) {
          final open = topic == null
              ? book.isOpen(theme)
              : book.topics.any((t) => t.name == topic);
          // Opened by its address, before anything opened it.
          if (!open && !started.value) {
            return StatusView.empty(
              french: 'Bientôt !',
              message: 'There is nothing to practice here yet.',
              actionLabel: 'Back to practice',
              onAction: leave,
            );
          }
          started.value = true;
          return PracticePlayer(
            key: ValueKey(round.value),
            book: book,
            theme: theme,
            topic: topic,
            onLeave: leave,
            onAgain: () => round.value++,
          );
        },
      ),
    );
  }
}
