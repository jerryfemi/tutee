import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';

Lesson _lesson(List<String> ids) => Lesson(
      id: 'l1',
      title: 'Test',
      items: const [],
      exercises: [
        for (final id in ids) Exercise.dictation(id: id, answer: id),
      ],
    );

void main() {
  final lesson = _lesson(['a', 'b', 'c']);
  String? nextId(LessonRun run, [Lesson? l]) => run.next(l ?? lesson)?.id;

  test('missed exercises come back at the end, until they are right', () {
    var run = const LessonRun();
    final seen = <String>[];
    // a is missed twice and b once; everything else is right.
    final misses = {'a': 2, 'b': 1};
    while (!run.isFinished(lesson)) {
      final id = nextId(run)!;
      seen.add(id);
      final left = misses[id] ?? 0;
      misses[id] = left - 1;
      run = run.answer(
          id, left > 0 ? AnswerGrade.tryAgain : AnswerGrade.correct);
    }
    expect(seen, ['a', 'b', 'c', 'a', 'b', 'a']);
    expect(run.missedIds, isEmpty);
    expect(run.progress(lesson), 1);
  });

  test('a missed accent counts as right', () {
    final run = const LessonRun().answer('a', AnswerGrade.missedAccent);
    expect(run.doneIds, {'a'});
    expect(nextId(run), 'b');
  });

  test('a miss does not move progress', () {
    var run = const LessonRun().answer('a', AnswerGrade.correct);
    expect(run.progress(lesson), closeTo(1 / 3, 0.001));
    run = run.answer('b', AnswerGrade.tryAgain);
    expect(run.progress(lesson), closeTo(1 / 3, 0.001));
  });

  test('survives saving, and a lesson edited halfway', () {
    final progress = UserProgress(lessonRuns: {
      'l1': const LessonRun()
          .answer('a', AnswerGrade.correct)
          .answer('b', AnswerGrade.tryAgain),
    });
    final loaded = UserProgress.fromJson(
        jsonDecode(jsonEncode(progress.toJson())) as Json);
    expect(loaded, progress);

    // b was removed from the lesson and d was added.
    final edited = _lesson(['a', 'c', 'd']);
    var run = loaded.lessonRuns['l1']!;
    expect(nextId(run, edited), 'c');
    run = run
        .answer('c', AnswerGrade.correct)
        .answer('d', AnswerGrade.correct);
    expect(run.isFinished(edited), isTrue);
  });

  test('progress saved before lesson runs existed still loads', () {
    final old = UserProgress.fromJson({
      'completedLessonIds': ['x'],
    });
    expect(old.completedLessonIds, {'x'});
    expect(old.lessonRuns, isEmpty);
  });

  test('finishing a lesson marks it done and forgets the run', () {
    final done = const UserProgress(lessonRuns: {'l1': LessonRun()})
        .finishLesson('l1', const LessonRun(), now: DateTime(2026, 1, 1));
    expect(done.completedLessonIds, {'l1'});
    expect(done.lessonRuns, isEmpty);
  });
}
