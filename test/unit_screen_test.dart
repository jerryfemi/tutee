import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  testWidgets('opened by its address, Back goes Home', (tester) async {
    final router = await openApp(tester, location: '/unit/a1-u01');
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(router.location, '/');
  });

  const lesson1Done = UserProgress(completedLessonIds: {'a1-u01-l1'});

  testWidgets('one lesson is open, and a finished one can be replayed', (
    tester,
  ) async {
    final router = await openApp(
      tester,
      location: '/unit/a1-u01',
      progress: lesson1Done,
    );
    expect(find.text('1 of 4 lessons'), findsOneWidget);
    expect(find.text('Lesson 2 · Now'), findsOneWidget);
    await tap(tester, 'Hello and goodbye');
    expect(router.location, '/unit/a1-u01/lesson/a1-u01-l1');
  });

  testWidgets('a locked lesson says which one comes first', (tester) async {
    final router = await openApp(
      tester,
      location: '/unit/a1-u01',
      progress: lesson1Done,
    );
    await tap(tester, 'How are you?');
    expect(find.text('Not yet, but soon'), findsOneWidget);
    await tap(tester, 'Go to lesson 2');
    expect(router.location, '/unit/a1-u01/lesson/a1-u01-l2');
  });
}
