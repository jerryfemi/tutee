import 'package:flutter/material.dart';

import '../../data/models/models.dart';
import '../lesson/break_down/break_down_button.dart';

const _word = LessonItem(
  id: 'demo',
  type: LessonItemType.phrase,
  french: "S'il vous plaît",
  english: 'Please',
  pronunciation: 'seel voo PLEH',
  syllables: [
    Syllable(letters: "s'il", guide: 'seel', french: "s'il"),
    Syllable(letters: 'vou(s)', guide: 'voo', french: 'vous'),
    Syllable(letters: 'plaî(t)', guide: 'PLEH', french: 'plaît'),
  ],
);

/// The button under a new word. Press it for the word part by part.
class BreakDownDemo extends StatelessWidget {
  const BreakDownDemo({super.key});

  @override
  Widget build(BuildContext context) => const BreakDownButton(_word);
}
