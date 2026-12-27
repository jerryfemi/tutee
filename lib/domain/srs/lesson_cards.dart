import '../../data/models/models.dart';
import 'sm2.dart';

/// [cards] plus a review card for everything [lesson] taught, first due
/// tomorrow. Items missed in the lesson start out harder, so they come round
/// more often.
///
/// A card that already exists is left alone: playing a lesson again must not
/// reset its schedule.
List<VocabCard> withLessonCards(
  List<VocabCard> cards,
  Lesson lesson,
  LessonRun run, {
  required DateTime now,
}) {
  final known = {for (final card in cards) card.id};
  final missedItems = {
    for (final e in lesson.exercises)
      if (run.everMissedIds.contains(e.id)) ?e.itemId,
  };
  return [
    ...cards,
    for (final item in lesson.items)
      if (!known.contains(item.id))
        VocabCard(
          id: item.id,
          deck: Deck.lesson,
          french: item.french,
          english: item.english,
          audio: item.audio,
          srs: scheduleReview(
            const SrsState(),
            missedItems.contains(item.id)
                ? ReviewGrade.again
                : ReviewGrade.good,
            now: now,
          ),
        ),
  ];
}
