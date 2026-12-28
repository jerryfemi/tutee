import 'dart:math';

import '../../data/models/models.dart';
import 'practice_drill.dart';

/// How many exercises a practice has, at most: about 5 minutes.
const practiceSize = 15;

const _mostInARow = 3;

/// The exercises of one practice: the ones the learner needs most, in an order
/// that starts easy.
List<Exercise> practiceSession(
  List<PracticeDrill> drills, {
  required UserProgress progress,
  required Map<String, VocabCard> cards,
  required Random random,
}) {
  final byNeed = _byNeed(drills, progress, cards, random);
  return [for (final drill in _inOrder(_varied(byNeed))) drill.exercise];
}

/// Missed ones first, then what practice hasn't shown yet, by how long its word
/// has waited, then what it showed longest ago.
List<PracticeDrill> _byNeed(
  List<PracticeDrill> drills,
  UserProgress progress,
  Map<String, VocabCard> cards,
  Random random,
) {
  final practised = {
    for (final (i, id) in progress.practisedIds.indexed) id: i,
  };
  // Mixed first, so equals don't always come in the lesson's order.
  final mixed = [...drills]..shuffle(random);
  final need = {
    for (final (i, drill) in mixed.indexed)
      drill: (
        progress.mistakeIds.contains(drill.exercise.id) ? 0 : 1,
        practised[drill.exercise.id] ?? -1,
        cards[drill.item?.id]?.srs.due?.millisecondsSinceEpoch ?? 0,
        i,
      ),
  };
  return mixed..sort((a, b) {
    final (missedA, seenA, dueA, orderA) = need[a]!;
    final (missedB, seenB, dueB, orderB) = need[b]!;
    return [
      missedA.compareTo(missedB),
      seenA.compareTo(seenB),
      dueA.compareTo(dueB),
      orderA.compareTo(orderB),
    ].firstWhere((c) => c != 0, orElse: () => 0);
  });
}

/// The first [practiceSize] of [drills] without too many of one word or one
/// kind, unless there is nothing else.
List<PracticeDrill> _varied(List<PracticeDrill> drills) {
  const mostOfAWord = 3;
  const mostOfAKind = 11; // the other 4 keep them at most 3 in a row
  final chosen = <PracticeDrill>[];
  final left = <PracticeDrill>[];
  for (final drill in drills) {
    if (chosen.length == practiceSize) break;
    final word = drill.item?.id;
    final fits =
        chosen.where((d) => _sameKind(d, drill)).length < mostOfAKind &&
        (word == null ||
            chosen.where((d) => d.item?.id == word).length < mostOfAWord);
    (fits ? chosen : left).add(drill);
  }
  return [...chosen, ...left.take(practiceSize - chosen.length)];
}

/// Recognise before writing, and writing before speaking. The same word never
/// comes twice in a row, nor one kind of drill more than three times, as far
/// as [drills] allow.
List<PracticeDrill> _inOrder(List<PracticeDrill> drills) {
  final left = [
    for (var stage = 0; stage <= 3; stage++)
      ...drills.where((d) => d.stage == stage),
  ];
  final order = <PracticeDrill>[];
  while (left.isNotEmpty) {
    bool newWord(PracticeDrill d) =>
        d.item == null || d.item?.id != order.lastOrNull?.item?.id;
    // Looks ahead, so the end isn't one kind over and over.
    bool keepsMixing(PracticeDrill d) =>
        _canMix([...order, d], [...left]..remove(d));
    final next =
        left.where((d) => newWord(d) && keepsMixing(d)).firstOrNull ??
        left.where(newWord).firstOrNull ??
        left.first;
    order.add(next);
    left.remove(next);
  }
  return order;
}

/// Whether [left] can follow [order] without one word twice in a row, or one
/// kind more than three times.
bool _canMix(List<PracticeDrill> order, List<PracticeDrill> left) {
  final last = order.last;
  final inARow = order.reversed.takeWhile((d) => _sameKind(d, last)).length;
  if (inARow > _mostInARow) return false;

  for (final drill in left) {
    final sameKind = left.where((d) => _sameKind(d, drill)).length;
    final otherKinds = left.length - sameKind;
    final room =
        (otherKinds + 1) * _mostInARow -
        (_sameKind(drill, last) ? inARow : 0);
    if (sameKind > room) return false;

    if (drill.item?.id case final word?) {
      final sameWord = left.where((d) => d.item?.id == word).length;
      final gaps = left.length - sameWord + (last.item?.id == word ? 0 : 1);
      if (sameWord > gaps) return false;
    }
  }
  return true;
}

bool _sameKind(PracticeDrill a, PracticeDrill b) =>
    a.exercise.runtimeType == b.exercise.runtimeType;
