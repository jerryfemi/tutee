import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/pinned_page.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/speech_bubble.dart';
import '../../data/models/models.dart';
import '../home/side_cards.dart';
import '../streak/streak_pill.dart';
import '../streak/streak_sheet.dart';

/// What the main screens are made of: rows, the block of colour, and the
/// streak pill with its sheet.
class PagePiecesDemo extends StatelessWidget {
  const PagePiecesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final progress = UserProgress(
      streakDays: 4,
      bestStreak: 15,
      lastStudyDate: DateTime(now.year, now.month, now.day - 1),
    );
    const gap = SizedBox(height: AppSpace.md);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RowTile(
          leading: const RowBadge(AppIcons.cards),
          title: 'Review 12 words',
          note: 'So they stick',
          onTap: () {},
        ),
        gap,
        const RowTile(
          leading: RowBadge.done(),
          title: 'Finish a lesson',
          note: 'Done for today',
          tone: RowTone.done,
        ),
        gap,
        const RowTile(
          leading: RowBadge.locked(),
          title: 'Mix and speak',
          note: 'Not open yet',
          muted: true,
        ),
        gap,
        RowTile(
          leading: const RowBadge(AppIcons.mic, tone: BadgeTone.coral),
          title: 'Role-play: a party',
          note: 'Live, with Pompon',
          tone: RowTone.coral,
          onTap: () {},
        ),
        gap,
        RowTile(
          leading: const RowBadge(AppIcons.book),
          title: 'Where the learner is',
          outlined: true,
          onTap: () {},
        ),
        gap,
        HeroCard(
          children: [
            Text(
              'One block of colour',
              style: AppText.heading2.copyWith(color: AppColors.onPrimary),
            ),
          ],
        ),
        gap,
        // As wide as a desktop, so its two columns show here too.
        SizedBox(
          height: 560,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 980,
              child: PinnedPage(
                header: const SizedBox.shrink(),
                pinned: HeroCard(
                  children: [
                    Text(
                      'This stays',
                      style: AppText.heading2.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ],
                ),
                children: [
                  for (var i = 1; i <= 12; i++) ...[
                    RowTile(
                      leading: const RowBadge(AppIcons.book),
                      title: 'This scrolls, row $i',
                    ),
                    const SizedBox(height: AppSpace.sm),
                  ],
                ],
              ),
            ),
          ),
        ),
        gap,
        WeekCard(progress: progress, now: now),
        gap,
        const WordsCard(words: 27, waiting: 9),
        gap,
        SpeechBubble.line(
          'On continue ?',
          'Shall we carry on?',
          tail: BubbleTail.right,
        ),
        gap,
        Align(
          alignment: Alignment.centerLeft,
          child: StreakPill(
            days: 4,
            onPressed: () =>
                showStreakSheet(context, progress: progress, now: now),
          ),
        ),
      ],
    );
  }
}
