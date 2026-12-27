import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../core/widgets/row_tile.dart';
import '../account/account_screen.dart';
import '../account/check_email_screen.dart';
import '../account/log_in_screen.dart';
import '../account/not_ready.dart';

/// The account pages. The app doesn't link to them yet, because there is no
/// backend to log in to (step 6.2).
class AccountDemo extends StatelessWidget {
  const AccountDemo({super.key});

  static const _email = 'ada@mail.com';

  @override
  Widget build(BuildContext context) {
    void notReady() => showAccountsNotReady(context);
    void show(Widget page) =>
        Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        for (final (title, open) in <(String, VoidCallback)>[
          ('Sign up', () => context.push('/sign-up')),
          ('Log in', () => context.push('/log-in')),
          (
            'Log in, wrong password',
            () => show(const LogInScreen(wrongPassword: true)),
          ),
          ('Reset password', () => context.push('/reset-password')),
          (
            'Check your email',
            () => show(CheckEmailScreen(email: _email, onAgain: notReady)),
          ),
          ('New password', () => context.push('/new-password')),
          (
            'Account',
            () => show(
              AccountScreen(
                email: _email,
                hasGoogle: false,
                words: 9,
                onChange: notReady,
                onLogOut: notReady,
                onDelete: notReady,
              ),
            ),
          ),
        ])
          RowTile(title: title, onTap: open),
      ],
    );
  }
}
