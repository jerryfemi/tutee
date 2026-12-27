import '../widgets/pompon/pompon_controller.dart';

/// One mouth shape and how long it lasts, in beats. A consonant is one beat.
typedef MouthShape = ({String viseme, double beats, int wordStart});

/// Works out the mouth shapes for a French line from its spelling.
///
/// Close enough to look like talking. Step 5.3 replaces it with shapes timed
/// from Pompon's own recordings.
List<MouthShape> mouthShapesFor(String french) => [
  for (final match in _wordsAndPauses.allMatches(french.toLowerCase()))
    if (match[1] case final word?)
      for (final viseme in _shapesOfWord(word))
        (
          viseme: viseme,
          beats: _vowels.contains(viseme) ? 1.6 : 1,
          wordStart: match.start,
        )
    else
      (viseme: Visemes.idle, beats: 3, wordStart: match.start),
];

/// A word, or a pause between two of them. The end of the line is no pause.
final _wordsAndPauses = RegExp(r'(\p{L}+)|[,.;:!?…]+(?=.*\p{L})', unicode: true);

const _vowels = {Visemes.aei, Visemes.ee, Visemes.o, Visemes.u, Visemes.qwoo};

/// Common words that aren't said as they are written.
const _saidAs = {
  'monsieur': 'messieu',
  'femme': 'fame',
  'est': 'é',
  'et': 'é',
  'les': 'lé',
  'des': 'dé',
  'mes': 'mé',
  'tes': 'té',
  'ses': 'sé',
};

/// Spellings and their shapes. The first one that fits wins, so longer ones
/// come first.
final _sounds = <(RegExp, List<String>)>[
  for (final (spelling, shapes) in [
    // Silent endings: petit, vous, journée, bonnes. "Je" and "le" keep their e.
    (r'(?<=.{2})es?$', <String>[]),
    (r'(?<=[aeiouyéèêàùôîûœrn])[tdsxzp]+$', <String>[]),
    ('h', <String>[]),
    // Nasal vowels, unless a vowel, n or m follows: bon, but not bonne.
    ('ien$_nasal', [Visemes.ee, Visemes.aei]),
    ('oin$_nasal', [Visemes.qwoo, Visemes.aei]),
    ('(?:ai|ei|[aeiuy])[nm]$_nasal', [Visemes.aei]),
    ('o[nm]$_nasal', [Visemes.o]),
    // Vowels written with more than one letter.
    ('o[iîy]', [Visemes.qwoo, Visemes.aei]),
    ('o[uùû]', [Visemes.qwoo]),
    ('eau|au|[eœ]u|œ', [Visemes.o]),
    (r'a[iî]|ei|e[rz]$', [Visemes.aei]),
    ('(?<=i)ll', [Visemes.ee]),
    // Consonants written with more than one letter.
    ('ch|sh|j|ge(?=[aou])|g(?=[eéèêiîy])', [Visemes.chjsh]),
    ('ph', [Visemes.fv]),
    ('qu|gu(?=[eéèêiîy])|gn', [Visemes.consonants]),
    // One letter, or the same one twice.
    ('[aàâeéèêë]', [Visemes.aei]),
    ('[iîïy]', [Visemes.ee]),
    ('[oô]', [Visemes.o]),
    ('[uùûü]', [Visemes.u]),
    ('[bmp]+', [Visemes.bmp]),
    ('[fvw]+', [Visemes.fv]),
    ('l+', [Visemes.l]),
    ('r+', [Visemes.r]),
    ('.', [Visemes.consonants]),
  ])
    (RegExp(spelling), shapes),
];

const _nasal = '(?![aeiouyéèêàôœhnm])';

Iterable<String> _shapesOfWord(String written) sync* {
  final word = _saidAs[written] ?? written;
  var at = 0;
  while (at < word.length) {
    for (final (spelling, shapes) in _sounds) {
      final match = spelling.matchAsPrefix(word, at);
      if (match == null || match.end == at) continue;
      yield* shapes;
      at = match.end;
      break;
    }
  }
}
