import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'fill_or_scroll.dart';

/// A page that asks for something, with its buttons at the bottom by the
/// thumb. When there is too much for the screen, it all scrolls.
class FormPage extends StatelessWidget {
  const FormPage({
    super.key,
    this.header,
    required this.children,
    required this.actions,
  });

  /// Scrolls with the rest. Null when the page has its own above this.
  final Widget? header;
  final List<Widget> children;

  /// The main button, and sometimes a quiet one under it.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
          child: FillOrScroll(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpace.phoneGutter,
                header == null ? 0 : AppSpace.phoneGutter,
                AppSpace.phoneGutter,
                AppSpace.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (header case final header?) ...[
                    header,
                    const SizedBox(height: AppSpace.phoneGutter),
                  ],
                  ...children,
                  const Spacer(),
                  const SizedBox(height: AppSpace.lg),
                  ...actions,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
