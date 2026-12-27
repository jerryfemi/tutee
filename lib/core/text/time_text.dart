/// Minutes in words: "20 minutes", "1 hour", "1 hour 25 minutes".
String minutesInWords(int minutes) {
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  return [
    if (hours > 0) _count(hours, 'hour'),
    if (rest > 0 || hours == 0) _count(rest, 'minute'),
  ].join(' ');
}

/// Days as a guess, in the unit people would use: "about 6 weeks",
/// "about 3 months", "about 4 years".
String aboutDays(int days) {
  final (length, unit) = switch (days) {
    < 70 => (7, 'week'),
    < 730 => (365 / 12, 'month'),
    _ => (365, 'year'),
  };
  final count = (days / length).round();
  return 'about ${_count(count < 1 ? 1 : count, unit)}';
}

String _count(int count, String unit) =>
    '$count $unit${count == 1 ? '' : 's'}';
