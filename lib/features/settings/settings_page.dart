import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/page_header.dart';
import '../../core/widgets/phone_page.dart';

/// A page opened from Settings.
class SettingsPage extends StatelessWidget {
  const SettingsPage(this.title, {super.key, required this.children});

  final String title;

  /// One under the other, with room between them.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhonePage(
        children: [
          PageHeader(title),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.phoneGutter,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpace.md,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

/// A white block on a settings page.
class SettingsCard extends StatelessWidget {
  const SettingsCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpace.phoneGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
