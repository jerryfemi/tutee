import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/lesson/drill_text.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  const lesson1 = '/unit/a1-u01/lesson/a1-u01-l1';

  testWidgets('says what a lesson is about, then starts it', (tester) async {
    await openApp(tester, location: lesson1);
    expect(find.text('Lesson 1 of 5'), findsOneWidget);
    expect(find.text('15 min'), findsOneWidget);
    expect(find.text('9 new words'), findsOneWidget);
    expect(find.text('You speak'), findsOneWidget);
    await tap(tester, 'Start lesson');
    expect(find.byTooltip('Leave the lesson'), findsOneWidget);
  });

  testWidgets('its words can be looked up', (tester) async {
    await openApp(tester, location: lesson1);
    await tap(tester, '+6');
    expect(find.text('+6'), findsNothing);
    await tap(tester, 'Bonjour');
    expect(find.text('Hello / Good morning'), findsOneWidget);
    expect(find.text('bon-ZHOOR'), findsOneWidget);
    await tap(tester, 'Close');
    expect(find.text('Start lesson'), findsOneWidget);
  });

  testWidgets('a lesson that was started goes on without it', (tester) async {
    await openApp(
      tester,
      location: lesson1,
      progress: const UserProgress(
        lessonRuns: {
          'a1-u01-l1': LessonRun(doneIds: {'a1-u01-l1-e1'}),
        },
      ),
    );
    expect(find.text('Start lesson'), findsNothing);
    expect(find.byTooltip('Leave the lesson'), findsOneWidget);
  });

  testWidgets('large text on a small phone still fits', (tester) async {
    await openApp(
      tester,
      location: lesson1,
      size: const Size(320, 568),
      textScale: 2,
    );
    await tap(tester, 'Bonjour');
    expect(tester.takeException(), isNull);
  });

  group('a hint', () {
    String? pick(String answer, [List<String> options = const []]) => drillHint(
      MultipleChoiceExercise(
        id: 'x',
        prompt: '',
        options: [answer, ...options],
        answer: answer,
      ),
    );

    test('is the start of a word, or the first word', () {
      expect(pick('Bonsoir'), 'Bons');
      expect(pick('Merci'), 'Mer');
      expect(pick('Bonjour, madame.'), 'Bonjour');
    });

    test('never fits another option', () {
      expect(pick('Bonne nuit', ['Bonne journée']), 'Bonne n');
    });

    test('never gives the whole answer away', () {
      expect(pick('7', ['5', '8']), isNull);
      expect(pick('é', ['è', 'ê']), isNull);
    });

    test('is not for speaking, which has its own', () {
      expect(
        drillHint(const SayItExercise(id: 'x', english: 'Hi', answer: 'Salut')),
        isNull,
      );
    });
  });

  testWidgets('a hint opens from the top of a drill', (tester) async {
    // Everything before the first drill with a hint is done.
    final unit = await fileContent().loadUnit('a1-u01');
    final lesson = unit.lessons.first;
    final first = lesson.exercises.indexWhere((e) => drillHint(e) != null, 1);
    await openApp(
      tester,
      location: lesson1,
      progress: UserProgress(
        lessonRuns: {
          lesson.id: LessonRun(
            doneIds: {for (final e in lesson.exercises.take(first)) e.id},
          ),
        },
      ),
    );
    await tapOn(tester, find.byTooltip('Get a hint'));
    expect(
      find.text('${drillHint(lesson.exercises[first])}…'),
      findsOneWidget,
    );
    await tap(tester, 'Back to the question');
    expect(find.text('A little help'), findsNothing);
  });
}
