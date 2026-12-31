import '../../data/models/models.dart';

/// Pompon's recordings by what he says in them, for lines that don't name a
/// recording themselves, such as a right answer.
class Recordings {
  Recordings(Map<String, String> byFrench)
    : _paths = {
        for (final MapEntry(:key, :value) in byFrench.entries) _key(key): value,
      };

  factory Recordings.inUnits(Iterable<Unit> units) => Recordings({
    for (final unit in units) ...{
      for (final answer in unit.answers) answer.french: answer.audio,
      for (final item in unit.allItems) ...{
        ?item.exampleFrench: ?item.exampleAudio,
        item.french: ?item.audio,
      },
    },
  });

  final Map<String, String> _paths;

  /// The recording of [french], or null when there is none.
  String? operator [](String? french) =>
      french == null ? null : _paths[_key(french)];

  /// "Salut !" and "Salut" sound the same. A question doesn't.
  static String _key(String french) =>
      french.toLowerCase().replaceFirst(RegExp(r'[\s.!…]+$'), '');
}
