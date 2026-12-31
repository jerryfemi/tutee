import '../../data/models/models.dart';

/// The one thing to know about how [part] is said, from its spelling. What is
/// least familiar to an English speaker comes first.
String syllableTip(Syllable part) {
  final heard = part.heard.toLowerCase();
  for (final (spelling, tip) in _joined) {
    if (spelling.hasMatch(heard)) return tip;
  }
  if (_frenchU.hasMatch(part.text.toLowerCase())) return _uTip;
  if (_nasalTip(part) case final tip?) return tip;
  for (final (spelling, tip) in _spellings) {
    if (spelling.hasMatch(heard)) return tip;
  }
  if (part.heard != part.text) {
    return "The pale letters are silent. You write them, but you don't say "
        'them.';
  }
  return 'Listen, then say it with him.';
}

/// A letter that is only heard because a vowel follows, as in "vous avez".
final _joined = [
  (
    RegExp('^s '),
    'This s is silent when the word stands alone. Before a vowel it wakes up, '
        'and sounds like a z.',
  ),
  (
    RegExp('^t[ -]'),
    'This t is silent when the word stands alone. Before a vowel it wakes up.',
  ),
  (
    RegExp('^n '),
    'The n moves over to the next word, because that one starts with a vowel.',
  ),
];

/// The u of "tu", but not the one in "ou", "au", "eu", "qui", "gué" or "lundi".
final _frenchU = RegExp(r'^une$|^gum|(^|[^aeoœq])[uû]($|[^aeéinyo])');
const _uTip =
    'Say “ee”, then make your lips small and round. Your tongue stays where it '
    "is. That's the French u.";

/// "on", "in" and "an", with what the mouth does for each.
final _nasals = [
  (RegExp('o([nm])$_noVowel'), 'Lips small and round'),
  (RegExp('(?:[aâ]i|[iy]|^u|ie|oi)([nm])$_noVowel'), 'Lips a little spread'),
  (RegExp('[ae]([nm])$_noVowel'), 'Mouth open'),
];

/// Before a vowel, even a silent one, the n is an ordinary n: "une".
const _noVowel = r'($|[^aeéiounm])';

String? _nasalTip(Syllable part) {
  // The first m of "comment" is silent, and makes nothing nasal.
  final letters = [
    for (final run in part.runs)
      if (!(run.silent && RegExp(r'^[nm]$').hasMatch(run.text))) run.text,
  ].join().toLowerCase();
  for (final (spelling, mouth) in _nasals) {
    if (spelling.firstMatch(letters) case final found?) {
      return '$mouth, and let the sound come through your nose. '
          "Don't say the ${found[1]}.";
    }
  }
  return null;
}

final _spellings = [
  (RegExp('o[iy]'), 'The letters “oi” sound like “wa”.'),
  (RegExp('ç|^c[eéi]'), 'This c sounds like an s.'),
  (RegExp('ch'), 'The letters “ch” sound like “sh”.'),
  (RegExp('j|g[eéi]'), 'Soft, like the s in “measure”.'),
  (
    RegExp('eu|œu'),
    'Say “ay”, then make your lips round. English has no sound like it.',
  ),
  (RegExp('r'), 'The r is soft, and comes from the back of your throat.'),
  (RegExp('o[uù]'), 'The letters “ou” sound like “oo”.'),
  (RegExp('au'), 'The letters “au” sound like “oh”.'),
];
