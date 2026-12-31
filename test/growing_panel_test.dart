import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/icons/app_icons.dart';
import 'package:tutee/core/widgets/growing_panel.dart';
import 'package:tutee/core/widgets/squishy_button.dart';

void main() {
  Future<void> show(
    WidgetTester tester, {
    Alignment button = Alignment.topRight,
    bool still = false,
  }) => tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: child!,
      ),
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(AppSpace.phoneGutter),
          child: Align(
            alignment: button,
            child: Builder(
              builder: (context) => SquishyIconButton(
                icon: AppIcons.calendar,
                label: 'Open',
                size: AppSpace.minTouch,
                onPressed: () => showGrowingPanel<void>(
                  context,
                  title: 'Title',
                  note: 'Note',
                  builder: (_) => const SizedBox(height: 300),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  final open = find.byTooltip('Open');
  final close = find.byTooltip('Close');
  final shape = find.byType(ClipRRect);

  RRect clip(WidgetTester tester) =>
      tester.widget<ClipRRect>(shape).clipper!.getClip(tester.getSize(shape));

  testWidgets('it grows out of its button and folds back', (tester) async {
    await show(tester);
    final button = tester.getRect(open);
    await tester.tap(open);
    await tester.pump();
    // It starts as the button, which became the close button.
    expect(
      clip(tester).outerRect.shift(tester.getTopLeft(shape)),
      button.topLeft & const Size.square(AppSpace.minTouch),
    );
    expect(tester.getRect(close), button);

    await tester.pump(AppMotion.open ~/ 2);
    final half = clip(tester).outerRect.size;
    expect(half.width, greaterThan(AppSpace.minTouch));
    expect(half.width, lessThan(tester.getSize(shape).width));

    await tester.pumpAndSettle();
    expect(clip(tester).outerRect.size, tester.getSize(shape));
    await tester.tap(close);
    await tester.pumpAndSettle();
    expect(find.text('Title'), findsNothing);
  });

  testWidgets('a tap beside it and Escape close it', (tester) async {
    await show(tester);
    await tester.tap(open);
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 590));
    await tester.pumpAndSettle();
    expect(find.text('Title'), findsNothing);

    await tester.tap(open);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Title'), findsNothing);
  });

  testWidgets('it stays on the screen, wherever the button is', (tester) async {
    await show(tester, button: Alignment.bottomLeft);
    await tester.tap(open);
    await tester.pumpAndSettle();
    final panel = tester.getRect(shape);
    expect(panel.left, greaterThanOrEqualTo(0));
    expect(panel.bottom, lessThanOrEqualTo(600));
  });

  testWidgets('with reduce motion it only fades', (tester) async {
    await show(tester, still: true);
    await tester.tap(open);
    await tester.pump();
    await tester.pump(AppMotion.open ~/ 2);
    expect(tester.widget<ClipRRect>(shape).clipper, isNull);
    await tester.pumpAndSettle();
    expect(find.text('Title'), findsOneWidget);
  });
}
