import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../data/models/models.dart';
import '../../../domain/drills/match_round.dart';

/// Two columns to pair up. Either side can be tapped first; a pair that
/// doesn't fit shows for a moment, then both are free again.
class MatchAnswers extends HookWidget {
  const MatchAnswers({
    super.key,
    required this.exercise,
    required this.onAnswer,
  });

  final MatchExercise exercise;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final round = useState(
      useMemoized(() => MatchRound.start(exercise, Random())),
    );
    final left = useState<String?>(null);
    final right = useState<String?>(null);
    final missed = useState(false);

    void clear() {
      left.value = null;
      right.value = null;
      missed.value = false;
    }

    useEffect(() {
      if (!missed.value) return null;
      final timer = Timer(AppMotion.missedPair, clear);
      return timer.cancel;
    }, [missed.value]);

    void tap({String? l, String? r}) {
      if (missed.value) clear();
      left.value = l ?? left.value;
      right.value = r ?? right.value;
      if ((left.value, right.value) case (final a?, final b?)) {
        round.value = round.value.pick(a, b);
        if (!round.value.isPair(a, b)) {
          missed.value = true;
          return;
        }
        clear();
        if (round.value.isDone) onAnswer(round.value.grade);
      }
    }

    Widget tile(
      String text, {
      required bool found,
      required bool chosen,
      required VoidCallback onPressed,
    }) => Expanded(
      child: OptionTile(
        text,
        dense: true,
        state: found
            ? OptionTileState.matched
            : !chosen
            ? OptionTileState.idle
            : missed.value
            ? OptionTileState.retry
            : OptionTileState.selected,
        onPressed: found ? null : onPressed,
      ),
    );

    return Column(
      children: [
        for (final (i, l) in round.value.lefts.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpace.sm),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                tile(
                  l,
                  found: round.value.isLeftFound(l),
                  chosen: left.value == l,
                  onPressed: () => tap(l: l),
                ),
                const SizedBox(width: AppSpace.md),
                if (round.value.rights[i] case final r)
                  tile(
                    r,
                    found: round.value.isRightFound(r),
                    chosen: right.value == r,
                    onPressed: () => tap(r: r),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
