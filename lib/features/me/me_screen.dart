import 'package:flutter/material.dart';

import '../../core/widgets/status_view.dart';

/// The learner's own page. Its settings come in step 4.6.
class MeScreen extends StatelessWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: StatusView.empty(
          french: 'Bientôt !',
          message: 'Your settings are on their way.',
        ),
      ),
    );
  }
}
