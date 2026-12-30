import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/lesson_time.dart';
import 'package:tutee/domain/course/next_lesson.dart';
import 'package:tutee/domain/streak.dart';
import 'package:tutee/domain/today_plan.dart';

Lesson _lesson(String id, {int exercises = 2}) => Lesson(
  id: id,
  title: id,
  items: const [],
  exercises: [
    for (var i = 0; i < exercises; i++)
      Exercise.dictation(id: '$id-e$i', answer: 'oui'),
  ],
);

Unit _unit(String id, List<Lesson> lessons) => Unit(
  id: id,
  level: CefrLevel.a1,
  number: 1,
  title: id,
  goals: const [],
  lessons: lessons,
);

void main() {
  group('the next lesson', () {
    final units = [
      _unit('u1', [_lesson('a'), _lesson('unwritten', exercises: 0)]),
      _unit('u2', [_lesson('b'), _lesson('c')]),
    ];
    NextLesson? next(UserProgress progress) =>
        NextLesson.find(units, progress);

    test('is the first unfinished one, across units', () {
      expect(next(const UserProgress())!.path, '/unit/u1/lesson/a');
      expect(
        next(const UserProgress(completedLessonIds: {'a'}))!.path,
        '/unit/u2/lesson/b',
      );
      expect(next(const UserProgress(completedLessonIds: {'a', 'b', 'c'})),
          isNull);
    });

    test('knows how far the learner got', () {
      final started = next(
        const UserProgress(
          completedLessonIds: {'a', 'b'},
          lessonRuns: {
            'c': LessonRun(doneIds: {'c-e0'}),
          },
        ),
      )!;
      expect(started.isStarted, isTrue);
      expect(started.progress, 0.5);
      expect(started.name, 'lesson 2');
    });
  });

  test('a lesson of 46 exercises is about 15 minutes, never 0', () {
    expect(_lesson('long', exercises: 46).minutes, 15);
    expect(_lesson('short', exercises: 1).minutes, 1);
  });

  group("today's plan", () {
    final now = DateTime(2026, 3, 11, 9); // a Wednesday
    const card = VocabCard(
      id: 'x',
      deck: Deck.lesson,
      french: 'oui',
      english: 'yes',
    );
    List<PlanStep> plan(UserProgress progress, [List<VocabCard> cards = const []]) =>
        todayPlan(progress: progress, cards: cards, now: now);

    test('starts with a first word and a streak', () {
      expect(plan(const UserProgress()).map((s) => s.task), [
        PlanTask.firstWord,
        PlanTask.startStreak,
      ]);
    });

    test('then counts the words due, and the streak to keep', () {
      final steps = plan(
        UserProgress(
          completedLessonIds: const {'a'},
          streakDays: 3,
          lastStudyDate: DateTime(2026, 3, 10),
        ),
        [
          card,
          card.copyWith(srs: SrsState(due: DateTime(2026, 3, 12))),
        ],
      );
      expect(steps.map((s) => (s.task, s.done, s.count)), [
        (PlanTask.review, false, 1),
        (PlanTask.lesson, false, 3),
      ]);
    });

    test('ticks a lesson finished today', () {
      final steps = plan(
        UserProgress(
          completedLessonIds: const {'a'},
          streakDays: 1,
          lastStudyDate: now,
        ),
      );
      expect(steps.single.done, isTrue);
    });
  });

  test('the week runs from Monday', () {
    final wednesday = DateTime(2026, 3, 11);
    final progress = UserProgress(
      streakDays: 2,
      lastStudyDate: DateTime(2026, 3, 10),
    );
    expect(studyWeek(progress, wednesday),
        [true, true, false, false, false, false, false]);
  });
}
