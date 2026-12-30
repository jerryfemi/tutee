import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/widgets/motion/flight.dart';
import 'package:tutee/core/widgets/motion/flight_area.dart';
import 'package:tutee/domain/today_plan.dart';
import 'package:tutee/features/home/plan_row.dart';
import 'package:tutee/features/streak/streak_pill.dart';

void main() {
  Future<void> show(
    WidgetTester tester,
    int days, {
    bool done = false,
    bool still = false,
    bool covered = false,
  }) => tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: child!,
      ),
      home: TickerMode(
        enabled: !covered,
        child: Scaffold(
          body: FlightArea(
            child: Column(
              children: [
                StreakPill(days: days, onPressed: () {}),
                const SizedBox(height: 200),
                PlanRow(
                  PlanStep(PlanTask.lesson, done: done, count: days),
                  day: DateTime(2026),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  final flame = find.byType(Flight);

  testWidgets('the flame flies in, and then the number goes up', (
    tester,
  ) async {
    await show(tester, 3);
    expect(flame, findsNothing);

    await show(tester, 4, done: true);
    await tester.pump();
    expect(find.text('3'), findsOneWidget);
    // The next step comes a moment later, not at once.
    await tester.pump(AppMotion.flameWait + const Duration(milliseconds: 50));
    expect(flame, findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(flame, findsNothing);
    expect(find.text('4'), findsOneWidget);
  });

  testWidgets('it waits while another page covers Home', (tester) async {
    await show(tester, 3);
    await show(tester, 4, done: true, covered: true);
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('3'), findsOneWidget);

    await show(tester, 4, done: true);
    await tester.pumpAndSettle();
    expect(find.text('4'), findsOneWidget);
  });

  testWidgets(
    'a streak that ends goes back without a show, and can grow again',
    (tester) async {
      await show(tester, 5);
      await show(tester, 0);
      expect(find.text('0'), findsOneWidget);
      expect(tester.hasRunningAnimations, isFalse);

      await show(tester, 1, done: true);
      await tester.pump();
      expect(find.text('0'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);
    },
  );

  testWidgets('with reduce motion on, the new number is simply there', (
    tester,
  ) async {
    await show(tester, 3, still: true);
    await show(tester, 4, done: true, still: true);
    expect(find.text('4'), findsOneWidget);
    expect(flame, findsNothing);
  });
}
