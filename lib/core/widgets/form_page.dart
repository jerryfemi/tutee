import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'fill_or_scroll.dart';

/// A page that asks for something, with its buttons at the bottom by the
/// thumb. When there is too much for the screen, it all scrolls.
class FormPage extends StatelessWidget {
  const FormPage({
    super.key,
    required this.header,
    required this.children,
    required this.actions,
  });

  final Widget header;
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
              padding: const EdgeInsets.fromLTRB(
                AppSpace.phoneGutter,
                AppSpace.phoneGutter,
                AppSpace.phoneGutter,
                AppSpace.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  header,
                  const SizedBox(height: AppSpace.phoneGutter),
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
