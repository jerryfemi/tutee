import '../../data/models/models.dart';
import 'sm2.dart';

/// One sitting of reviews. A card the learner forgot goes to the back and
/// returns until they remember it.
class ReviewSession {
  const ReviewSession._(this._queue, {required this.total, required this.forgotten});

  /// The first [size] of [cards], so a long break doesn't end in an endless
  /// review.
  factory ReviewSession(List<VocabCard> cards, {int size = 20}) {
    final queue = cards.take(size).toList();
    return ReviewSession._(queue, total: queue.length, forgotten: const {});
  }

  final List<VocabCard> _queue;

  /// How many different cards it has.
  final int total;

  /// Ids of cards forgotten at least once.
  final Set<String> forgotten;

  /// Null when the review is finished.
  VocabCard? get current => _queue.firstOrNull;

  /// How many cards come after [current].
  int get waiting => _queue.isEmpty ? 0 : _queue.length - 1;

  /// From 0 to 1.
  double get progress => total == 0 ? 1 : (total - _queue.length) / total;

  /// Cards known the first time.
  int get remembered => total - forgotten.length;

  /// [current] with its next date.
  VocabCard graded(ReviewGrade grade, {required DateTime now}) =>
      current!.copyWith(srs: scheduleReview(current!.srs, grade, now: now));

  ReviewSession answer(ReviewGrade grade, {required DateTime now}) {
    final again = grade == ReviewGrade.again;
    return ReviewSession._(
      [..._queue.skip(1), if (again) graded(grade, now: now)],
      total: total,
      forgotten: {...forgotten, if (again) current!.id},
    );
  }
}
