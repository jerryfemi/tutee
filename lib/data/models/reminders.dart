import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminders.freezed.dart';
part 'reminders.g.dart';

/// When Pompon may send a nudge. All off until the learner asks for them.
@freezed
abstract class Reminders with _$Reminders {
  const Reminders._();

  const factory Reminders({
    /// On [days], unless the learner studied already.
    @Default(false) bool daily,

    /// When words are ready to review.
    @Default(false) bool words,

    /// On the last day to keep a streak.
    @Default(false) bool streak,

    /// Minutes after midnight. All of them come at this time.
    @Default(19 * 60 + 30) int minuteOfDay,

    /// For [daily], from 1 for Monday to 7 for Sunday, as in DateTime.weekday.
    @Default({1, 2, 3, 4, 5, 6, 7}) Set<int> days,
  }) = _Reminders;

  factory Reminders.fromJson(Map<String, dynamic> json) =>
      _$RemindersFromJson(json);

  bool get anyOn => daily || words || streak;
}
