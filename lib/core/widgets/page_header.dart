import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'squishy_button.dart';

/// The top of a screen that was opened from another: back, its name, and
/// sometimes something small at the end.
class PageHeader extends StatelessWidget {
  const PageHeader(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  /// A page opened by its address, or straight from the welcome, has nothing
  /// under it. Home is there instead.
  static void _back(BuildContext context) => Navigator.canPop(context)
      ? Navigator.maybePop(context)
      : GoRouter.maybeOf(context)?.go('/');

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.phoneGutter,
          AppSpace.phoneGutter,
          AppSpace.phoneGutter,
          AppSpace.md,
        ),
        child: Row(
          children: [
            SquishyIconButton(
              icon: AppIcons.back,
              label: 'Back',
              size: AppSpace.minTouch,
              onPressed: () => _back(context),
            ),
            const SizedBox(width: AppSpace.md),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(title, style: AppText.heading2),
              ),
            ),
            if (trailing case final trailing?) ...[
              const SizedBox(width: AppSpace.sm),
              trailing,
            ],
          ],
        ),
      ),
    );
  }
}
