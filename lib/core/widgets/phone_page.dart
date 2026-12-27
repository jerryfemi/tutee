import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// A scrolling screen that keeps its phone shape in the middle of a wide one.
/// It starts under the status bar, so the first child can colour behind it.
class PhonePage extends StatelessWidget {
  const PhonePage({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
        child: SingleChildScrollView(
          // Room at the end for a phone's own bar, or the tab bar.
          padding: EdgeInsets.only(
            bottom: AppSpace.xl + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }
}
