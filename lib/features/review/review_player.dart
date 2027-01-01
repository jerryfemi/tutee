import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/providers.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/motion/card_deck.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/status_view.dart';
import '../../data/models/models.dart';
import '../../domain/srs/due_cards.dart';
import '../../domain/srs/review_session.dart';
import '../../domain/srs/sm2.dart';
import '../../domain/streak.dart';
import '../streak/streak_screen.dart';
import 'grade_buttons.dart';
import 'review_card.dart';
import 'review_done.dart';
import 'review_layout.dart';

/// Goes through the due words one by one: think, look, and say how well it
/// went. Each answer is saved at once, so leaving loses nothing.
class ReviewPlayer extends HookConsumerWidget {
  const ReviewPlayer({
    super.key,
    required this.cards,
    required this.items,
    required this.progress,
    required this.onLeave,
  });

  final List<VocabCard> cards;
  final Map<String, LessonItem> items;
  final UserProgress progress;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Decided once: answers change the cards while the review goes on.
    final session = useState(
      useMemoized(() => ReviewSession(dueCards(cards, DateTime.now()))),
    );
    final open = useState(false);
    final exit = useState(DeckExit.right);
    final turn = useState(0);
    final time = useRef(Duration.zero);
    final timer = useMemoized(() => Stopwatch()..start(), [turn.value]);
    final streak = useRef<StreakDay?>(null);
    final celebrating = useState(false);

    final recordings = ref.watch(recordingsProvider).value;
    // A card saved before its word was recorded has no recording of its own.
    final saved = session.value.current;
    final card = saved?.copyWith(audio: saved.audio ?? recordings?[saved.french]);
    final audio = ref.watch(audioServiceProvider);
    useEffect(() {
      if (card != null) {
        audio.play(Sound.french(card.french, asset: card.audio));
      }
      return audio.stop;
    }, [turn.value]);

    int minutes() => (time.value.inSeconds / 60).round().clamp(1, 999);

    void finish(DateTime now) {
      streak.value = StreakDay.after(
        progress,
        progress.finishReview(minutes: minutes(), now: now),
        now: now,
      );
      unawaited(
        ref
            .read(progressProvider.notifier)
            .finishReview(minutes: minutes(), now: now),
      );
    }

    void answer(ReviewGrade grade) {
      final now = DateTime.now();
      final took = timer.elapsed;
      const most = LessonRun.maxTimePerExercise;
      time.value += took > most ? most : took;
      unawaited(
        ref
            .read(cardsProvider.notifier)
            .updateCard(session.value.graded(grade, now: now)),
      );
      session.value = session.value.answer(grade, now: now);
      exit.value = grade == ReviewGrade.again ? DeckExit.under : DeckExit.right;
      open.value = false;
      turn.value++;
      if (session.value.current == null) finish(now);
    }

    if (session.value.total == 0) {
      return SafeArea(
        child: StatusView.empty(
          french: 'Rien à réviser !',
          message: 'Your words are all fresh. Come back tomorrow.',
          actionLabel: 'Back to practice',
          onAction: onLeave,
        ),
      );
    }
    if ((celebrating.value, streak.value) case (true, final streak?)) {
      return StreakScreen(streak: streak, onDone: onLeave);
    }
    if (card == null) {
      final now = DateTime.now();
      return ReviewDone(
        reviewed: session.value.total,
        remembered: session.value.remembered,
        minutes: minutes(),
        stillDue: dueCards(cards, now).length,
        next: NextReview.of(cards, now),
        onDone: () =>
            streak.value == null ? onLeave() : celebrating.value = true,
      );
    }

    return ReviewLayout(
      progress: session.value.progress,
      onLeave: onLeave,
      card: CardDeck(
        turn: turn.value,
        waiting: session.value.waiting,
        exit: exit.value,
        card: ReviewCard(card: card, item: items[card.id], open: open.value),
      ),
      actions: open.value
          ? GradeButtons(
              daysFor: (grade) => session.value
                  .graded(grade, now: DateTime.now())
                  .srs
                  .intervalDays,
              onGrade: answer,
            )
          : SquishyButton(
              label: 'Show answer',
              onPressed: () => open.value = true,
            ),
    );
  }
}
