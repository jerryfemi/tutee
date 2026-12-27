import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import '../settings/settings_page.dart';
import 'account_sheets.dart';

/// The learner's account. Settings links here once there are accounts (6.2).
class AccountScreen extends StatelessWidget {
  const AccountScreen({
    super.key,
    required this.email,
    required this.hasGoogle,
    required this.words,
    required this.onChange,
    required this.onLogOut,
    required this.onDelete,
  });

  final String email;
  final bool hasGoogle;

  /// How many words would be lost with the account.
  final int words;

  /// The email, the password or Google was tapped.
  final VoidCallback onChange;
  final VoidCallback onLogOut;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    Future<void> logOut() async {
      if (await showLogOutSheet(context)) onLogOut();
    }

    Future<void> delete() async {
      if (await showDeleteAccountSheet(context, words: words)) onDelete();
    }

    return SettingsPage(
      'Account',
      children: [
        RowTile(
          leading: const RowBadge(AppIcons.mail),
          title: 'Email',
          note: email,
          onTap: onChange,
        ),
        RowTile(
          leading: const RowBadge(AppIcons.lock),
          title: 'Password',
          note: 'Change it',
          onTap: onChange,
        ),
        RowTile(
          leading: const RowBadge(AppIcons.shield),
          title: 'Google',
          note: hasGoogle ? 'Connected' : 'Not connected',
          onTap: onChange,
        ),
        const SizedBox(height: AppSpace.sm),
        SquishyButton(
          label: 'Log out',
          variant: SquishyVariant.soft,
          onPressed: logOut,
        ),
        TextLink(
          'Delete my account',
          color: AppColors.accentText,
          onPressed: delete,
        ),
      ],
    );
  }
}
