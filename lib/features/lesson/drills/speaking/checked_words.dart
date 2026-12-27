import 'package:flutter/material.dart';

import '../../../../app/theme.dart';
import '../../../../core/widgets/word_chip.dart';
import '../../../../data/models/speech_check.dart';

/// Every word the learner said: clear, or worth another try.
class CheckedWords extends StatelessWidget {
  const CheckedWords(this.check, {super.key});

  final SpeechCheck check;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpace.sm,
      runSpacing: AppSpace.sm,
      alignment: WrapAlignment.center,
      children: [
        for (final word in check.words)
          WordChip(
            word.text,
            state: word.isClear ? WordChipState.good : WordChipState.retry,
          ),
      ],
    );
  }
}

/// What Pompon says about it. Never that something was wrong.
String checkedLine(SpeechCheck check) => switch (check.unclear) {
  [] => 'I heard every word!',
  [final word] => 'So close! Try “$word” once more.',
  _ => 'Good try! Listen to me, then say it again.',
};
