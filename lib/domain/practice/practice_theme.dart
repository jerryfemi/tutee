/// What a learner can choose to practise.
enum PracticeTheme {
  verbs,
  speaking,
  listening,
  topic,
  mistakes,

  /// A bit of everything. Only ever Pompon's pick.
  mix;

  /// Pompon's plan for a day of the week. He changes it on the day itself when
  /// the learner can't practise that yet.
  static PracticeTheme plannedFor(DateTime day) => switch (day.weekday) {
    DateTime.monday || DateTime.saturday => verbs,
    DateTime.tuesday => listening,
    DateTime.wednesday => topic,
    DateTime.thursday => speaking,
    DateTime.friday => mistakes,
    _ => mix,
  };
}
