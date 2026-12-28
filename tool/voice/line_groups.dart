import 'spoken_line.dart';

/// More than this in one recording is harder to keep apart.
const _mostTogether = 10;

/// A comma or full stop in the middle, where the voice may pause for as long
/// as it does between two lines.
final _pausesInside = RegExp(r'[,.;:?!…]\s*[^\s,.;:?!…]');

/// Which lines to record in one go. Google counts recordings, not seconds, so
/// short lines share one and lines with a pause inside get their own.
List<List<SpokenLine>> groupLines(List<SpokenLine> lines) {
  final groups = <List<SpokenLine>>[];
  var shared = <SpokenLine>[];
  for (final line in lines) {
    if (line.french.contains(_pausesInside)) {
      groups.add([line]);
      continue;
    }
    if (shared.isEmpty) groups.add(shared);
    shared.add(line);
    if (shared.length == _mostTogether) shared = [];
  }
  return groups;
}
