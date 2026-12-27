import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/async_view.dart';
import 'review_player.dart';

/// Loads the words that are due, then reviews them.
class ReviewScreen extends ConsumerWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void leave() => context.canPop() ? context.pop() : context.go('/practice');

    return Scaffold(
      backgroundColor: AppColors.primarySoft,
      body: AsyncView(
        value: ref.watch(lessonItemsProvider),
        onRetry: () => ref.invalidate(lessonItemsProvider),
        builder: (items) => AsyncView(
          value: ref.watch(cardsProvider),
          onRetry: () => ref.invalidate(cardsProvider),
          builder: (cards) => AsyncView(
            value: ref.watch(progressProvider),
            onRetry: () => ref.invalidate(progressProvider),
            builder: (progress) => ReviewPlayer(
              cards: cards,
              items: items,
              progress: progress,
              onLeave: leave,
            ),
          ),
        ),
      ),
    );
  }
}
