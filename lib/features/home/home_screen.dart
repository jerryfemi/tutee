import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/pompon/use_pompon_controller.dart';
import '../../core/widgets/squishy_button.dart';

/// Temporary home: one big Continue button plus quick links.
/// The designed Home screen (today's plan, streak) replaces this in Phase 4.
class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pompon = usePomponController();
    final progress = ref.watch(progressProvider).value;
    final currentUnit = progress?.currentUnitId ?? 'a1-u01';
    final lessonsDone = progress?.completedLessonIds.length ?? 0;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppLayout.phoneWidth + 40),
            child: ListView(
              padding: const EdgeInsets.all(AppSpace.phoneGutter),
              children: [
                const SizedBox(height: AppSpace.xl),
                Center(child: PomponOrb(controller: pompon, size: 220)),
                const SizedBox(height: AppSpace.lg),
                Text('Bonjour !',
                    style: AppText.heading1, textAlign: TextAlign.center),
                const SizedBox(height: AppSpace.xs),
                Text(
                  lessonsDone == 0
                      ? "Let's speak some French today."
                      : '$lessonsDone lessons done. On continue ?',
                  style: AppText.body.copyWith(color: AppColors.textMuted),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpace.xxl),
                SquishyButton(
                  label: 'Continue learning',
                  icon: AppIcons.play,
                  onPressed: () => context.push('/unit/$currentUnit'),
                ),
                const SizedBox(height: AppSpace.md),
                SquishyButton(
                  label: 'Talk with Pompon',
                  icon: AppIcons.mic,
                  variant: SquishyVariant.soft,
                  onPressed: () => context.push('/unit/$currentUnit/tutor'),
                ),
                const SizedBox(height: AppSpace.md),
                SquishyButton(
                  label: 'Review words',
                  icon: AppIcons.cards,
                  variant: SquishyVariant.soft,
                  onPressed: () => context.push('/review'),
                ),
                const SizedBox(height: AppSpace.lg),
                TextButton(
                  onPressed: () => context.push('/syllabus'),
                  child: Text('See the whole road to C2',
                      style: AppText.label.copyWith(color: AppColors.primaryText)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
