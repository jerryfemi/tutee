import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import '../../domain/account_rules.dart';
import 'account_field.dart';
import 'account_page.dart';
import 'google_choice.dart';
import 'not_ready.dart';

/// Welcome back.
class LogInScreen extends HookWidget {
  const LogInScreen({super.key, this.wrongPassword = false});

  /// The email is known, but the password isn't the one.
  final bool wrongPassword;

  @override
  Widget build(BuildContext context) {
    final email = useTextEditingController();
    final password = useTextEditingController();
    final emailProblem = useState<String?>(null);
    final passwordProblem = useState(
      wrongPassword ? "That password doesn't match. Try again, or reset it." : null,
    );

    void logIn() {
      emailProblem.value = AccountRules.emailProblem(email.text);
      passwordProblem.value = password.text.isEmpty
          ? 'We need your password.'
          : null;
      if (emailProblem.value == null && passwordProblem.value == null) {
        showAccountsNotReady(context);
      }
    }

    void signUp() => context.pushReplacement('/sign-up');

    return AccountPage(
      trailing: TextLink('Sign up', onPressed: signUp),
      says: const ('Re-bonjour !', 'Welcome back!'),
      title: 'Log in',
      actions: [
        SquishyButton(label: 'Log in', icon: AppIcons.next, onPressed: logIn),
        TextLink('Create an account', onPressed: signUp),
      ],
      children: [
        GoogleChoice(onPressed: () => showAccountsNotReady(context)),
        AccountField(
          kind: FieldKind.email,
          label: 'Email',
          hint: 'you@mail.com',
          controller: email,
          problem: emailProblem.value,
        ),
        AccountField(
          kind: FieldKind.password,
          label: 'Password',
          controller: password,
          problem: passwordProblem.value,
          onDone: logIn,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextLink(
            'Forgot password?',
            onPressed: () => context.push('/reset-password'),
          ),
        ),
      ],
    );
  }
}
