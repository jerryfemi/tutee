import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../domain/practice/practice_book.dart';
import '../../domain/practice/practice_theme.dart';
import 'practice_tile.dart';
import 'practice_words.dart';

/// Everything to choose from, two by two, with mistakes along the bottom.
class PracticeChoices extends StatelessWidget {
  const PracticeChoices({
    super.key,
    required this.book,
    required this.onChoose,
    required this.onLocked,
  });

  final PracticeBook book;
  final ValueChanged<PracticeTheme> onChoose;

  /// A choice that a later lesson opens.
  final ValueChanged<PracticeTheme> onLocked;

  @override
  Widget build(BuildContext context) {
    final topics = book.topics.length;
    final verbs = book.verbs.toList().reversed; // the newest first

    PracticeTile tile(PracticeTheme theme, String title, String note) {
      final open = book.isOpen(theme);
      return PracticeTile(
        icon: theme.icon,
        title: title,
        note: open
            ? note
            : switch (book.opensIn(theme)) {
                final lesson? => 'Opens in $lesson',
                null => 'Coming soon',
              },
        locked: !open,
        onPressed: () => open ? onChoose(theme) : onLocked(theme),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Pair(
          tile(
            PracticeTheme.verbs,
            'Verbs',
            verbs.length > 2
                ? '${verbs.take(2).join(', ')}…'
                : verbs.join(', '),
          ),
          tile(PracticeTheme.speaking, 'Speaking', 'Say it out loud'),
        ),
        const SizedBox(height: AppSpace.sm),
        _Pair(
          tile(PracticeTheme.listening, 'Listening', 'Hear it, get it'),
          tile(
            PracticeTheme.topic,
            'By topic',
            topics == 1 ? '1 topic' : '$topics topics',
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        PracticeTile(
          icon: PracticeTheme.mistakes.icon,
          title: PracticeTheme.mistakes.title,
          note: book.mistakes == 0 ? 'Nothing to fix' : '${book.mistakes} to fix',
          wide: true,
          onPressed: book.mistakes == 0
              ? null
              : () => onChoose(PracticeTheme.mistakes),
        ),
      ],
    );
  }
}

/// Two tiles, as tall as the taller one.
class _Pair extends StatelessWidget {
  const _Pair(this.left, this.right);

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.md,
        children: [
          Expanded(child: left),
          Expanded(child: right),
        ],
      ),
    );
  }
}
