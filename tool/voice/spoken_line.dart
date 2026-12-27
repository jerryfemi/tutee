/// One line for Pompon to record, and the file the app plays it from.
class SpokenLine {
  const SpokenLine({required this.french, required this.path});
  final String french;
  final String path;
}

/// Every line in [json] (a unit or a lesson) that names an audio file, once
/// each, in lesson order.
///
/// Throws when two different lines share a file, because one of them would
/// play the wrong words.
List<SpokenLine> spokenLinesIn(Object? json) {
  final lines = <String, SpokenLine>{};

  void add(Map<String, dynamic> entry) {
    final path = entry['audio'];
    if (path is! String) return;
    // Drills that hide the French until the end only have it as the answer.
    final french = entry['french'] ?? entry['answer'];
    if (french is! String) throw FormatException('No French line for $path');
    final known = lines[path] ??= SpokenLine(french: french, path: path);
    if (known.french != french) {
      throw FormatException(
        '$path is used for "${known.french}" and for "$french"',
      );
    }
  }

  void visit(Object? node) {
    if (node is Map<String, dynamic>) {
      add(node);
      node.values.forEach(visit);
    } else if (node is List) {
      node.forEach(visit);
    }
  }

  visit(json);
  return lines.values.toList();
}
