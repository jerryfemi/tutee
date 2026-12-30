import 'package:flutter/widgets.dart';

import '../../../app/theme.dart';
import '../motion/arrive.dart';
import 'pompon.dart';
import 'standing_pompon.dart';

/// A happy Pompon with small things around him, such as the words of a lesson.
/// They come out from behind him, one after the other, and stand on both sides.
class Crowd extends StatelessWidget {
  const Crowd({super.key, required this.height, required this.things});

  final double height;

  /// As many as there is room for. The rest are left out.
  final List<Widget> things;

  /// Room for one of them, one above the other.
  static const _each = 52.0;

  /// He leaves this much of the width to the others.
  static const _around = 0.6;

  @override
  Widget build(BuildContext context) {
    if (things.isEmpty) return _Pompon(height);

    return LayoutBuilder(
      builder: (context, box) {
        final width = box.maxWidth;
        final tall = height.clamp(0.0, width * (1 - _around));
        final rows = (height / _each).floor().clamp(1, 3);
        final shown = things.take(rows * 2).toList();

        Widget side(int first) {
          final own = [
            for (var i = first; i < shown.length; i += 2) (i, shown[i]),
          ];
          final way = first == 0 ? 1 : -1;
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final (row, (i, thing)) in own.indexed)
                Flexible(
                  child: Align(
                    // Not in a straight line.
                    alignment: Alignment(way * (row.isEven ? 0.7 : -0.7), 0),
                    heightFactor: 1,
                    child: Arrive(
                      from: Offset(
                        way * width / 3,
                        height * (0.5 - (row + 0.5) / own.length),
                      ),
                      size: 0.3,
                      order: i + 4, // Pompon first
                      duration: AppMotion.gather,
                      curve: AppMotion.spring,
                      child: FittedBox(fit: BoxFit.scaleDown, child: thing),
                    ),
                  ),
                ),
            ],
          );
        }

        return SizedBox(
          height: height,
          child: Row(
            children: [
              Expanded(child: side(0)),
              Align(
                alignment: Alignment.bottomCenter,
                widthFactor: 1,
                child: _Pompon(tall),
              ),
              Expanded(child: side(1)),
            ],
          ),
        );
      },
    );
  }
}

class _Pompon extends StatelessWidget {
  const _Pompon(this.height);

  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: StandingPompon(height: height, reaction: PomponReaction.happy),
  );
}
