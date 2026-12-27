import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/status_view.dart';

/// Spaced-repetition review (lesson words, top 1,000 words, slang, mistakes).
/// Finished lessons already add their cards (cardsProvider), and the scheduling
/// is ready in domain/srs/sm2.dart. Showing them comes in step 4.4.
class ReviewScreen extends ConsumerWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUnit =
        ref.watch(progressProvider).value?.currentUnitId ?? 'a1-u01';
    return Scaffold(
      appBar: AppBar(title: const Text('Review')),
      body: StatusView.empty(
        french: 'Rien à réviser !',
        message: 'Words from your lessons will come back here for practice.',
        actionLabel: 'Go to your lessons',
        actionIcon: AppIcons.play,
        onAction: () => context.push('/unit/$currentUnit'),
      ),
    );
  }
}
