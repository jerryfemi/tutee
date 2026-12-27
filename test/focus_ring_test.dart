import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/focus_ring.dart';
import 'package:tutee/core/widgets/squishy_button.dart';

void main() {
  final ring = find.byWidgetPredicate(
    (w) => w is CustomPaint && w.foregroundPainter is FocusRingPainter,
  );

  Future<void> show(WidgetTester tester, List<Widget> children) =>
      tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: Column(children: children)),
        ),
      );

  testWidgets('Tab moves the ring, Enter and Space press', (tester) async {
    final pressed = <String>[];
    await show(tester, [
      SquishyButton(label: 'One', onPressed: () => pressed.add('One')),
      const SquishyButton(label: 'Off', onPressed: null),
      SquishyButton(label: 'Two', onPressed: () => pressed.add('Two')),
    ]);
    expect(ring, findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(ring, findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(pressed, ['One']);

    // The disabled button is skipped.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(ring, findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(pressed, ['One', 'Two']);
  });

  testWidgets('touch presses the button without a ring', (tester) async {
    var presses = 0;
    await show(tester, [
      SquishyButton(label: 'One', onPressed: () => presses++),
    ]);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(ring, findsOneWidget);

    await tester.tap(find.text('One'));
    await tester.pumpAndSettle();
    expect(presses, 1);
    expect(ring, findsNothing);
  });

  testWidgets('the ring takes no space', (tester) async {
    await show(tester, [SquishyButton(label: 'One', onPressed: () {})]);
    final before = tester.getRect(find.byType(SquishyButton));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(tester.getRect(find.byType(SquishyButton)), before);
  });
}
