import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../text/french_text.dart';
import 'pompon/pompon.dart';
import 'pompon/pompon_orb.dart';
import 'pompon/use_pompon_controller.dart';
import 'squishy_button.dart';

/// Pompon filling in when there is nothing else to show: a short French line,
/// what it means for the learner, and at most one thing to do next.
///
/// Screens that load something should use AsyncView, which picks the right one.
class StatusView extends HookWidget {
  /// Pompon thinks while something loads.
  const StatusView.loading({super.key})
    : french = 'Un instant…',
      message = 'Getting things ready.',
      actionLabel = null,
      actionIcon = null,
      onAction = null,
      busy = true,
      failed = false;

  /// Nothing here yet. Say why, and offer the next step when there is one.
  const StatusView.empty({
    super.key,
    required this.french,
    required this.message,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  }) : busy = false,
       failed = false;

  /// Something failed. While [retrying], Pompon thinks and the button waits.
  const StatusView.error({
    super.key,
    required VoidCallback onRetry,
    bool retrying = false,
  }) : french = 'Oups !',
       message =
           "This didn't load. Try again, and if it keeps happening, "
           'restart the app.',
       actionLabel = 'Try again',
       actionIcon = AppIcons.replay,
       onAction = retrying ? null : onRetry,
       busy = retrying,
       failed = true;

  final String french;
  final String message;
  final String? actionLabel;
  final AppIcons? actionIcon;
  final VoidCallback? onAction;
  final bool busy;
  final bool failed;

  @override
  Widget build(BuildContext context) {
    final pompon = usePomponController();
    useEffect(() {
      // After this frame: the orb rebuilds when the state changes.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        pompon.state = busy ? PomponState.thinking : PomponState.idle;
        pompon.reaction =
            failed && !busy ? PomponReaction.oops : PomponReaction.none;
      });
      return null;
    }, [pompon, busy, failed]);

    return Center(
      // Scrolls when large text or a short screen leaves too little room.
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpace.phoneGutter),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.phoneWidth),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PomponOrb(controller: pompon, size: 200),
              const SizedBox(height: AppSpace.xl),
              Text(
                french.withFrenchSpacing,
                style: AppText.heading2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpace.xs),
              Text(
                message,
                style: AppText.body.copyWith(color: AppColors.textMuted),
                textAlign: TextAlign.center,
              ),
              if (actionLabel case final label?) ...[
                const SizedBox(height: AppSpace.xl),
                SquishyButton(
                  label: label,
                  icon: actionIcon,
                  onPressed: onAction,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
