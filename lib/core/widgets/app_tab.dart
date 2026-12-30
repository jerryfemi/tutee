import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';

/// One of the main screens, as both the tab bar and the sidebar show it.
class AppTab {
  const AppTab(
    this.icon,
    this.label, {
    this.count = 0,
    this.countMeaning = '',
    this.anchor,
  });

  final AppIcons icon;
  final String label;

  /// Shown in a small badge when there is anything waiting.
  final int count;

  /// What [count] counts, for screen readers.
  final String countMeaning;

  /// Goes on the tab itself, wherever it is, so that something can point at it.
  final Key? anchor;

  /// Read out after [label]. Null when nothing is waiting.
  String? get waiting => count > 0 ? '$count $countMeaning' : null;
}

/// A tab's icon, with its badge while the tab is closed.
class TabIcon extends StatelessWidget {
  const TabIcon(this.tab, {super.key, required this.on, required this.duration});

  final AppTab tab;
  final bool on;
  final Duration duration;

  static const size = 26.0;

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      TweenAnimationBuilder(
        tween: ColorTween(end: on ? AppColors.onPrimary : AppColors.textMuted),
        duration: duration,
        builder: (context, color, _) =>
            AppIcon(tab.icon, size: size, color: color),
      ),
      // It pops away when the last word is reviewed.
      PositionedDirectional(
        start: size / 2,
        top: -AppSpace.sm,
        child: AnimatedSwitcher(
          duration: duration,
          switchInCurve: Curves.easeOutBack,
          switchOutCurve: Curves.easeOutBack,
          transitionBuilder: (child, size) =>
              ScaleTransition(scale: size, child: child),
          child: tab.count == 0 || on
              ? const SizedBox.shrink()
              : Badge(
                  backgroundColor: AppColors.accent,
                  textColor: AppColors.text,
                  textStyle: AppText.tiny,
                  label: ExcludeSemantics(
                    child: Text(
                      tab.count > 99 ? '99+' : '${tab.count}',
                      textScaler: TextScaler.noScaling,
                    ),
                  ),
                ),
        ),
      ),
    ],
  );
}
