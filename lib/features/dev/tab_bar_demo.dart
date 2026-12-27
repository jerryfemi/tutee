import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_tab_bar.dart';

/// The tab bar on its own, to try how it moves.
class TabBarDemo extends HookWidget {
  const TabBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final selected = useState(0);
    return AppTabBar(
      selected: selected.value,
      onSelected: (i) => selected.value = i,
      tabs: const [
        AppTab(AppIcons.home, 'Home'),
        AppTab(AppIcons.road, 'Road'),
        AppTab(
          AppIcons.cards,
          'Practice',
          count: 12,
          countMeaning: 'words to review',
        ),
        AppTab(AppIcons.me, 'Me'),
      ],
    );
  }
}
