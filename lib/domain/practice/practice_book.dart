import 'dart:math';

import '../../data/models/models.dart';
import '../course/lesson_name.dart';
import '../course/lesson_time.dart';
import '../srs/due_cards.dart';
import 'practice_drill.dart';
import 'practice_session.dart';
import 'practice_theme.dart';

/// Everything the learner can practise by choice, and what they can't yet.
class PracticeBook {
  PracticeBook({
    required List<Unit> units,
    required this.progress,
    required List<VocabCard> cards,
    required this.now,
  }) : _units = units,
       _cards = {for (final card in cards) card.id: card},
       _dueIds = {for (final card in dueCards(cards, now)) card.id},
       _labels = DrillLabels(units) {
    _drills = _drillsOf(_finishedLessons);
  }

  /// Fewer than this is no practice. Fixing mistakes is worth it for one.
  static const fewest = 8;

  final List<Unit> _units;
  final UserProgress progress;
  final Map<String, VocabCard> _cards;
  final Set<String> _dueIds;
  final DateTime now;
  final DrillLabels _labels;
  late final List<PracticeDrill> _drills;

  Iterable<Lesson> get _lessons => _units.expand((unit) => unit.lessons);

  /// The one place that decides what may be practised: only what was learned.
  List<Lesson> get _finishedLessons => [
    for (final lesson in _lessons)
      if (progress.completedLessonIds.contains(lesson.id)) lesson,
  ];

  /// Word, sound and rule cards are for meeting something, so they stay out.
  List<PracticeDrill> _drillsOf(Iterable<Lesson> lessons) => [
    for (final lesson in lessons)
      for (final exercise in lesson.exercises)
        if (exercise is! WordCardExercise &&
            exercise is! SoundCardExercise &&
            exercise is! RuleCardExercise)
          _labels.label(exercise),
  ];

  /// Nothing was learned yet.
  bool get isEmpty => _drills.isEmpty;

  List<PracticeDrill> drillsFor(PracticeTheme theme, {String? topic}) =>
      _pick(_drills, theme, topic: topic);

  List<PracticeDrill> _pick(
    List<PracticeDrill> drills,
    PracticeTheme theme, {
    String? topic,
  }) => [
    for (final drill in drills)
      if (switch (theme) {
        PracticeTheme.verbs => drill.verbs.isNotEmpty,
        PracticeTheme.speaking => drill.exercise.isSpoken,
        PracticeTheme.listening => drill.isListening,
        PracticeTheme.topic => drill.topic != null &&
            (topic == null || drill.topic == topic),
        PracticeTheme.mistakes => progress.mistakeIds.contains(
          drill.exercise.id,
        ),
        PracticeTheme.mix => true,
      })
        drill,
  ];

  int get mistakes => drillsFor(PracticeTheme.mistakes).length;

  bool isOpen(PracticeTheme theme) => switch (theme) {
    PracticeTheme.topic => topics.isNotEmpty,
    PracticeTheme.mistakes => mistakes > 0,
    _ => drillsFor(theme).length >= fewest,
  };

  /// The lesson that opens [theme]. Null when none does, or it is open.
  ({Unit unit, int number})? opensWith(PracticeTheme theme) {
    if (theme == PracticeTheme.mistakes || isOpen(theme)) return null;
    final learned = [..._finishedLessons];
    for (final unit in _units) {
      for (final lesson in unit.numberedLessons) {
        if (learned.contains(lesson)) continue;
        learned.add(lesson);
        if (_pick(_drillsOf(learned), theme).length >= fewest) {
          return (unit: unit, number: unit.numberOf(lesson));
        }
      }
    }
    return null;
  }

  /// The verbs learned so far, as in the dictionary.
  Set<String> get verbs => {
    for (final lesson in _finishedLessons)
      for (final item in lesson.items) ?item.verb,
  };

  /// What the learned words are about, in course order.
  late final List<PracticeTopic> topics = [
    for (final name in {for (final l in _finishedLessons) ?l.topic})
      if (drillsFor(PracticeTheme.topic, topic: name).length >= fewest)
        _topic(name),
  ];

  PracticeTopic _topic(String name) {
    final items = [
      for (final lesson in _finishedLessons)
        if (lesson.topic == name) ...lesson.items,
    ];
    return PracticeTopic(
      name,
      words: items.length,
      toRefresh: items.where((item) => _dueIds.contains(item.id)).length,
    );
  }

  /// What Pompon would practise on [day]: his plan, or the next day's that is
  /// open. Null when nothing is.
  PracticeTheme? pickFor(DateTime day) {
    for (var i = 0; i < DateTime.daysPerWeek; i++) {
      final theme = PracticeTheme.plannedFor(
        DateTime(day.year, day.month, day.day + i),
      );
      if (isOpen(theme)) return theme;
    }
    return null;
  }

  PracticeTheme? get pick => pickFor(now);
  bool get pickIsDone => progress.finishedPickOn(now);

  /// About how long a practice of [theme] takes.
  int minutesFor(PracticeTheme theme) =>
      LessonTime.minutesFor(min(practiceSize, drillsFor(theme).length));

  /// The exercises of one practice, in order.
  List<Exercise> session(
    PracticeTheme theme, {
    String? topic,
    required Random random,
  }) => practiceSession(
    drillsFor(theme, topic: topic),
    progress: progress,
    cards: _cards,
    random: random,
  );
}

/// Words from the lessons that are about the same thing.
class PracticeTopic {
  const PracticeTopic(this.name, {required this.words, this.toRefresh = 0});

  final String name;
  final int words;

  /// How many are due for review.
  final int toRefresh;
}
