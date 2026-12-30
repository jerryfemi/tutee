import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/motion/arrive.dart';
import 'package:tutee/core/widgets/motion/card_deck.dart';

void main() {
  Future<void> show(WidgetTester tester, Widget child, {bool still = false}) =>
      tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: still),
            child: Center(child: child),
          ),
        ),
      );

  Widget deck(
    int turn, {
    DeckExit exit = DeckExit.left,
    ValueChanged<int>? onTap,
  }) => SizedBox(
    width: 300,
    child: CardDeck(
      turn: turn,
      waiting: 2,
      exit: exit,
      card: GestureDetector(
        onTap: () => onTap?.call(turn),
        child: Container(
          height: turn.isEven ? 200 : 260,
          color: AppColors.surface,
          alignment: Alignment.center,
          child: Text('card $turn'),
        ),
      ),
    ),
  );

  for (final (exit, side) in [
    (DeckExit.left, -1),
    (DeckExit.right, 1),
    (DeckExit.under, -1),
  ]) {
    testWidgets('the old card leaves: ${exit.name}', (tester) async {
      await show(tester, deck(0));
      await tester.pumpAndSettle();
      final home = tester.getCenter(find.text('card 0'));

      await show(tester, deck(1, exit: exit));
      // No jump, although the new card is taller.
      expect(tester.getCenter(find.text('card 0')).dx, closeTo(home.dx, 0.01));
      await tester.pump(AppMotion.deal * 0.4);
      final way = tester.getCenter(find.text('card 0')).dx - home.dx;
      expect(way * side, greaterThan(20));

      await tester.pumpAndSettle();
      expect(find.text('card 0'), findsNothing);
      expect(tester.getCenter(find.text('card 1')).dx, home.dx);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the new card can be used while the old one leaves', (
    tester,
  ) async {
    final tapped = <int>[];
    await show(tester, deck(0, onTap: tapped.add));
    await tester.pumpAndSettle();
    await show(tester, deck(1, onTap: tapped.add));
    await tester.tapAt(tester.getCenter(find.byType(CardDeck)));
    expect(tapped, [1]);
    // Two quick ones leave only the last card behind.
    await tester.pump(AppMotion.deal ~/ 4);
    await show(tester, deck(2));
    await tester.pumpAndSettle();
    expect(find.textContaining('card'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('things arrive in turn, and are there with reduce motion on', (
    tester,
  ) async {
    const two = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Arrive(child: Text('first')),
        Arrive(order: 1, child: Text('second')),
      ],
    );
    double shown(String text) => tester
        .widget<FadeTransition>(
          find
              .ancestor(
                of: find.text(text),
                matching: find.byType(FadeTransition),
              )
              .first,
        )
        .opacity
        .value;

    await show(tester, two);
    await tester.pump();
    await tester.pump(AppMotion.arrive ~/ 3);
    expect(shown('first'), greaterThan(shown('second')));
    await tester.pumpAndSettle();
    expect(shown('second'), 1);

    await show(tester, const SizedBox());
    await show(tester, two, still: true);
    expect(shown('second'), 1);
    expect(tester.hasRunningAnimations, isFalse);

    await show(tester, deck(0), still: true);
    await show(tester, deck(1), still: true);
    expect(find.text('card 0'), findsNothing);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
