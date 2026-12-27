import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/now_provider.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/phone_page.dart';
import '../../core/widgets/status_view.dart';
import '../../core/widgets/tag.dart';
import '../../domain/srs/due_cards.dart';
import 'next_review_row.dart';
import 'practice_hero.dart';
import 'review_words.dart';

/// The Practice tab: the words that are due today, and when more come back.
class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(nowProvider);

    return Scaffold(
      body: AsyncView(
        value: ref.watch(cardsProvider),
        onRetry: () => ref.invalidate(cardsProvider),
        empty: (cards) => cards.isEmpty
            ? StatusView.empty(
                french: 'Rien à réviser !',
                message:
                    'Words from your lessons will come back here for practice.',
                actionLabel: 'Go to your lessons',
                actionIcon: AppIcons.play,
                onAction: () => context.go('/'),
              )
            : null,
        builder: (cards) {
          final due = dueCards(cards, now).length;
          final next = NextReview.of(cards, now);

          return PhonePage(
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpace.phoneGutter,
                    AppSpace.phoneGutter,
                    AppSpace.phoneGutter,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text('Practice', style: AppText.heading2),
                          ),
                          Tag(wordsText(cards.length)),
                        ],
                      ),
                      const SizedBox(height: AppSpace.lg),
                      if (due > 0)
                        ReviewHero(
                          due: due,
                          onStart: () => context.push('/review'),
                        )
                      else
                        const AllFreshHero(),
                      if (next != null) ...[
                        const SizedBox(height: AppSpace.md),
                        NextReviewRow(next),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
