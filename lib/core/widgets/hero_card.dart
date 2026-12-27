import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// The one strong block of colour on a screen, such as Continue on Home.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    this.color = AppColors.primary,
    required this.children,
  });

  final Color color;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpace.phoneGutter),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
