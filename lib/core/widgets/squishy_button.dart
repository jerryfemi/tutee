import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'focus_ring.dart';

/// Colour variants from the design guide.
enum SquishyVariant {
  primary,
  coral,
  soft,

  /// White, for a blue screen.
  onBlue,

  /// White, for a coral screen.
  onCoral,
}

class _Palette {
  const _Palette(this.face, this.edge, this.content);
  final Color face;
  final Color edge;
  final Color content;
}

_Palette _paletteFor(SquishyVariant v) => switch (v) {
      SquishyVariant.primary =>
        const _Palette(AppColors.primary, AppColors.primaryEdge, AppColors.onPrimary),
      // Coral always carries dark text: white on coral fails contrast (2.8:1).
      SquishyVariant.coral =>
        const _Palette(AppColors.accent, AppColors.accentEdge, AppColors.text),
      SquishyVariant.soft =>
        const _Palette(AppColors.surface, AppColors.iconButtonEdge, AppColors.primaryText),
      SquishyVariant.onBlue =>
        const _Palette(AppColors.surface, AppColors.primaryEdge, AppColors.primaryText),
      SquishyVariant.onCoral =>
        const _Palette(AppColors.surface, AppColors.accentEdge, AppColors.text),
    };

/// The pressable surface behind every squishy control: a face sitting on a
/// solid darker edge. Pressing shrinks the edge to 1px and moves the face
/// down; releasing springs it back. With "reduce motion" on, it doesn't move.
///
/// It can also be reached with Tab and pressed with Enter or Space.
class SquishyPressable extends HookWidget {
  const SquishyPressable({
    super.key,
    required this.child,
    required this.onPressed,
    required this.face,
    required this.edgeColor,
    required this.borderRadius,
    this.borderColor,
    this.fadeWhenDisabled = true,
    this.edge = 6,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final Color face;
  final Color edgeColor;
  final BorderRadius borderRadius;

  /// A 2px outline around the face, for light tiles on a light background.
  final Color? borderColor;

  /// Off for things that stop being pressable but keep their meaning, such as
  /// an answered option.
  final bool fadeWhenDisabled;

  /// Resting edge height: 6 for buttons, 4 for icon buttons.
  final double edge;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final down = useState(false);
    final enabled = onPressed != null;
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final faded = !enabled && fadeWhenDisabled;
    final travel = edge - 1; // edge shrinks to 1px
    final pressed = down.value && enabled;
    final offset = (pressed && !reduceMotion) ? travel : 0.0;
    final edgeNow = (pressed && !reduceMotion) ? 1.0 : edge;
    final duration = pressed ? AppMotion.pressDown : AppMotion.pressRelease;

    final faceNow = faded
        ? Color.lerp(face, AppColors.bg, 0.55)!
        : (pressed && reduceMotion)
            ? Color.lerp(face, edgeColor, 0.35)!
            : face;

    void press() {
      HapticFeedback.lightImpact();
      onPressed!();
    }

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      child: FocusRing(
        borderRadius: borderRadius,
        child: FocusableActionDetector(
          enabled: enabled,
          mouseCursor:
              enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) => press(),
            ),
            // What Enter sends on the web.
            ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
              onInvoke: (_) => press(),
            ),
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (_) => down.value = enabled,
            onTapUp: (_) => down.value = false,
            onTapCancel: () => down.value = false,
            onTap: enabled ? press : null,
            // Reserve the full edge height below the face. At rest the edge
            // fills it; pressed, the face moves down into it. Layout never jumps.
            child: Padding(
              padding: EdgeInsets.only(bottom: edge),
              child: AnimatedContainer(
                duration: duration,
                curve: AppMotion.ease,
                transform: Matrix4.translationValues(0, offset, 0),
                decoration: BoxDecoration(
                  color: faceNow,
                  borderRadius: borderRadius,
                  border: switch (borderColor) {
                    final color? => Border.all(color: color, width: 2),
                    null => null,
                  },
                  boxShadow: [
                    BoxShadow(
                      color: faded ? AppColors.border : edgeColor,
                      offset: Offset(0, edgeNow),
                    ),
                  ],
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The signature Tutee button: a pill on a solid edge, icon on the left,
/// label in Fredoka. Full width by default (as on phone).
class SquishyButton extends StatelessWidget {
  const SquishyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = SquishyVariant.primary,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppIcons? icon;
  final SquishyVariant variant;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final p = _paletteFor(variant);
    final isPhone = MediaQuery.sizeOf(context).width < 600;
    final style = (isPhone ? AppText.buttonPhone : AppText.button)
        .copyWith(color: p.content);

    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon case final icon?) ...[
          AppIcon(icon, color: p.content, size: 24),
          const SizedBox(width: AppSpace.sm),
        ],
        Flexible(
          child: Text(label, style: style, textAlign: TextAlign.center),
        ),
      ],
    );

    return SquishyPressable(
      onPressed: onPressed,
      face: p.face,
      edgeColor: p.edge,
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.xl, vertical: AppSpace.lg),
          child: content,
        ),
      ),
    );
  }
}

/// Circular squishy icon button, 56px unless given a [size]. The icon grows
/// with it. Always needs a label for screen readers.
class SquishyIconButton extends StatelessWidget {
  const SquishyIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.variant = SquishyVariant.soft,
    this.size = 56,
  });

  final AppIcons icon;
  final String label;
  final VoidCallback? onPressed;
  final SquishyVariant variant;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = _paletteFor(variant);
    return Tooltip(
      message: label,
      child: SquishyPressable(
        onPressed: onPressed,
        face: p.face,
        edgeColor: p.edge,
        edge: 4,
        semanticLabel: label,
        borderRadius: BorderRadius.circular(AppRadius.full),
        child: SizedBox(
          width: size,
          height: size,
          child: AppIcon(
            icon,
            color: p.content,
            size: size <= 72 ? 24 : size * 0.44,
          ),
        ),
      ),
    );
  }
}
