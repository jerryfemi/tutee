import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';

/// Where a card goes when the next one comes.
enum DeckExit {
  left,
  right,

  /// Back under the pile, because it returns.
  under,
}

/// A pile of cards with one on top. When [turn] changes, the old card is tossed
/// away and the next one steps forward.
///
/// Only the picture moves: the new card can be used straight away. With "reduce
/// motion" on, the cards are simply swapped.
class CardDeck extends HookWidget {
  const CardDeck({
    super.key,
    required this.turn,
    required this.waiting,
    this.exit = DeckExit.left,
    required this.card,
  });

  /// Something new for each card.
  final Object turn;

  /// How many cards come after this one. Two show at most.
  final int waiting;

  /// How the card before this one leaves.
  final DeckExit exit;
  final Widget card;

  /// How far the cards behind reach below the top one.
  static const reach = AppSpace.xxl;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final step = useAnimationController(duration: AppMotion.deal);
    final last = useRef<Widget?>(null);
    final leaving = useRef<Widget?>(null);
    // The card takes its key along when it leaves, so nothing in it restarts.
    final key = useMemoized(GlobalKey.new, [turn]);
    final top = KeyedSubtree(key: key, child: card);

    // Before the first frame of the new card, so it never flashes in place.
    useMemoized(() => leaving.value = still ? null : last.value, [turn]);
    last.value = top;
    useEffect(() {
      still ? step.value = 1 : step.forward(from: 0);
      return null;
    }, [turn]);

    return Padding(
      padding: const EdgeInsets.only(bottom: reach),
      child: AnimatedBuilder(
        animation: step,
        child: top,
        builder: (context, top) {
          final old = step.isCompleted ? null : leaving.value;
          final isUnder = exit == DeckExit.under && step.value > 0.5;
          final way = AppMotion.spring.transform(step.value);
          final gone = old == null
              ? null
              : Positioned.fill(
                  child: _Leaving(exit: exit, step: step, child: old),
                );
          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (var place = 2; place > 0; place--)
                if (waiting >= place)
                  Positioned.fill(
                    child: _Placed(place + 1 - way, child: _Back(place)),
                  ),
              if (isUnder) ?gone,
              _Placed(1 - way, child: top!),
              if (!isUnder) ?gone,
            ],
          );
        },
      ),
    );
  }
}

/// A card [depth] places down the pile: lower, smaller and a little askew.
class _Placed extends StatelessWidget {
  const _Placed(this.depth, {required this.child});

  final double depth;
  final Widget child;

  @override
  Widget build(BuildContext context) => Transform(
    alignment: Alignment.bottomCenter,
    transform: _place,
    child: child,
  );

  Matrix4 get _place {
    final scale = 1 - 0.07 * depth;
    final tilt = depth <= 1 ? 0.03 * depth : 0.03 - 0.06 * (depth - 1);
    return Matrix4.translationValues(0, CardDeck.reach / 2 * depth, 0)
      ..rotateZ(tilt)
      ..scaleByDouble(scale, scale, 1, 1);
  }
}

/// The back of a card that waits.
class _Back extends StatelessWidget {
  const _Back(this.place);

  final int place;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.surface.withValues(alpha: place == 1 ? 0.62 : 0.34),
      borderRadius: BorderRadius.circular(AppRadius.xl),
    ),
  );
}

/// The card that was on top, on its way out.
class _Leaving extends StatelessWidget {
  const _Leaving({required this.exit, required this.step, required this.child});

  final DeckExit exit;
  final Animation<double> step;
  final Widget child;

  static final _tossed = CurveTween(
    curve: const Interval(0, 0.8, curve: Curves.easeIn),
  );
  static const _tilt = 0.28;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      // Its own height, which may differ from the new card's.
      child: OverflowBox(
        minHeight: 0,
        maxHeight: double.infinity,
        child: exit == DeckExit.under ? _tuckedUnder() : _thrown(),
      ),
    ),
  );

  Widget _thrown() {
    final way = _tossed.transform(step.value);
    final side = exit == DeckExit.left ? -1 : 1;
    return _moved(
      sideways: 1.2 * side * way,
      tilt: _tilt * side * way,
      fade: const Interval(0.5, 0.8),
      child: child,
    );
  }

  /// Out to the side, then back in below the others.
  Widget _tuckedUnder() {
    final out = 1 - (2 * step.value - 1).abs();
    final depth = step.value > 0.5 ? 2 * step.value - 1 : 0.0;
    return _moved(
      sideways: -0.62 * out,
      tilt: -_tilt / 2 * out,
      fade: const Interval(0.75, 1),
      child: _Placed(depth, child: child),
    );
  }

  /// [sideways] counts in card widths.
  Widget _moved({
    required double sideways,
    required double tilt,
    required Curve fade,
    required Widget child,
  }) => FractionalTranslation(
    translation: Offset(sideways, 0),
    child: Transform.rotate(
      angle: tilt,
      child: FadeTransition(
        opacity: ReverseAnimation(step.drive(CurveTween(curve: fade))),
        child: child,
      ),
    ),
  );
}
