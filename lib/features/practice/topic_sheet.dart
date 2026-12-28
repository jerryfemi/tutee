import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_sheet.dart';
import '../../domain/practice/practice_book.dart';
import '../review/review_words.dart';
import 'practice_tile.dart';
import 'practice_words.dart';

/// Asks which words to practise. Null when the learner closes it.
Future<String?> showTopicSheet(
  BuildContext context,
  List<PracticeTopic> topics,
) => showAppSheet<String>(
  context,
  builder: (context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('Which words?', style: AppText.heading2),
      Text(
        'From the lessons you have finished.',
        style: AppText.note.copyWith(color: AppColors.textMuted),
      ),
      for (final topic in topics) ...[
        const SizedBox(height: AppSpace.md),
        PracticeTile(
          icon: topicIcon(topic.name),
          title: topic.name,
          note: [
            wordsText(topic.words),
            if (topic.toRefresh > 0) '${topic.toRefresh} to refresh',
          ].join(' · '),
          wide: true,
          outlined: true,
          onPressed: () => Navigator.pop(context, topic.name),
        ),
      ],
      const SizedBox(height: AppSpace.lg),
      Text(
        'More topics come with every unit.',
        style: AppText.caption.copyWith(color: AppColors.textMuted),
        textAlign: TextAlign.center,
      ),
    ],
  ),
);
