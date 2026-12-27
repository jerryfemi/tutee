import 'dart:math';

/// A shuffled copy of [items], so the right answer isn't always in the same
/// place. [avoid] says which orders give the answer away; it reshuffles until
/// it finds another, and stops trying when there may be none.
List<T> mix<T>(
  List<T> items, {
  required Random random,
  bool Function(List<T> order)? avoid,
}) {
  final order = [...items]..shuffle(random);
  for (var i = 0; i < 20 && (avoid?.call(order) ?? false); i++) {
    order.shuffle(random);
  }
  return order;
}
