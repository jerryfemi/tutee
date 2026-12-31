import 'dart:math';

import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'squishy_button.dart';

/// Opens a panel that grows out of the round button [context] belongs to, and
/// folds back into it. Its close button sits right where that button was.
///
/// For a small thing that belongs to one button. Choices and questions stay in
/// a sheet (see showAppSheet). With "reduce motion" on, it only fades.
Future<T?> showGrowingPanel<T>(
  BuildContext context, {
  required String title,
  required String note,
  required WidgetBuilder builder,
}) {
  final navigator = Navigator.of(context, rootNavigator: true);
  final button = context.findRenderObject()! as RenderBox;
  final from =
      button.localToGlobal(
        Offset.zero,
        ancestor: navigator.context.findRenderObject(),
      ) &
      Size.square(button.size.width);

  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    barrierColor: AppColors.scrim,
    transitionDuration: AppMotion.open,
    transitionBuilder: (context, animation, _, child) => child,
    pageBuilder: (context, animation, _) => CustomSingleChildLayout(
      delegate: _AtButton(from, MediaQuery.paddingOf(context)),
      child: _Panel(
        animation: animation,
        title: title,
        note: note,
        child: builder(context),
      ),
    ),
  );
}

/// Puts the panel's top right corner around the button, or as near as the
/// screen allows.
class _AtButton extends SingleChildLayoutDelegate {
  const _AtButton(this.button, this.padding);

  final Rect button;

  /// The phone's own bars and camera.
  final EdgeInsets padding;

  Rect _room(Size size) =>
      padding.deflateRect(Offset.zero & size).deflate(AppSpace.sm);

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final room = _room(constraints.biggest).size;
    return BoxConstraints.loose(
      Size(min(room.width, AppLayout.phoneWidth), room.height),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size panel) {
    final room = _room(size);
    return Offset(
      (button.right + _Panel.inset - panel.width).clamp(
        room.left,
        room.right - panel.width,
      ),
      (button.top - _Panel.inset).clamp(room.top, room.bottom - panel.height),
    );
  }

  @override
  bool shouldRelayout(_AtButton old) =>
      old.button != button || old.padding != padding;
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.animation,
    required this.title,
    required this.note,
    required this.child,
  });

  /// Between the panel's edge and its close button.
  static const inset = AppSpace.sm;

  final Animation<double> animation;
  final String title;
  final String note;
  final Widget child;

  static final _content = CurveTween(curve: const Interval(0.1, 0.5));
  static final _color = ColorTween(
    begin: AppColors.surface,
    end: AppColors.primarySoft,
  );

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    Widget content(Widget child) => FadeTransition(
      opacity: still ? kAlwaysCompleteAnimation : animation.drive(_content),
      child: child,
    );

    final panel = Material(
      type: MaterialType.transparency,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(inset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: content(
                    Padding(
                      padding: const EdgeInsets.only(left: AppSpace.sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: AppText.heading2),
                          Text(
                            note,
                            style: AppText.note.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: inset),
                SquishyIconButton(
                  icon: AppIcons.close,
                  label: 'Close',
                  size: AppSpace.minTouch,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.md),
            content(child),
          ],
        ),
      ),
    );

    if (still) {
      return FadeTransition(
        opacity: animation,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: ColoredBox(color: AppColors.primarySoft, child: panel),
        ),
      );
    }
    return ClipRRect(
      clipper: _FromButton(animation),
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) =>
            ColoredBox(color: _color.evaluate(animation)!, child: child),
        child: panel,
      ),
    );
  }
}

/// The round button in the corner, growing to the whole panel.
class _FromButton extends CustomClipper<RRect> {
  _FromButton(this.animation) : super(reclip: animation);

  final Animation<double> animation;

  static final _size = CurveTween(curve: AppMotion.settle);

  @override
  RRect getClip(Size size) {
    const button = AppSpace.minTouch;
    return RRect.lerp(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width - _Panel.inset - button,
          _Panel.inset,
          button,
          button,
        ),
        const Radius.circular(button / 2),
      ),
      RRect.fromRectAndRadius(
        Offset.zero & size,
        const Radius.circular(AppRadius.lg),
      ),
      _size.evaluate(animation),
    )!;
  }

  @override
  bool shouldReclip(_FromButton old) => old.animation != animation;
}
