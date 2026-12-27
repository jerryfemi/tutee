import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/text_link.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/speed_round.dart';
import '../drill_layout.dart';
import '../use_countdown.dart';

typedef _Result = ({SpeedWord word, String? pick, double timeLeft});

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
    final result = useState<_Result?>(null);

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
              child: _Ring(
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
        LessonSheet(
          child: word == null
              ? _Summary(round.value)
              : started.value
              ? _Options(
                  // New tiles for each word, so colours don't carry over.
                  key: ValueKey(word),
                  word: word,
                  answer: exercise.pairs[word.french]!,
                  result: result.value,
                  onPick: answer,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Word flash', style: AppText.heading2),
                    Text(
                      untimed || needsTime
                          ? 'Tap what each word means. Take your time.'
                          : 'Tap what each word means before the ring runs '
                                'out. You have ${exercise.secondsPerWord} '
                                'seconds for each.',
                      style: AppText.note.copyWith(color: AppColors.textMuted),
                    ),
                    const SizedBox(height: AppSpace.lg),
                    SquishyButton(
                      label: 'Start',
                      icon: AppIcons.play,
                      onPressed: () => started.value = true,
                    ),
                  ],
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

class _Options extends StatelessWidget {
  const _Options({
    super.key,
    required this.word,
    required this.answer,
    required this.result,
    required this.onPick,
  });

  final SpeedWord word;
  final String answer;
  final _Result? result;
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
class _Summary extends StatelessWidget {
  const _Summary(this.round);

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

/// The word inside a ring that empties as the time runs out.
class _Ring extends StatelessWidget {
  const _Ring({
    required this.countdown,
    required this.title,
    required this.caption,
  });

  final Animation<double> countdown;
  final String title;
  final String caption;

  static const _size = 236.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _size,
      child: CustomPaint(
        painter: _RingPainter(countdown),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.xxl),
          child: Semantics(
            container: true,
            liveRegion: true, // each new word is read out
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text.rich(
                      TextSpan(
                        text: title.withFrenchSpacing,
                        locale: const Locale('fr', 'FR'),
                      ),
                      style: AppText.heading1.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                ),
                Text(
                  caption,
                  style: AppText.label.copyWith(color: AppColors.onPrimary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.countdown) : super(repaint: countdown);

  final Animation<double> countdown;

  static const _stroke = 12.0;

  @override
  void paint(Canvas canvas, Size size) {
    final circle = Offset.zero & size;
    canvas.drawOval(circle, Paint()..color = AppColors.primaryEdge);
    canvas.drawArc(
      circle.deflate(_stroke / 2 + AppSpace.xs),
      -pi / 2, // from the top
      2 * pi * countdown.value,
      false,
      Paint()
        ..color = AppColors.onPrimary
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.countdown != countdown;
}
