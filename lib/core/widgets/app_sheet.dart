import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Slides a white sheet up from the bottom. As tall as [builder] needs, and
/// it scrolls when large text needs more than the screen.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      // Over the tab bar too.
      useRootNavigator: true,
      constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSpace.phoneGutter,
            AppSpace.md,
            AppSpace.phoneGutter,
            AppSpace.lg + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(child: _Handle()),
              const SizedBox(height: AppSpace.lg),
              builder(context),
            ],
          ),
        ),
      ),
    );

class _Handle extends StatelessWidget {
  const _Handle();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpace.minTouch,
      height: AppSpace.xs,
      decoration: BoxDecoration(
        color: AppColors.iconButtonEdge,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }
}
