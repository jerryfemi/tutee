import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/app/theme.dart';
import 'package:tutee/core/text/french_text.dart';
import 'package:tutee/core/widgets/confetti.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/core/widgets/pompon/standing_pompon.dart';
import 'package:tutee/core/widgets/week_row.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/streak.dart';
import 'package:tutee/features/lesson/finish/lesson_complete.dart';
import 'package:tutee/features/lesson/finish/lesson_finished.dart';
import 'package:tutee/features/lesson/finish/lesson_result.dart';
import 'package:tutee/features/streak/streak_screen.dart';

const _lesson = Lesson(id: 'l', title: '', items: [], exercises: []);

StreakDay _streak(StreakKind kind, int days, {int best = 13}) => StreakDay(
  kind: kind,
  days: days,
  best: best,
  week: const [true, true, false, false, false, false, false],
  today: 1,
);

void main() {
  Future<void> show(WidgetTester tester, Widget screen, {bool still = false}) {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still),
          child: child!,
        ),
        home: Scaffold(body: screen),
      ),
    );
  }

  group('finishing', () {
    late List<String> went;
    setUp(() => went = []);

    Widget finished({StreakDay? streak, int? score = 92, bool next = true}) =>
        LessonFinished(
          result: LessonResult(
            lesson: _lesson,
            score: score,
            minutes: 6,
            isNew: true,
            streak: streak,
          ),
          onNext: next ? () => went.add('next') : null,
          onDone: () => went.add('done'),
        );

    testWidgets('the streak comes between, then the chosen way', (
      tester,
    ) async {
      await show(tester, finished(streak: _streak(StreakKind.ordinary, 2)));
      await tester.pumpAndSettle();
      expect(find.text('92%'), findsOneWidget);
      await tester.tap(find.text('Next lesson'));
      await tester.pumpAndSettle();
      expect(went, isEmpty);
      await tester.tap(find.text('Keep going'));
      expect(went, ['next']);
    });

    testWidgets('no streak screen for a second lesson that day', (
      tester,
    ) async {
      await show(tester, finished(score: null));
      expect(find.text('right first time'), findsNothing);
      await tester.tap(find.text('Done for today'));
      expect(went, ['done']);
    });

    testWidgets('the last lesson offers no next one', (tester) async {
      await show(tester, finished(next: false));
      expect(find.text('Next lesson'), findsNothing);
      await tester.tap(find.text('Done for today'));
      expect(went, ['done']);
    });
  });

  group('the words of the lesson', () {
    const words = ['Salut', 'Merci', 'Pardon', 'Ça va ?', 'Enchanté', 'Oui'];

    Widget complete({bool isNew = true}) => LessonComplete(
      result: LessonResult(
        lesson: Lesson(
          id: 'l',
          title: '',
          items: [
            for (final word in words)
              LessonItem(
                id: word,
                type: LessonItemType.word,
                french: word,
                english: 'meaning of $word',
              ),
          ],
          exercises: const [],
        ),
        score: 92,
        minutes: 6,
        isNew: isNew,
        streak: null,
      ),
      onNext: () {},
      onDone: () {},
    );

    testWidgets('gather around Pompon, and the numbers count up', (
      tester,
    ) async {
      await show(tester, complete());
      expect(find.text('0%'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('92%'), findsOneWidget);

      final him = tester.getRect(find.byType(StandingPompon));
      final places = [
        for (final word in words)
          tester.getRect(find.text(word.withFrenchSpacing)),
      ];
      for (final (i, place) in places.indexed) {
        expect(place.overlaps(him), isFalse);
        expect(place.left, greaterThan(0));
        expect(place.right, lessThan(390));
        for (final other in places.skip(i + 1)) {
          expect(place.overlaps(other), isFalse);
        }
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('are there at once with reduce motion on', (tester) async {
      await show(tester, complete(), still: true);
      expect(find.text('92%'), findsOneWidget);
      expect(find.text('Oui'), findsOneWidget);
    });

    testWidgets('stay away when the lesson is played again', (tester) async {
      await show(tester, complete(isNew: false));
      await tester.pumpAndSettle();
      expect(find.text('Salut'), findsNothing);
    });
  });

  group('streak screen', () {
    Pompon pompon(WidgetTester tester) => tester.widget(find.byType(Pompon));
    List<bool> ticks(WidgetTester tester) =>
        tester.widget<WeekRow>(find.byType(WeekRow)).studied;

    testWidgets('counts up by one, then ticks today', (tester) async {
      await show(
        tester,
        StreakScreen(streak: _streak(StreakKind.ordinary, 4), onDone: () {}),
      );
      expect(find.text('3'), findsOneWidget);
      expect(ticks(tester).take(2), [true, false]);
      await tester.pump(AppMotion.streakCount);
      expect(find.text('4'), findsOneWidget);
      await tester.pump(AppMotion.streakTick);
      expect(ticks(tester).take(2), [true, true]);
      expect(pompon(tester).reaction, PomponReaction.happy);
      expect(find.byType(Confetti), findsNothing);
      expect(
        find.bySemanticsLabel('4 jours de suite ! 4 days in a row'),
        findsOneWidget,
      );
      await tester.pumpAndSettle();
    });

    testWidgets('a milestone has confetti, and a week its own words', (
      tester,
    ) async {
      await show(
        tester,
        StreakScreen(streak: _streak(StreakKind.milestone, 7), onDone: () {}),
      );
      expect(find.byType(Confetti), findsOneWidget);
      expect(
        find.text('Une semaine entière !'.withFrenchSpacing),
        findsOneWidget,
      );
      await tester.pumpAndSettle();
    });

    testWidgets('after a break he waves, and nothing says "missed"', (
      tester,
    ) async {
      await show(
        tester,
        StreakScreen(streak: _streak(StreakKind.welcomeBack, 1), onDone: () {}),
      );
      expect(find.text('1'), findsOneWidget);
      expect(pompon(tester).reaction, PomponReaction.wave);
      expect(
        find.text('Good to see you again. Your best is 13 days.'),
        findsOneWidget,
      );
      await tester.pumpAndSettle();
    });

    testWidgets('with reduced motion the end shows at once', (tester) async {
      await show(
        tester,
        still: true,
        StreakScreen(streak: _streak(StreakKind.milestone, 30), onDone: () {}),
      );
      expect(find.text('30'), findsOneWidget);
      expect(ticks(tester).take(2), [true, true]);
      expect(
        find.descendant(
          of: find.byType(Confetti),
          matching: find.byType(CustomPaint),
        ),
        findsNothing,
      );
      await tester.pumpAndSettle();
    });
  });
}
