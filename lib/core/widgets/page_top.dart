import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// The top of a full screen: a way out, the progress. As wide as the two halves
/// under it.
class PageTop extends StatelessWidget {
  const PageTop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppLayout.desktopMaxContent,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenSize.of(context).gutter,
            vertical: AppSpace.phoneGutter,
          ),
          child: child,
        ),
      ),
    );
  }
}
