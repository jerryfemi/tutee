import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/icons/app_icons.dart';
import 'package:tutee/core/widgets/app_tab.dart';
import 'package:tutee/core/widgets/app_tab_bar.dart';
import 'package:tutee/core/widgets/pompon/standing_pompon.dart';
import 'package:tutee/core/widgets/pompon/tab_pompon.dart';
import 'package:tutee/data/models/models.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  Finder tab(String label) =>
      find.descendant(of: find.byType(AppTabBar), matching: find.text(label));

  testWidgets('each tab opens its screen', (tester) async {
    final router = await openApp(tester);
    for (final (label, path) in [
      ('Road', '/road'),
      ('Practice', '/practice'),
      ('Me', '/me'),
      ('Home', '/'),
    ]) {
      await tapOn(tester, tab(label));
      expect(router.location, path);
    }
  });

  testWidgets('Pompon is in every tab but Me, where he dives away', (
    tester,
  ) async {
    await openApp(
      tester,
      progress: const UserProgress(completedLessonIds: {'a1-u01-l1'}),
    );
    for (final label in ['Road', 'Practice', 'Home']) {
      await tapOn(tester, tab(label));
      expect(find.byType(TabPompon), findsOneWidget, reason: label);
    }
    await tapOn(tester, tab('Me'));
    await tester.pump(AppMotion.run * 2);
    expect(find.byType(StandingPompon), findsNothing);
    await tapOn(tester, tab('Home'));
    expect(find.byType(TabPompon), findsOneWidget);
  });

  testWidgets('says how many words wait, and which tab is open', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await openApp(tester, cards: waitingCards());
    expect(tab('9'), findsOneWidget);
    expect(
      tester.getSemantics(tab('Practice')),
      isSemantics(value: '9 words to review', isSelected: false),
    );
    expect(tester.getSemantics(tab('Home')), isSemantics(isSelected: true));

    // Inside the tab the number is no news.
    await tapOn(tester, tab('Practice'));
    expect(tab('9'), findsNothing);
    semantics.dispose();
  });

  testWidgets('the number pops away when no word waits', (tester) async {
    Widget icon(int count) => MaterialApp(
      home: TabIcon(
        AppTab(AppIcons.cards, 'Practice', count: count),
        on: false,
        duration: AppMotion.tabSlide,
      ),
    );
    await tester.pumpWidget(icon(4));
    await tester.pumpWidget(icon(0));
    await tester.pump(AppMotion.tabSlide ~/ 4);
    expect(find.text('4'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('4'), findsNothing);
  });

  testWidgets('a lesson covers the bar', (tester) async {
    await openApp(tester);
    await tap(tester, 'Start lesson 1');
    expect(find.byType(AppTabBar), findsNothing);
  });

  testWidgets('the end of a long page clears the bar', (tester) async {
    await openApp(
      tester,
      size: const Size(320, 568),
      textScale: 2,
      progress: const UserProgress(completedLessonIds: {'a1-u01-l1'}),
    );
    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -3000),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      tester.getBottomLeft(find.text('Finish a lesson')).dy,
      lessThan(tester.getTopLeft(find.byType(AppTabBar)).dy),
    );
  });
}
