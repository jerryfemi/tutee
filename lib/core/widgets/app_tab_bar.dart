import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'focus_ring.dart';

class AppTab {
  const AppTab(this.icon, this.label, {this.count = 0, this.countMeaning = ''});

  final AppIcons icon;
  final String label;

  /// Shown in a small badge when there is anything waiting.
  final int count;

  /// What [count] counts, for screen readers.
  final String countMeaning;
}

/// A floating white bar. The open tab sits on a round blue button that stands
/// out of the bar and springs across to the next one.
class AppTabBar extends StatelessWidget {
  const AppTabBar({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelected,
  });

  final List<AppTab> tabs;
  final int selected;
  final ValueChanged<int> onSelected;

  static const _height = 68.0;

  /// How far the button stands out above the bar.
  static const _rise = 16.0;
  static const _button = 56.0;
  static const _edge = 5.0;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration = still ? Duration.zero : AppMotion.tabSlide;
    final below = MediaQuery.viewPaddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpace.lg,
        0,
        AppSpace.lg,
        max(below, AppSpace.lg),
      ),
      child: Align(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.phoneWidth),
          child: SizedBox(
            height: _rise + _height,
            child: LayoutBuilder(
              builder: (context, box) {
                final each = box.maxWidth / tabs.length;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Positioned.fill(top: _rise, child: _Bar()),
                    AnimatedPositioned(
                      duration: duration,
                      curve: AppMotion.spring,
                      left: each * (selected + 0.5) - _button / 2,
                      top: 0,
                      child: const _Button(),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (i, tab) in tabs.indexed)
                          Expanded(
                            child: _Tab(
                              tab: tab,
                              on: i == selected,
                              duration: duration,
                              onTap: () => onSelected(i),
                            ),
                          ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: const [
          BoxShadow(color: AppColors.iconButtonEdge, offset: Offset(0, 4)),
          ...AppShadows.float,
        ],
      ),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppTabBar._button,
      height: AppTabBar._button,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryEdge,
            offset: Offset(0, AppTabBar._edge),
          ),
        ],
      ),
    );
  }
}

class _Tab extends HookWidget {
  const _Tab({
    required this.tab,
    required this.on,
    required this.duration,
    required this.onTap,
  });

  final AppTab tab;
  final bool on;
  final Duration duration;
  final VoidCallback onTap;

  static const _icon = 26.0;

  @override
  Widget build(BuildContext context) {
    final pressed = useState(false);
    // In the middle of the button, or of the space above the label.
    final iconTop = on
        ? (AppTabBar._button - _icon) / 2
        : AppTabBar._rise + AppSpace.md;

    return MergeSemantics(
      child: Semantics(
        selected: on,
        value: tab.count > 0 ? '${tab.count} ${tab.countMeaning}' : null,
        child: FocusRing(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: InkWell(
            onTap: () {
              HapticFeedback.selectionClick();
              onTap();
            },
            onHighlightChanged: (down) => pressed.value = down,
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                AnimatedPositioned(
                  duration: duration,
                  curve: AppMotion.spring,
                  top: iconTop,
                  child: AnimatedScale(
                    scale: pressed.value ? 0.85 : 1,
                    duration: AppMotion.pressRelease,
                    child: _icons(),
                  ),
                ),
                Positioned(
                  bottom: AppSpace.sm,
                  child: Text(
                    tab.label,
                    // The bar can't grow with the text.
                    textScaler: MediaQuery.textScalerOf(
                      context,
                    ).clamp(maxScaleFactor: 1.2),
                    style: AppText.tiny.copyWith(
                      color: on ? AppColors.primaryText : AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _icons() => Badge(
    isLabelVisible: tab.count > 0 && !on,
    backgroundColor: AppColors.accent,
    textColor: AppColors.text,
    textStyle: AppText.tiny,
    label: ExcludeSemantics(
      child: Text(
        tab.count > 99 ? '99+' : '${tab.count}',
        textScaler: TextScaler.noScaling,
      ),
    ),
    child: TweenAnimationBuilder(
      tween: ColorTween(
        end: on ? AppColors.onPrimary : AppColors.textMuted,
      ),
      duration: duration,
      builder: (context, color, _) =>
          AppIcon(tab.icon, size: _icon, color: color),
    ),
  );
}
