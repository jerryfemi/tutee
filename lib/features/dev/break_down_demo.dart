import 'package:flutter/material.dart';

import '../../data/models/models.dart';
import '../lesson/break_down/break_down_button.dart';

const _word = LessonItem(
  id: 'demo',
  type: LessonItemType.phrase,
  french: "S'il vous plaît",
  english: 'Please',
  pronunciation: 'seel voo PLEH',
  audio: 'assets/audio/a1/u01/sil_vous_plait.mp3',
  syllables: [
    Syllable(letters: "s'il", guide: 'seel', french: "s'il", audio: 'assets/audio/a1/u01/part_sil.mp3'),
    Syllable(letters: 'vou(s)', guide: 'voo', french: 'vous', audio: 'assets/audio/a1/u01/part_vous.mp3'),
    Syllable(letters: 'plaî(t)', guide: 'PLEH', french: 'plaît', audio: 'assets/audio/a1/u01/part_plait.mp3'),
  ],
);

/// The button under a new word. Press it for the word part by part.
class BreakDownDemo extends StatelessWidget {
  const BreakDownDemo({super.key});

  @override
  Widget build(BuildContext context) => const BreakDownButton(_word);
}
