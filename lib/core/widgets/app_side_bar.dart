import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'app_tab.dart';
import 'focus_ring.dart';
import 'wordmark.dart';

/// The tab bar of a wide screen, down the left side. [slim] puts the labels
/// under the icons.
class AppSideBar extends StatelessWidget {
  const AppSideBar({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelected,
    this.slim = false,
  });

  final List<AppTab> tabs;
  final int selected;
  final ValueChanged<int> onSelected;
  final bool slim;

  static const _slim = 96.0;
  static const _full = 240.0;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: SafeArea(
        right: false,
        child: SizedBox(
          width: slim ? _slim : _full,
          // A phone held sideways is not always tall enough.
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: slim ? AppSpace.md : AppSpace.lg,
              vertical: AppSpace.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: slim ? 0 : AppSpace.md,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: slim ? Alignment.center : Alignment.centerLeft,
                    child: const Wordmark(),
                  ),
                ),
                const SizedBox(height: AppSpace.lg),
                for (final (i, tab) in tabs.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpace.sm),
                    child: _Item(
                      key: tab.anchor,
                      tab: tab,
                      on: i == selected,
                      slim: slim,
                      onTap: () => onSelected(i),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The open one is a blue button on its edge, the others lie flat.
class _Item extends StatelessWidget {
  const _Item({
    super.key,
    required this.tab,
    required this.on,
    required this.slim,
    required this.onTap,
  });

  final AppTab tab;
  final bool on;
  final bool slim;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration = still ? Duration.zero : AppMotion.pressRelease;
    final radius = BorderRadius.circular(AppRadius.md);
    final icon = TabIcon(tab, on: on, duration: duration);
    final color = on
        ? AppColors.onPrimary
        : (slim ? AppColors.textMuted : AppColors.text);

    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: on,
        value: tab.waiting,
        child: FocusRing(
          borderRadius: radius,
          child: AnimatedContainer(
            duration: duration,
            decoration: BoxDecoration(
              color: on ? AppColors.primary : AppColors.surface,
              borderRadius: radius,
              boxShadow: [
                BoxShadow(
                  color: on ? AppColors.primaryEdge : AppColors.surface,
                  offset: const Offset(0, AppSpace.xs),
                ),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onTap,
                borderRadius: radius,
                focusColor: Colors.transparent, // the ring shows it
                // Never transparent: Flutter swaps the colour under the mouse
                // at full strength, and transparent is black without its alpha.
                hoverColor: on ? AppColors.primary : AppColors.primarySoft,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: slim ? AppSpace.xs : AppSpace.lg,
                    vertical: slim ? AppSpace.sm : AppSpace.md,
                  ),
                  child: slim
                      ? Column(
                          children: [
                            icon,
                            const SizedBox(height: AppSpace.xs),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                tab.label,
                                style: AppText.tiny.copyWith(color: color),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            icon,
                            const SizedBox(width: AppSpace.md),
                            Expanded(
                              child: Text(
                                tab.label,
                                style: AppText.title.copyWith(color: color),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
