import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';

/// Colour variants from the design guide.
enum SquishyVariant { primary, coral, soft }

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
    };

/// The pressable surface behind every squishy control: a face sitting on a
/// solid darker edge. Pressing shrinks the edge to 1px and moves the face
/// down; releasing springs it back. With "reduce motion" on, it doesn't move.
class SquishyPressable extends StatefulWidget {
  const SquishyPressable({
    super.key,
    required this.child,
    required this.onPressed,
    required this.face,
    required this.edgeColor,
    required this.borderRadius,
    this.edge = 6,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final Color face;
  final Color edgeColor;
  final BorderRadius borderRadius;

  /// Resting edge height: 6 for buttons, 4 for icon buttons.
  final double edge;
  final String? semanticLabel;

  @override
  State<SquishyPressable> createState() => _SquishyPressableState();
}

class _SquishyPressableState extends State<SquishyPressable> {
  bool _down = false;

  bool get _enabled => widget.onPressed != null;

  void _set(bool down) {
    if (!_enabled || _down == down) return;
    setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final travel = widget.edge - 1; // edge shrinks to 1px
    final pressed = _down && _enabled;
    final offset = (pressed && !reduceMotion) ? travel : 0.0;
    final edgeNow = (pressed && !reduceMotion) ? 1.0 : widget.edge;
    final duration = pressed ? AppMotion.pressDown : AppMotion.pressRelease;

    final face = !_enabled
        ? Color.lerp(widget.face, AppColors.bg, 0.55)!
        : (pressed && reduceMotion)
            ? Color.lerp(widget.face, widget.edgeColor, 0.35)!
            : widget.face;

    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel,
      child: MouseRegion(
        cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => _set(true),
          onTapUp: (_) => _set(false),
          onTapCancel: () => _set(false),
          onTap: _enabled
              ? () {
                  HapticFeedback.lightImpact();
                  widget.onPressed!();
                }
              : null,
          // Reserve the full edge height below the face. At rest the edge
          // fills it; pressed, the face moves down into it. Layout never jumps.
          child: Padding(
            padding: EdgeInsets.only(bottom: widget.edge),
            child: AnimatedContainer(
              duration: duration,
              curve: AppMotion.ease,
              transform: Matrix4.translationValues(0, offset, 0),
              decoration: BoxDecoration(
                color: face,
                borderRadius: widget.borderRadius,
                boxShadow: [
                  BoxShadow(
                    color: _enabled ? widget.edgeColor : AppColors.border,
                    offset: Offset(0, edgeNow),
                  ),
                ],
              ),
              child: widget.child,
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
  final IconData? icon;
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
        if (icon != null) ...[
          Icon(icon, color: p.content, size: 24),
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

/// 56px circular squishy icon button. Always needs a label for screen readers.
class SquishyIconButton extends StatelessWidget {
  const SquishyIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.variant = SquishyVariant.soft,
    this.size = 56,
  });

  final IconData icon;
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
          child: Icon(icon, color: p.content, size: 24),
        ),
      ),
    );
  }
}
