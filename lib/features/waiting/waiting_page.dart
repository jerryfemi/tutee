import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/fill_or_scroll.dart';
import '../../core/widgets/page_top.dart';
import '../../core/widgets/squishy_button.dart';

/// The shape of every screen that waits for a download: a way out at the top,
/// Pompon and his words in the middle, and what the learner can do by the
/// thumb.
class WaitingPage extends StatelessWidget {
  const WaitingPage({
    super.key,
    required this.picture,
    required this.french,
    required this.message,
    this.detail,
    this.actions = const [],
    this.onBlue = false,
    required this.onClose,
  });

  /// Pompon.
  final Widget picture;
  final String french;
  final String message;

  /// What is on its way.
  final Widget? detail;
  final List<Widget> actions;
  final bool onBlue;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: onBlue ? AppColors.primary : AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            PageTop(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                heightFactor: 1,
                child: SquishyIconButton(
                  icon: AppIcons.close,
                  label: 'Close',
                  size: AppSpace.minTouch,
                  variant: onBlue ? SquishyVariant.onBlue : SquishyVariant.soft,
                  onPressed: onClose,
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
                  child: FillOrScroll(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.phoneGutter,
                        0,
                        AppSpace.phoneGutter,
                        AppSpace.xl,
                      ),
                      child: _content(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Center(child: picture),
        const SizedBox(height: AppSpace.xl),
        Text(
          french.withFrenchSpacing,
          style: AppText.heading2.copyWith(
            color: onBlue ? AppColors.onPrimary : null,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.xs),
        Text(
          message,
          style: onBlue
              ? AppText.bodyBold.copyWith(color: AppColors.onPrimary)
              : AppText.body.copyWith(color: AppColors.textMuted),
          textAlign: TextAlign.center,
        ),
        if (detail case final detail?) ...[
          const SizedBox(height: AppSpace.xl),
          detail,
        ],
        const Spacer(),
        for (final action in actions) ...[
          const SizedBox(height: AppSpace.md),
          action,
        ],
      ],
    );
  }
}
