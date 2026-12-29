import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/now_provider.dart';
import '../../app/providers.dart';
import '../../core/icons/app_icons.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_side_bar.dart';
import '../../core/widgets/app_tab.dart';
import '../../core/widgets/app_tab_bar.dart';
import '../../domain/srs/due_cards.dart';

/// The four main screens, with the tab bar floating over them on a phone and
/// the sidebar beside them on anything wider.
class TabShell extends ConsumerWidget {
  const TabShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(nowProvider);
    final cards = ref.watch(cardsProvider).value ?? const [];
    final due = dueCards(cards, now).length;

    final size = ScreenSize.of(context);
    final onPhone = size == ScreenSize.phone;

    // The open tab goes back to its start.
    void open(int i) =>
        shell.goBranch(i, initialLocation: i == shell.currentIndex);

    final tabs = [
      const AppTab(AppIcons.home, 'Home'),
      const AppTab(AppIcons.road, 'Road'),
      AppTab(
        AppIcons.cards,
        'Practice',
        count: due,
        countMeaning: due == 1 ? 'word to review' : 'words to review',
      ),
      const AppTab(AppIcons.me, 'Me'),
    ];

    return Scaffold(
      // Screens reach under the tab bar, and scroll clear of it (see AppPage).
      extendBody: true,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!onPhone)
            AppSideBar(
              tabs: tabs,
              selected: shell.currentIndex,
              onSelected: open,
              slim: size == ScreenSize.tablet,
            ),
          Expanded(
            // From in here, because only the body knows how tall the bar is.
            child: Builder(
              builder: (context) => MediaQuery.removePadding(
                context: context,
                // The sidebar already keeps clear of a camera on that side.
                removeLeft: !onPhone,
                child: shell,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: onPhone
          ? AppTabBar(
              tabs: tabs,
              selected: shell.currentIndex,
              onSelected: open,
            )
          : null,
    );
  }
}
