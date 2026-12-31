import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/motion/flight.dart';
import 'package:tutee/core/widgets/motion/flight_area.dart';
import 'package:tutee/core/widgets/motion/hop.dart';
import 'package:tutee/core/widgets/motion/nudge.dart';

/// Notes where it is painted, which is not where it is laid out while it flies.
class _Seen extends CustomPainter {
  const _Seen(this.at);

  final List<double> at;

  @override
  void paint(Canvas canvas, Size size) => at.add(canvas.getTransform()[13]); // how far down

  @override
  bool shouldRepaint(_Seen old) => false;
}

/// A box that is at the bottom or, once [up], at the top.
class _Board extends HookWidget {
  const _Board({required this.up, required this.seen, this.scrolls = false});

  final ValueNotifier<bool> up;
  final List<double> seen;

  /// The top part paints on its own, as it does beside a wide panel.
  final bool scrolls;

  @override
  Widget build(BuildContext context) {
    final isUp = useValueListenable(up);
    final box = Flight(
      id: 'box',
      child: GestureDetector(
        onTap: () => up.value = !up.value,
        child: CustomPaint(painter: _Seen(seen), size: const Size(40, 40)),
      ),
    );
    final top = SizedBox(height: 100, child: isUp ? box : null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (scrolls) SingleChildScrollView(child: top) else top,
        const SizedBox(height: 300),
        SizedBox(height: 100, child: isUp ? null : box),
      ],
    );
  }
}

void main() {
  Future<void> show(WidgetTester tester, Widget child, {bool still = false}) =>
      tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: still),
            child: child,
          ),
        ),
      );

  for (final scrolls in [false, true]) {
    testWidgets(
      'a word flies to its new place${scrolls ? ' in a part '
                'that paints on its own' : ''}',
      (tester) async {
        final up = ValueNotifier(false);
        final seen = <double>[];
        await show(
          tester,
          FlightArea(
            child: _Board(up: up, seen: seen, scrolls: scrolls),
          ),
        );
        expect(seen.last, 400);

        up.value = true;
        await tester.pump();
        if (!scrolls) {
          expect(seen.last, closeTo(400, 1), reason: 'no jump first');
        }
        await tester.pump();
        await tester.pump(AppMotion.fly ~/ 4);
        expect(seen.last, inExclusiveRange(1, 399));
        // It can be pressed where it is going, without waiting.
        expect(tester.getTopLeft(find.byType(GestureDetector)), Offset.zero);

        await tester.pumpAndSettle();
        expect(seen.last, 0);
      },
    );
  }

  testWidgets('turning back halfway starts from where the word is', (
    tester,
  ) async {
    final up = ValueNotifier(false);
    final seen = <double>[];
    await show(
      tester,
      FlightArea(
        child: _Board(up: up, seen: seen),
      ),
    );
    up.value = true;
    await tester.pump();
    await tester.pump();
    await tester.pump(AppMotion.fly ~/ 4);
    final halfway = seen.last;

    up.value = false;
    await tester.pump();
    // Its middle is the same. In the air it is a little bigger.
    expect(seen.last, closeTo(halfway, 4));
    await tester.pumpAndSettle();
    expect(seen.last, 400);
  });

  testWidgets('a word can leave in the middle of its flight', (tester) async {
    final up = ValueNotifier(false);
    await show(
      tester,
      FlightArea(
        child: _Board(up: up, seen: []),
      ),
    );
    up.value = true;
    await tester.pump();
    await tester.pump(AppMotion.fly ~/ 4);
    await show(tester, const SizedBox());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('with reduce motion on, the word is simply there', (
    tester,
  ) async {
    final up = ValueNotifier(false);
    final seen = <double>[];
    await show(
      tester,
      FlightArea(
        child: _Board(up: up, seen: seen),
      ),
      still: true,
    );
    up.value = true;
    await tester.pump();
    expect(seen.last, 0);
    expect(tester.hasRunningAnimations, isFalse);
  });

  group('between tabs', () {
    final seen = [<double>[], <double>[]];
    setUp(() {
      for (final tab in seen) {
        tab.clear();
      }
    });

    /// Two tabs with the same box, at the top and further down in a list.
    Widget tabs(int open) => FlightArea(
      child: Stack(
        fit: StackFit.expand,
        children: [
          for (final (i, down) in [0.0, 300.0].indexed)
            Offstage(
              offstage: i != open,
              child: TickerMode(
                enabled: i == open,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: down),
                      Flight.betweenTabs(
                        id: 'box',
                        child: CustomPaint(
                          painter: _Seen(seen[i]),
                          size: const Size(40, 40),
                        ),
                      ),
                      const SizedBox(height: 2000),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    testWidgets('it runs over each time a tab opens', (tester) async {
      await show(tester, tabs(0));
      for (final (open, from, to) in [(1, 0, 300), (0, 300, 0), (1, 0, 300)]) {
        await show(tester, tabs(open));
        await tester.pump();
        expect(seen[open].last, closeTo(from, 2));
        await tester.pump(AppMotion.run ~/ 5);
        expect(seen[open].last, inExclusiveRange(1, 299));
        await tester.pumpAndSettle();
        expect(seen[open].last, to);
      }
    });

    testWidgets('changing tabs halfway leaves nobody behind', (tester) async {
      await show(tester, tabs(0));
      await show(tester, tabs(1));
      await tester.pump();
      await tester.pump(AppMotion.run ~/ 5);
      await show(tester, tabs(0));
      seen[1].clear();
      await tester.pumpAndSettle();
      expect(seen[1], isEmpty);
      expect(seen[0].last, 0);
    });

    testWidgets('it goes along when the page scrolls', (tester) async {
      await show(tester, tabs(1));
      await tester.pumpAndSettle();
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -100),
      );
      await tester.pump();
      final now = seen[1].last;
      expect(now, lessThan(300));
      expect(
        now,
        tester
            .getTopLeft(
              find.descendant(
                of: find.byType(Flight),
                matching: find.byType(CustomPaint),
              ),
            )
            .dy,
      );
    });
  });

  testWidgets('outside an area nothing flies', (tester) async {
    final up = ValueNotifier(false);
    final seen = <double>[];
    await show(tester, _Board(up: up, seen: seen));
    up.value = true;
    await tester.pump();
    expect(seen.last, 0);
  });

  for (final (name, moving) in <(String, Widget Function(bool, Widget))>[
    ('a hop', (when, child) => Hop(when: when, child: child)),
    ('a nudge', (when, child) => Nudge(when: when, child: child)),
  ]) {
    testWidgets('$name moves once and comes back', (tester) async {
      final box = GlobalKey();
      Widget at(bool when) =>
          Center(child: moving(when, SizedBox.square(key: box, dimension: 40)));
      Offset place() => (box.currentContext!.findRenderObject()! as RenderBox)
          .localToGlobal(Offset.zero);

      await show(tester, at(false));
      final home = place();
      await show(tester, at(true));
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pump(const Duration(milliseconds: 60));
      expect(place(), isNot(home));
      await tester.pumpAndSettle();
      expect(place(), offsetMoreOrLessEquals(home, epsilon: 0.01));

      await show(tester, at(false));
      await show(tester, at(true), still: true);
      expect(tester.hasRunningAnimations, isFalse);
    });
  }
}
