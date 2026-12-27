import '../../data/models/models.dart';

/// The cards to review now, longest waiting first.
List<VocabCard> dueCards(List<VocabCard> cards, DateTime now) {
  final due = cards.where((card) => card.isDue(now)).toList();
  final never = DateTime(0);
  return due
    ..sort((a, b) => (a.srs.due ?? never).compareTo(b.srs.due ?? never));
}

/// The next day with something to review, and how much.
class NextReview {
  const NextReview({required this.inDays, required this.count});

  /// Null when nothing is waiting for a later day.
  static NextReview? of(List<VocabCard> cards, DateTime now) {
    final days = [
      for (final card in cards)
        if (!card.isDue(now)) _daysBetween(now, card.srs.due!),
    ]..sort();
    if (days.isEmpty) return null;
    return NextReview(
      inDays: days.first,
      count: days.where((d) => d == days.first).length,
    );
  }

  final int inDays;
  final int count;

  /// Calendar days, and UTC because those are always 24 hours.
  static int _daysBetween(DateTime from, DateTime to) =>
      DateTime.utc(to.year, to.month, to.day)
          .difference(DateTime.utc(from.year, from.month, from.day))
          .inDays;
}
