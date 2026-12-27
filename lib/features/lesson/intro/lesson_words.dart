import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/word_chip.dart';
import '../../../core/widgets/word_sheet.dart';
import '../../../data/models/models.dart';

/// The words of a lesson: a few of them, and the rest a tap away. Tap one to
/// see what it means.
class LessonWords extends HookWidget {
  const LessonWords(this.items, {super.key, this.shown = 3});

  final List<LessonItem> items;
  final int shown;

  @override
  Widget build(BuildContext context) {
    final all = useState(items.length <= shown + 1);
    return Wrap(
      spacing: AppSpace.sm,
      children: [
        for (final item in all.value ? items : items.take(shown))
          WordChip(
            item.french,
            onPressed: () => showWordSheet(context, item),
          ),
        if (!all.value)
          WordChip(
            '+${items.length - shown}',
            onPressed: () => all.value = true,
          ),
      ],
    );
  }
}
