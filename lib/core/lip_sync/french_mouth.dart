import 'mouth_sound.dart';

/// One mouth shape and where its word starts in the line.
typedef MouthShape = ({MouthSound sound, int wordStart});

/// Works out the mouth shapes for a French line from its spelling.
///
/// It knows the order of the shapes. When each one comes is heard in Pompon's
/// recordings (tool/voice/time_mouths.dart), or guessed where that is missing.
List<MouthShape> mouthShapesFor(String french) => [
  for (final match in _wordsAndPauses.allMatches(french.toLowerCase()))
    if (match[1] case final word?)
      for (final sound in _soundsOfWord(word))
        (sound: sound, wordStart: match.start)
    else
      (sound: MouthSound.pause, wordStart: match.start),
];

/// A word, or a pause between two of them. The end of the line is no pause.
final _wordsAndPauses = RegExp(r'(\p{L}+)|[,.;:!?…]+(?=.*\p{L})', unicode: true);

/// Common words that aren't said as they are written.
const _saidAs = {
  'monsieur': 'mesieu',
  'femme': 'fame',
  'est': 'é',
  'et': 'é',
  'les': 'lé',
  'des': 'dé',
  'mes': 'mé',
  'tes': 'té',
  'ses': 'sé',
};

/// Spellings and their sounds. The first one that fits wins, so longer ones
/// come first.
final _spellings = <(RegExp, List<MouthSound>)>[
  for (final (spelling, sounds) in [
    // Silent endings: petit, vous, journée, bonnes. "Je" and "le" keep their e.
    (r'(?<=.{2})es?$', <MouthSound>[]),
    (r'(?<=[aeiouyéèêàùôîûœrn])[tdsxzp]+$', <MouthSound>[]),
    ('h', <MouthSound>[]),
    // Nasal vowels, unless a vowel, n or m follows: bon, but not bonne.
    ('ien$_nasal', [MouthSound.i, MouthSound.e]),
    ('oin$_nasal', [MouthSound.u, MouthSound.e]),
    ('(?:ai|ei|[iuy])[nm]$_nasal', [MouthSound.e]),
    ('[ae][nm]$_nasal', [MouthSound.a]),
    ('o[nm]$_nasal', [MouthSound.o]),
    // Vowels written with more than one letter.
    ('o[iîy]', [MouthSound.u, MouthSound.a]),
    ('o[uùû]', [MouthSound.u]),
    ('eau|au|[eœ]u|œ', [MouthSound.o]),
    (r'e[rz]$', [MouthSound.i]),
    ('a[iî]|ei', [MouthSound.e]),
    ('(?<=i)ll', [MouthSound.i]),
    // Consonants written with more than one letter.
    ('ch|sh|j|ge(?=[aou])|g(?=[eéèêiîy])', [MouthSound.hush]),
    ('ph', [MouthSound.teeth]),
    ('qu|gu(?=[eéèêiîy])|gn', [MouthSound.tongue]),
    ('^c\$|c(?=[eéèêiîy])|t(?=ion)|[sxzç]+', [MouthSound.hiss]),
    // An e before two consonants or a last one is open: merci, avec.
    ('[èêë]|e(?=ll|rr|$_consonant(?:$_consonantNotLR|\$))', [MouthSound.e]),
    // One letter, or the same one twice.
    ('[aàâ]', [MouthSound.a]),
    ('[éiîïy]', [MouthSound.i]),
    ('[eoô]', [MouthSound.o]),
    ('[uùûü]', [MouthSound.u]),
    ('[bmp]+', [MouthSound.lips]),
    ('[fvw]+', [MouthSound.teeth]),
    ('l+', [MouthSound.l]),
    ('r+', [MouthSound.r]),
    (r'(.)\1?', [MouthSound.tongue]),
  ])
    (RegExp(spelling), sounds),
];

const _nasal = '(?![aeiouyéèêàôœhnm])';
const _consonant = '[bcdfgklmnpqrstvxz]';
const _consonantNotLR = '[bcdfgkmnpqstvxz]';

Iterable<MouthSound> _soundsOfWord(String written) sync* {
  final word = _saidAs[written] ?? written;
  var at = 0;
  while (at < word.length) {
    for (final (spelling, sounds) in _spellings) {
      final match = spelling.matchAsPrefix(word, at);
      if (match == null || match.end == at) continue;
      yield* sounds;
      at = match.end;
      break;
    }
  }
}
