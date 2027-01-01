import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_switch.dart';
import '../../core/widgets/mic_help_sheet.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/word_chip.dart';
import '../../core/widgets/word_sheet.dart';
import '../../data/models/models.dart';
import '../account/account_sheets.dart';
import '../lesson/hint_sheet.dart';
import '../settings/speed_sheet.dart';

/// Every pop-up sheet, and the switch. Logging out and deleting do nothing:
/// there are no accounts yet.
class SheetsDemo extends HookWidget {
  const SheetsDemo({super.key});

  static const _madame = LessonItem(
    id: 'madame',
    type: LessonItemType.word,
    french: 'madame',
    english: "ma'am, Mrs",
    pronunciation: 'mah-DAHM',
    exampleFrench: 'Merci, madame.',
    exampleEnglish: "Thank you, ma'am.",
    exampleAudio: 'assets/audio/a1/u01/merci_madame.mp3',
  );

  @override
  Widget build(BuildContext context) {
    final on = useState(true);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        RowTile(
          title: 'A switch',
          trailing: AppSwitch(on: on.value),
          onTap: () => on.value = !on.value,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: WordChip(
            _madame.french,
            onPressed: () => showWordSheet(context, _madame),
          ),
        ),
        for (final (title, open) in <(String, VoidCallback)>[
          ('Hint', () => showHintSheet(context, startsWith: 'Bons')),
          ('Mic help', () => showMicHelp(context)),
          ('Speaking speed', () => showSpeedSheet(context)),
          ('Log out', () => showLogOutSheet(context)),
          ('Delete account', () => showDeleteAccountSheet(context, words: 9)),
        ])
          RowTile(title: title, onTap: open),
      ],
    );
  }
}
