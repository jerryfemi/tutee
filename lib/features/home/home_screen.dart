import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/squishy_button.dart';

/// Temporary home: one big Continue button plus quick links.
/// The designed Home screen (today's plan, streak) replaces this in Phase 2.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _pompon = PomponController();

  @override
  void dispose() {
    _pompon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                Center(child: PomponOrb(controller: _pompon, size: 220)),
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
                  icon: Icons.play_arrow_rounded,
                  onPressed: () => context.push('/unit/$currentUnit'),
                ),
                const SizedBox(height: AppSpace.md),
                SquishyButton(
                  label: 'Talk with Pompon',
                  icon: Icons.mic_rounded,
                  variant: SquishyVariant.soft,
                  onPressed: () => context.push('/unit/$currentUnit/tutor'),
                ),
                const SizedBox(height: AppSpace.md),
                SquishyButton(
                  label: 'Review words',
                  icon: Icons.style_rounded,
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
