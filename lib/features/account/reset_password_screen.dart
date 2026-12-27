import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import '../../domain/account_rules.dart';
import 'account_field.dart';
import 'account_page.dart';
import 'not_ready.dart';

/// Ask for a link to choose a new password.
class ResetPasswordScreen extends HookWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = useTextEditingController();
    final problem = useState<String?>(null);

    void send() {
      problem.value = AccountRules.emailProblem(email.text);
      if (problem.value == null) showAccountsNotReady(context);
    }

    return AccountPage(
      says: const ('Ça arrive !', 'It happens!'),
      title: 'Reset your password',
      note: "Type your email and we'll send you a link.",
      actions: [
        SquishyButton(
          label: 'Send the link',
          icon: AppIcons.next,
          onPressed: send,
        ),
        TextLink('Back to log in', onPressed: () => context.go('/log-in')),
      ],
      children: [
        AccountField(
          kind: FieldKind.email,
          label: 'Email',
          hint: 'you@mail.com',
          controller: email,
          problem: problem.value,
          onDone: send,
        ),
      ],
    );
  }
}
