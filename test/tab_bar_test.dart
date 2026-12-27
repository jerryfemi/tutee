import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/widgets/app_tab_bar.dart';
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
