import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/practice_providers.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/not_yet_sheet.dart';
import '../../core/widgets/phone_page.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/status_view.dart';
import '../../core/widgets/tag.dart';
import '../../data/models/models.dart';
import '../../domain/practice/practice_book.dart';
import '../../domain/practice/practice_theme.dart';
import '../review/review_row.dart';
import '../review/review_words.dart';
import 'open_practice.dart';
import 'pick_card.dart';
import 'practice_choices.dart';
import 'practice_words.dart';
import 'week_sheet.dart';

/// The Practice tab: Pompon's pick of the day, the words to review, and
/// anything else the learner would rather do.
class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: AsyncView(
        value: ref.watch(practiceBookProvider),
        onRetry: () => reloadCourse(ref),
        empty: (book) => book.isEmpty
            ? StatusView.empty(
                french: 'Rien à pratiquer !',
                message: 'Finish a lesson, then practise it here your way.',
                actionLabel: 'Go to your lessons',
                actionIcon: AppIcons.play,
                onAction: () => context.go('/'),
              )
            : null,
        builder: (book) => _Practice(
          book: book,
          cards: ref.watch(cardsProvider).value ?? const [],
        ),
      ),
    );
  }
}

class _Practice extends ConsumerWidget {
  const _Practice({required this.book, required this.cards});

  final PracticeBook book;
  final List<VocabCard> cards;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = book.now;
    final next = ref.watch(nextLessonProvider).value;
    final pick = book.pick;
    final done = book.pickIsDone;
    void open(PracticeTheme theme) => openPractice(context, book, theme);
    final startPick = pick == null || done ? null : () => open(pick);

    void explain(PracticeTheme theme) {
      final lesson = book.opensIn(theme);
      final instead = pick ?? PracticeTheme.mix;
      showNotYetSheet(
        context,
        title: theme.soon,
        message: lesson == null
            ? 'The lesson that opens this is still being written.'
            : 'Finish $lesson, then practise ${theme.object} here any time.',
        continueLabel: next == null
            ? 'Go to the road'
            : 'Go to lesson ${next.number}',
        onContinue: () =>
            next == null ? context.go('/road') : context.push(next.path),
        lookLabel: 'Practise ${instead.object}',
        onLook: () => open(instead),
      );
    }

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
                      // On two lines when large text needs them.
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text('Practice', style: AppText.heading2),
                          Tag(wordsText(cards.length)),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpace.sm),
                    SquishyIconButton(
                      icon: AppIcons.calendar,
                      label: "Pompon's week",
                      size: AppSpace.minTouch,
                      onPressed: () => showWeekSheet(
                        context,
                        now: now,
                        pick: pick,
                        onStart: startPick,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpace.md),
                if (done)
                  PickDoneCard(
                    tomorrow: book.pickFor(
                      DateTime(now.year, now.month, now.day + 1),
                    ),
                  )
                else if (pick != null)
                  PickCard(
                    theme: pick,
                    day: now,
                    minutes: book.minutesFor(pick),
                    onStart: startPick!,
                  ),
                const SizedBox(height: AppSpace.md),
                ReviewRow(cards: cards, now: now),
                const SizedBox(height: AppSpace.lg),
                Text(
                  done ? 'Feel like more?' : 'Or pick your own',
                  style: AppText.heading3,
                ),
                const SizedBox(height: AppSpace.sm),
                PracticeChoices(book: book, onChoose: open, onLocked: explain),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
