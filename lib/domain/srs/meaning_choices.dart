import 'dart:math' as math;

import '../../data/models/models.dart';

/// How many meanings a review card offers.
const meaningCount = 3;

/// The meaning of [card] and two that it isn't, in no particular order.
///
/// The others come from [items]: the same kind of thing as the card and about
/// as long, so the right one doesn't stand out. Nothing that could also pass
/// for right is offered: "Hi" is not a wrong answer for "Hi / Bye".
List<String> meaningChoices(
  VocabCard card,
  Map<String, LessonItem> items, {
  math.Random? random,
}) {
  final chance = random ?? math.Random();
  final type = items[card.id]?.type;
  final french = card.french.toLowerCase();
  final taken = _senses(card.english);

  // Closest in length first, the same kind before the others.
  int distance(LessonItem item) =>
      (item.english.length - card.english.length).abs() +
      (item.type == type ? 0 : 1000);
  final pool = [
    for (final item in items.values)
      if (item.type != LessonItemType.grammar &&
          item.french.toLowerCase() != french)
        item,
  ]..sort((a, b) => distance(a).compareTo(distance(b)));

  final near = <String>[];
  for (final item in pool) {
    final senses = _senses(item.english);
    if (senses.any(taken.contains)) continue;
    taken.addAll(senses);
    near.add(item.english);
    // A few to choose from, so a card isn't the same every time.
    if (near.length == 8) break;
  }
  near.shuffle(chance);

  return [card.english, ...near.take(meaningCount - 1)]..shuffle(chance);
}

/// "Hi / Bye" means "hi" and also "bye".
Set<String> _senses(String english) => {
  for (final part in english.toLowerCase().split(RegExp('[/,;()]')))
    if (part.replaceAll(RegExp(r'[^a-z0-9 ]'), '').trim() case final sense
        when sense.isNotEmpty)
      sense,
};
