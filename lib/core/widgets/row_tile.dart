import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'focus_ring.dart';

enum RowTone { plain, done, coral }

/// A white row: something round, a title over a note, and what is at the end.
/// Pressable rows get a chevron unless [trailing] says otherwise.
class RowTile extends StatelessWidget {
  const RowTile({
    super.key,
    this.leading,
    required this.title,
    this.note,
    this.trailing,
    this.onTap,
    this.tone = RowTone.plain,
    this.muted = false,
    this.outlined = false,
  });

  /// Usually a RowBadge.
  final Widget? leading;
  final String title;
  final String? note;
  final Widget? trailing;
  final VoidCallback? onTap;
  final RowTone tone;

  /// For rows that aren't open yet.
  final bool muted;

  /// Marks the row the learner is on.
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final (background, noteColor) = switch (tone) {
      RowTone.plain => (AppColors.surface, AppColors.textMuted),
      RowTone.done => (AppColors.successSoft, AppColors.successText),
      RowTone.coral => (AppColors.accentSoft, AppColors.textMuted),
    };
    final radius = BorderRadius.circular(AppRadius.md);
    final end = trailing ??
        (onTap == null
            ? null
            : const AppIcon(
                AppIcons.chevron,
                size: 20,
                color: AppColors.textMuted,
              ));

    return MergeSemantics(
      child: FocusRing(
        borderRadius: radius,
        child: Material(
          color: background,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: outlined
                ? const BorderSide(color: AppColors.primary, width: 2)
                : BorderSide.none,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            focusColor: Colors.transparent, // the ring shows it
            highlightColor: AppColors.focusFill,
            hoverColor: AppColors.primarySoft,
            child: Semantics(
              button: onTap != null,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpace.lg,
                  vertical: AppSpace.md,
                ),
                child: Row(
                  children: [
                    if (leading case final leading?) ...[
                      leading,
                      const SizedBox(width: AppSpace.md),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppText.title.copyWith(
                              color: muted ? AppColors.textMuted : null,
                            ),
                          ),
                          if (note case final note?)
                            Text(
                              note,
                              style: AppText.caption.copyWith(color: noteColor),
                            ),
                        ],
                      ),
                    ),
                    if (end != null) ...[
                      const SizedBox(width: AppSpace.sm),
                      end,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
