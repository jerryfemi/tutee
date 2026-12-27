import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/form_page.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/speech_bubble.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/wordmark.dart';

/// The shape of every sign up and log in page: Pompon says something, then
/// what to fill in, and the buttons at the bottom.
class AccountPage extends StatelessWidget {
  const AccountPage({
    super.key,
    this.trailing,
    this.says,
    required this.title,
    this.note,
    required this.children,
    required this.actions,
  });

  /// The way to the other page, beside the name of the app. Without it there
  /// is a back button.
  final Widget? trailing;

  /// What Pompon says, in French and English. Null leaves him out.
  final (String, String)? says;
  final String title;
  final String? note;
  final List<Widget> children;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AutofillGroup(
        child: FormPage(
          header: trailing == null
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: SquishyIconButton(
                    icon: AppIcons.back,
                    label: 'Back',
                    size: AppSpace.minTouch,
                    onPressed: () => context.canPop()
                        ? context.pop()
                        : context.go('/log-in'),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(child: Wordmark()),
                    Flexible(child: trailing!),
                  ],
                ),
          actions: actions,
          children: [
            if (says case (final french, final english)?) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const ExcludeSemantics(child: StandingPompon(height: 96)),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpace.lg),
                      child: SpeechBubble.line(french, english),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpace.lg),
            ],
            Semantics(
              header: true,
              child: Text(title, style: AppText.heading2),
            ),
            if (note case final note?)
              Text(
                note,
                style: AppText.note.copyWith(color: AppColors.textMuted),
              ),
            const SizedBox(height: AppSpace.md),
            ...children,
          ],
        ),
      ),
    );
  }
}
