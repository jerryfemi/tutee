import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/practice/practice_book.dart';
import 'package:tutee/domain/practice/practice_theme.dart';
import 'package:tutee/features/lesson/drill_player.dart';
import 'package:tutee/features/lesson/drills/rule_card.dart';
import 'package:tutee/features/lesson/drills/rule_guess.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

void main() {
  final unit = writtenUnit(1);
  final review = unit.lessons.last;
  final rule = review.exercises.first as RuleCardExercise;

  testWidgets('a wrong guess still leads to the rule, without a mark', (
    tester,
  ) async {
    var shown = false;
    await showDrill(
      tester,
      (_) => RuleGuess(exercise: rule, onNext: () => shown = true),
    );
    await tapOn(tester, tile(rule.options.firstWhere((o) => o != rule.answer)));
    expect(find.text('Good guess!'), findsOneWidget);
    expect(stateOf(tester, rule.answer).name, 'correct');
    await tap(tester, 'Show me the rule');
    expect(shown, isTrue);
  });

  testWidgets('the card has every part of the rule, each to be heard', (
    tester,
  ) async {
    var done = false;
    await showDrill(
      tester,
      (_) => RuleCard(exercise: rule, onDone: () => done = true),
    );
    expect(find.text(rule.title), findsOneWidget);
    expect(
      find.byTooltip('Hear the example'),
      findsNWidgets(rule.points.length),
    );
    await tap(tester, 'Got it');
    expect(done, isTrue);
  });

  testWidgets('a drill after the card can show the rule again', (tester) async {
    LessonRun? latest;
    await showDrill(
      tester,
      (_) => DrillPlayer(
        lesson: review,
        saved: LessonRun(doneIds: {rule.id}),
        leaving: (title: 'Leave?', message: 'Sure?'),
        onLeave: () {},
        onAnswered: (run) => latest = run,
        end: (_) => throw StateError('not finished'),
      ),
    );
    await tap(tester, 'See the rule');
    expect(find.text(rule.points.first.rule), findsOneWidget);
    await tap(tester, 'Back to the question');
    expect(find.text(rule.points.first.rule), findsNothing);
    expect(latest, isNull);
  });

  test('the rule card stays out of practice', () {
    final book = PracticeBook(
      units: [unit],
      progress: UserProgress(completedLessonIds: {review.id}),
      cards: const [],
      now: DateTime(2027),
    );
    final drills = book.drillsFor(PracticeTheme.mix).map((d) => d.exercise);
    expect(drills, isNotEmpty);
    expect(drills.whereType<RuleCardExercise>(), isEmpty);
  });
}
