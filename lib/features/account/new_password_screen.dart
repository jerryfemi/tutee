import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/account_rules.dart';
import 'account_field.dart';
import 'account_page.dart';
import 'not_ready.dart';

/// Where the link in the email leads.
class NewPasswordScreen extends HookWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final first = useTextEditingController();
    final second = useTextEditingController();
    useListenable(first);
    useListenable(second);
    final tried = useState(false);

    final problem = AccountRules.newPasswordProblem(first.text);
    final match = first.text == second.text;

    void save() {
      tried.value = true;
      if (problem == null && match) showAccountsNotReady(context);
    }

    return AccountPage(
      title: 'Choose a new password',
      note:
          'At least ${AccountRules.shortestPassword} characters. Longer is '
          'better.',
      actions: [
        SquishyButton(
          label: 'Save and log in',
          icon: AppIcons.next,
          onPressed: save,
        ),
      ],
      children: [
        AccountField(
          kind: FieldKind.newPassword,
          label: 'New password',
          controller: first,
          problem: tried.value ? problem : null,
        ),
        AccountField(
          kind: FieldKind.newPassword,
          label: 'Type it again',
          controller: second,
          problem: tried.value && !match ? "They don't match yet." : null,
          onDone: save,
        ),
        if (problem == null && match) ...[
          const SizedBox(height: AppSpace.xs),
          const RowTile(
            leading: RowBadge.done(),
            title: 'They match.',
            tone: RowTone.done,
          ),
        ],
      ],
    );
  }
}
