import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/now_provider.dart';
import '../../app/providers.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_tab_bar.dart';
import '../../domain/srs/due_cards.dart';

/// The four main screens with the tab bar floating over them.
class TabShell extends ConsumerWidget {
  const TabShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(nowProvider);
    final cards = ref.watch(cardsProvider).value ?? const [];
    final due = dueCards(cards, now).length;

    return Scaffold(
      // Screens reach under the bar, and scroll clear of it (see PhonePage).
      extendBody: true,
      body: shell,
      bottomNavigationBar: AppTabBar(
        selected: shell.currentIndex,
        // The open tab goes back to its start.
        onSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
        tabs: [
          const AppTab(AppIcons.home, 'Home'),
          const AppTab(AppIcons.road, 'Road'),
          AppTab(
            AppIcons.cards,
            'Practice',
            count: due,
            countMeaning: due == 1 ? 'word to review' : 'words to review',
          ),
          const AppTab(AppIcons.me, 'Me'),
        ],
      ),
    );
  }
}
