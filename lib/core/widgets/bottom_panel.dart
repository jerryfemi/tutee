import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// The white sheet along the bottom of a full screen, such as a drill's answers.
class BottomPanel extends StatelessWidget {
  const BottomPanel({
    super.key,
    this.side = AppSpace.phoneGutter,
    required this.child,
  });

  /// The empty edge left and right.
  final double side;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: side,
        vertical: AppSpace.phoneGutter,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      child: child,
    );
  }
}
