import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';

/// What an [AccountField] is for. It decides the icon, the keyboard, and what
/// the phone offers to fill in.
enum FieldKind {
  name(AppIcons.me, TextInputType.name, AutofillHints.givenName),
  email(AppIcons.mail, TextInputType.emailAddress, AutofillHints.email),
  password(
    AppIcons.lock,
    TextInputType.visiblePassword,
    AutofillHints.password,
  ),
  newPassword(
    AppIcons.lock,
    TextInputType.visiblePassword,
    AutofillHints.newPassword,
  );

  const FieldKind(this.icon, this.keyboard, this.autofill);

  final AppIcons icon;
  final TextInputType keyboard;
  final String autofill;

  bool get isSecret => this == password || this == newPassword;
}

/// One line to fill in, with its name above and what to fix below.
class AccountField extends HookWidget {
  const AccountField({
    super.key,
    required this.kind,
    required this.label,
    required this.controller,
    this.hint,
    this.problem,
    this.onDone,
  });

  final FieldKind kind;
  final String label;
  final TextEditingController controller;
  final String? hint;

  /// What to fix, if anything.
  final String? problem;

  /// Enter on the last field. The others go on to the next one.
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context) {
    final hidden = useState(kind.isSecret);

    Widget slot(Widget child) => SizedBox.square(
      dimension: AppSpace.minTouch,
      child: Center(child: child),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The field says it to screen readers.
          ExcludeSemantics(child: Text(label, style: AppText.label)),
          const SizedBox(height: AppSpace.xs),
          Semantics(
            label: label,
            child: TextField(
              controller: controller,
              obscureText: hidden.value,
              keyboardType: kind.keyboard,
              autofillHints: [kind.autofill],
              autocorrect: false,
              enableSuggestions: !kind.isSecret,
              textCapitalization: kind == FieldKind.name
                  ? TextCapitalization.words
                  : TextCapitalization.none,
              textInputAction: onDone == null
                  ? TextInputAction.next
                  : TextInputAction.done,
              onSubmitted: onDone == null ? null : (_) => onDone!(),
              style: AppText.bodyBold,
              decoration: InputDecoration(
                hintText: hint,
                errorText: problem,
                errorMaxLines: 3,
                errorStyle: AppText.caption.copyWith(
                  color: AppColors.accentText,
                ),
                errorBorder: _border(AppColors.accentText),
                focusedErrorBorder: _border(AppColors.accentText),
                prefixIcon: slot(
                  AppIcon(kind.icon, size: 22, color: AppColors.textMuted),
                ),
                suffixIcon: kind.isSecret
                    ? IconButton(
                        tooltip: hidden.value
                            ? 'Show the password'
                            : 'Hide the password',
                        icon: AppIcon(
                          hidden.value ? AppIcons.eye : AppIcons.eyeOff,
                          size: 22,
                          color: AppColors.textMuted,
                        ),
                        onPressed: () => hidden.value = !hidden.value,
                      )
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadius.md),
    borderSide: BorderSide(color: color, width: 2),
  );
}
