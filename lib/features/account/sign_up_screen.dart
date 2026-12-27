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

/// Make an account, to keep progress on every device.
class SignUpScreen extends HookWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final name = useTextEditingController();
    final email = useTextEditingController();
    final password = useTextEditingController();
    final problems = useState<({String? email, String? password})>(
      (email: null, password: null),
    );

    void signUp() {
      final found = (
        email: AccountRules.emailProblem(email.text),
        password: AccountRules.newPasswordProblem(password.text),
      );
      problems.value = found;
      if (found == (email: null, password: null)) showAccountsNotReady(context);
    }

    void logIn() => context.pushReplacement('/log-in');

    return AccountPage(
      trailing: TextLink('Log in', onPressed: logIn),
      says: const ("On s'inscrit ?", 'Shall we sign you up?'),
      title: 'Create your account',
      actions: [
        SquishyButton(
          label: 'Create account',
          icon: AppIcons.next,
          onPressed: signUp,
        ),
        TextLink('I already have an account', onPressed: logIn),
      ],
      children: [
        GoogleChoice(onPressed: () => showAccountsNotReady(context)),
        AccountField(
          kind: FieldKind.name,
          label: 'First name',
          hint: 'What should Pompon call you?',
          controller: name,
        ),
        AccountField(
          kind: FieldKind.email,
          label: 'Email',
          hint: 'you@mail.com',
          controller: email,
          problem: problems.value.email,
        ),
        AccountField(
          kind: FieldKind.newPassword,
          label: 'Password',
          hint: 'At least ${AccountRules.shortestPassword} characters',
          controller: password,
          problem: problems.value.password,
          onDone: signUp,
        ),
      ],
    );
  }
}
