import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/confirm_sheet.dart';
import '../../core/widgets/squishy_button.dart';

/// True when the learner really wants to log out.
Future<bool> showLogOutSheet(BuildContext context) => showConfirmSheet(
  context,
  title: 'Log out?',
  message: 'Your progress is saved. À bientôt !',
  stayLabel: 'Stay',
  confirmLabel: 'Log out',
);

/// True when the learner really wants to delete everything. [words] is how
/// many they would lose.
Future<bool> showDeleteAccountSheet(
  BuildContext context, {
  required int words,
}) async {
  final sure = await showAppSheet<bool>(
    context,
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: AppColors.accentSoft,
              shape: BoxShape.circle,
            ),
            child: const AppIcon(
              AppIcons.warning,
              size: 32,
              color: AppColors.accentText,
            ),
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Text(
          'Delete your account?',
          style: AppText.heading2,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.xs),
        Text(
          'This removes ${words == 1 ? 'your word' : 'your $words words'}, '
          "your streak and your progress. It can't be undone.",
          style: AppText.note.copyWith(color: AppColors.textMuted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(
          label: 'Keep my account',
          onPressed: () => Navigator.pop(context, false),
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Delete everything',
          variant: SquishyVariant.coral,
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    ),
  );
  return sure ?? false;
}
