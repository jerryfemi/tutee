import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../core/icons/app_icons.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_side_bar.dart';
import '../../core/widgets/app_tab.dart';
import '../../core/widgets/app_tab_bar.dart';
import '../../core/widgets/motion/flight_area.dart';
import '../../core/widgets/pompon/tab_pompon.dart';

/// The tab bar on its own, to try how it moves, and the sidebar in both sizes.
class TabBarDemo extends HookWidget {
  const TabBarDemo({super.key});

  static const _places = [
    Alignment.bottomRight,
    Alignment.bottomLeft,
    Alignment.topRight,
  ];

  @override
  Widget build(BuildContext context) {
    final selected = useState(0);
    void open(int i) => selected.value = i;
    const tabs = [
        AppTab(AppIcons.home, 'Home'),
        AppTab(AppIcons.road, 'Road'),
        AppTab(
          AppIcons.cards,
          'Practice',
          count: 12,
          countMeaning: 'words to review',
        ),
        AppTab(AppIcons.me, 'Me'),
    ];
    return Column(
      children: [
        // Him running between the tabs. On Me he is gone.
        SizedBox(
          height: 160,
          child: FlightArea(
            child: Stack(
              fit: StackFit.expand,
              children: [
                for (final (i, place) in _places.indexed)
                  if (i == selected.value)
                    Align(alignment: place, child: const TabPompon(height: 90)),
              ],
            ),
          ),
        ),
        AppTabBar(selected: selected.value, onSelected: open, tabs: tabs),
        const SizedBox(height: AppSpace.lg),
        SizedBox(
          height: 400,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              height: 400,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final slim in [true, false]) ...[
                    if (!slim) const SizedBox(width: AppSpace.lg),
                    AppSideBar(
                      selected: selected.value,
                      onSelected: open,
                      tabs: tabs,
                      slim: slim,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
