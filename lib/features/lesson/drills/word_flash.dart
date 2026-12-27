import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/widgets/bottom_panel.dart';
import '../../../core/widgets/text_link.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/speed_round.dart';
import '../use_countdown.dart';
import 'word_flash_ring.dart';
import 'word_flash_sheets.dart';

/// Words flash up in a ring that runs out; tap the meaning in time. Belongs on
/// [AppColors.primary].
///
/// It waits for Start, so nobody loses the first word to a surprise. The timer
/// can be turned off, and that choice is remembered.
class WordFlash extends HookConsumerWidget {
  const WordFlash({super.key, required this.exercise, required this.onAnswer});

  final SpeedRoundExercise exercise;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final started = useState(false);
    final round = useState(
      useMemoized(() => SpeedRound.start(exercise, Random())),
    );
    // The word just answered, while its result shows. No pick means the time
    // ran out. The ring stays where it stopped.
    final result = useState<WordFlashResult?>(null);

    final untimed = ref.watch(
      progressProvider.select((p) => p.value?.untimedWordFlash ?? false),
    );
    // A countdown can't be beaten while a screen reader reads the options.
    final needsTime = MediaQuery.accessibleNavigationOf(context);

    // Under the "Leave?" sheet or in another app, the word waits. It gets its
    // full time again afterwards.
    final lifecycle = useAppLifecycleState();
    final here =
        (ModalRoute.isCurrentOf(context) ?? true) &&
        (lifecycle == null || lifecycle == AppLifecycleState.resumed);

    late final Animation<double> countdown;
    void answer(String? pick) {
      final word = round.value.current;
      if (word == null || result.value != null) return;
      round.value = round.value.answer(pick);
      result.value = (word: word, pick: pick, timeLeft: countdown.value);
    }

    useEffect(() {
      final shown = result.value;
      if (shown == null) return null;
      final right = exercise.pairs[shown.word.french] == shown.pick;
      final timer = Timer(
        right ? AppMotion.flashRight : AppMotion.flashMiss,
        () {
          result.value = null;
          if (round.value.isDone) onAnswer(round.value.grade);
        },
      );
      return timer.cancel;
    }, [result.value]);

    final word = result.value?.word ?? round.value.current;
    final running = started.value && result.value == null && word != null;
    countdown = useCountdown(
      limit: running && here && !untimed && !needsTime
          ? Duration(seconds: exercise.secondsPerWord)
          : null,
      round: round.value.position,
      onEnd: () => answer(null),
    );

    final total = round.value.words.length;
    final number = round.value.position + (result.value == null ? 1 : 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.phoneGutter),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (word != null && round.value.streak >= 2)
                Flexible(child: _Streak(round.value.streak))
              else
                const SizedBox.shrink(),
              if (word != null && !needsTime)
                Flexible(
                  child: TextLink(
                    untimed ? 'Use the timer' : 'No timer',
                    icon: AppIcons.clock,
                    color: AppColors.onPrimary,
                    onPressed: () => ref
                        .read(progressProvider.notifier)
                        .setUntimedWordFlash(!untimed),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(AppSpace.phoneGutter),
            child: Center(
              child: WordFlashRing(
                countdown: switch (result.value) {
                  null => countdown,
                  final shown => AlwaysStoppedAnimation(shown.timeLeft),
                },
                title: word == null
                    ? '${round.value.right} / $total'
                    : started.value
                    ? word.french
                    : 'Prêt ?',
                caption: word == null
                    ? 'right'
                    : started.value
                    ? '$number of $total'
                    : 'Ready?',
              ),
            ),
          ),
        ),
        BottomPanel(
          child: word == null
              ? WordFlashSummary(round.value)
              : started.value
              ? WordFlashOptions(
                  // New tiles for each word, so colours don't carry over.
                  key: ValueKey(word),
                  word: word,
                  answer: exercise.pairs[word.french]!,
                  result: result.value,
                  onPick: answer,
                )
              : WordFlashStart(
                  seconds: untimed || needsTime
                      ? null
                      : exercise.secondsPerWord,
                  onStart: () => started.value = true,
                ),
        ),
      ],
    );
  }
}

class _Streak extends StatelessWidget {
  const _Streak(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppIcon(AppIcons.streak, size: 26, color: AppColors.onPrimary),
        const SizedBox(width: AppSpace.xs),
        Flexible(
          child: Text(
            '$count in a row',
            style: AppText.buttonPhone.copyWith(color: AppColors.onPrimary),
          ),
        ),
      ],
    );
  }
}
