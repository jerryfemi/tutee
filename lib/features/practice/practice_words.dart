import '../../core/icons/app_icons.dart';
import '../../data/models/models.dart';
import '../../domain/practice/practice_book.dart';
import '../../domain/practice/practice_theme.dart';

/// How each choice looks and what Pompon says about it.
extension PracticeWords on PracticeTheme {
  AppIcons get icon => switch (this) {
    PracticeTheme.verbs => AppIcons.running,
    PracticeTheme.speaking => AppIcons.mic,
    PracticeTheme.listening => AppIcons.headphones,
    PracticeTheme.topic => AppIcons.tag,
    PracticeTheme.mistakes => AppIcons.replay,
    PracticeTheme.mix => AppIcons.star,
  };

  String get title => switch (this) {
    PracticeTheme.verbs => 'Verbs',
    PracticeTheme.speaking => 'Speaking',
    PracticeTheme.listening => 'Listening',
    PracticeTheme.topic => 'Words by topic',
    PracticeTheme.mistakes => 'My mistakes',
    PracticeTheme.mix => 'A bit of everything',
  };

  /// Large, on Pompon's pick.
  String get french => switch (this) {
    PracticeTheme.verbs => 'Les verbes !',
    PracticeTheme.speaking => 'On parle !',
    PracticeTheme.listening => 'On écoute !',
    PracticeTheme.topic => 'Les mots !',
    PracticeTheme.mistakes => 'On corrige !',
    PracticeTheme.mix => 'Un peu de tout !',
  };

  /// After "Practice" or "Start".
  String get object => switch (this) {
    PracticeTheme.topic => 'words by topic',
    PracticeTheme.mistakes => 'my mistakes',
    PracticeTheme.mix => 'a bit of everything',
    _ => title.toLowerCase(),
  };

  /// For a choice that isn't open yet.
  String get soon => switch (this) {
    PracticeTheme.verbs ||
    PracticeTheme.topic ||
    PracticeTheme.mistakes => '$title open very soon',
    _ => '$title opens very soon',
  };

  /// What a finished practice did for the learner.
  String get praise => switch (this) {
    PracticeTheme.verbs => 'Your verbs are getting stronger.',
    PracticeTheme.speaking => 'You spoke French out loud.',
    PracticeTheme.listening => 'Your ear is getting sharper.',
    PracticeTheme.topic => 'Those words are here to stay.',
    PracticeTheme.mistakes => 'That is how French sticks.',
    PracticeTheme.mix => 'A bit of everything, done.',
  };
}

extension LockedPractice on PracticeBook {
  /// "lesson 2", or "unit 3, lesson 1" when that is not the learner's unit.
  /// Null when nothing written opens [theme].
  String? opensIn(PracticeTheme theme) {
    final opens = opensWith(theme);
    if (opens == null) return null;
    final (:unit, :number) = opens;
    final started = unit.lessons.any(
      (lesson) => progress.completedLessonIds.contains(lesson.id),
    );
    return started
        ? 'lesson $number'
        : 'unit ${unit.number}, lesson $number';
  }
}

/// Topics are written in the lessons, so a new one gets the plain tag.
AppIcons topicIcon(String topic) => switch (topic) {
  'Greetings' => AppIcons.hand,
  'Names' => AppIcons.me,
  'How you feel' => AppIcons.chat,
  'Who you are' => AppIcons.road,
  'Spelling' => AppIcons.edit,
  _ => AppIcons.tag,
};

/// A short name for an exercise the learner missed.
String mistakeName(Exercise exercise, Map<String, LessonItem> items) =>
    items[exercise.itemId]?.french ??
    exercise.correctAnswers.firstOrNull ??
    switch (exercise) {
      SpeedRoundExercise() => 'Word flash',
      _ => 'Match pairs',
    };

const weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

String dayName(DateTime day) => weekdays[day.weekday - 1];
