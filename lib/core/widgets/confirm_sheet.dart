import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import 'pompon/pompon.dart';
import 'pompon/standing_pompon.dart';
import 'squishy_button.dart';
import 'text_link.dart';

/// Pompon asks before doing something the learner may not have meant. True
/// only when they pick [confirmLabel]; staying is the main button. He is sad
/// that they may go, and cheers up as the sheet closes if they stay.
Future<bool> showConfirmSheet(
  BuildContext context, {
  required String title,
  required String message,
  required String stayLabel,
  required String confirmLabel,
}) async {
  final confirmed = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true, // as tall as it needs, even with large text
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: AppLayout.phoneWidth),
    builder: (context) => HookBuilder(builder: (context) {
      final staying = useState(false);
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(AppSpace.phoneGutter, AppSpace.md,
              AppSpace.phoneGutter, AppSpace.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: AppSpace.minTouch,
                height: AppSpace.xs,
                decoration: BoxDecoration(
                  color: AppColors.iconButtonEdge,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
              ),
              const SizedBox(height: AppSpace.lg),
              StandingPompon(
                height: 108,
                reaction: staying.value
                    ? PomponReaction.happy
                    : PomponReaction.sad,
              ),
              const SizedBox(height: AppSpace.xs),
              Text(title, style: AppText.heading2, textAlign: TextAlign.center),
              const SizedBox(height: AppSpace.xs),
              Text(
                message,
                style: AppText.note.copyWith(color: AppColors.textMuted),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpace.lg),
              SquishyButton(
                label: stayLabel,
                onPressed: () {
                  staying.value = true;
                  Navigator.pop(context, false);
                },
              ),
              const SizedBox(height: AppSpace.sm),
              TextLink(
                confirmLabel,
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          ),
        ),
      );
    }),
  );
  return confirmed ?? false;
}
