import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import 'bubble_place.dart';
import 'tour.dart';
import 'tour_arrow.dart';
import 'tour_bubble.dart';

/// What the tour points at, for which step, and where it is.
typedef _Found = ({TourStep step, BubbleSide side, Rect rect});

/// Dims the page and points at one thing: a tab, or the lesson to start with.
class TourLayer extends HookWidget {
  const TourLayer({
    super.key,
    required this.step,
    required this.target,
    required this.side,
    this.lit,
    required this.onNext,
    required this.onSkip,
  });

  final TourStep step;

  /// On what to point at.
  final GlobalKey target;
  final BubbleSide side;

  /// A bright copy of the target, laid over the dimmed one. It is the only
  /// thing on the page that can be tapped, so the rest stays out of reach.
  final Widget? lit;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  /// The room the bubble likes to have under the lesson card.
  static const _bubbleRoom = 240.0;

  @override
  Widget build(BuildContext context) {
    // One frame behind [step], so a bubble never stands at another one's place.
    final found = useState<_Found?>(null);
    final padding = MediaQuery.paddingOf(context);
    final textScaler = MediaQuery.textScalerOf(context);

    // Where the target is, is only known once everything has its place.
    void find() {
      if (!context.mounted) return;
      final targetContext = target.currentContext;
      // The course didn't load, so there is nothing to point at.
      if (targetContext == null) return onSkip();
      final layer = context.findRenderObject()! as RenderBox;
      final box = targetContext.findRenderObject()! as RenderBox;
      Rect place() =>
          layer.globalToLocal(box.localToGlobal(Offset.zero)) & box.size;

      if (side == BubbleSide.below) {
        // Large text can push the top of the card off the screen. Its button is
        // at the bottom, so that stays.
        final height = layer.size.height - padding.vertical;
        final wanted = min(textScaler.scale(_bubbleRoom), height / 2);
        final missing =
            wanted - (layer.size.height - padding.bottom - place().bottom);
        if (missing > 0) {
          final page = Scrollable.of(targetContext).position;
          page.jumpTo(min(page.pixels + missing, page.maxScrollExtent));
        }
      } else {
        // The sidebar scrolls on a phone held sideways.
        Scrollable.ensureVisible(targetContext, alignment: 0.5);
      }
      found.value = (step: step, side: side, rect: place());
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => find());
      return null;
    }, [step, side, MediaQuery.sizeOf(context), padding, textScaler]);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) onSkip();
      },
      child: Stack(
        children: [
          const ModalBarrier(dismissible: false, color: AppColors.scrim),
          if (found.value case final found?) ..._pointAt(found, padding),
        ],
      ),
    );
  }

  List<Widget> _pointAt(_Found found, EdgeInsets padding) {
    final (:step, :side, :rect) = found;
    final place = BubblePlace(target: rect, side: side, padding: padding);
    return [
      Positioned.fill(
        child: CustomSingleChildLayout(
          delegate: place,
          child: TourBubble(step: step, onNext: onNext, onSkip: onSkip),
        ),
      ),
      Positioned(
        left: place.arrow.dx,
        top: place.arrow.dy,
        child: switch (side) {
          BubbleSide.above => const TourArrow.down(),
          BubbleSide.right => const TourArrow.left(),
          BubbleSide.below => const TourArrow.up(),
        },
      ),
      if (lit case final lit? when step == this.step)
        Positioned.fromRect(rect: rect, child: lit),
    ];
  }
}
