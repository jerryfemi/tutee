import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/pompon/pompon.dart';
import 'opening_motion.dart';

/// One moment of the opening: blue, the name of the app, and Pompon.
///
/// The phone's own launch screen, before Flutter has started, is the same blue
/// (`opening_blue` on Android, LaunchScreen.storyboard on iPhone, index.html on
/// the web).
class OpeningScreen extends StatelessWidget {
  const OpeningScreen({
    super.key,
    required this.at,
    required this.still,
    this.home,
    required this.onPomponReady,
  });

  /// How far it is, from 0 to [OpeningMotion.end].
  final double at;

  /// With "reduce motion" on he stands on the name and waves.
  final bool still;

  /// His place on the page that opens, if it has one.
  final Rect? home;
  final VoidCallback onPomponReady;

  static const _name = 'tutee';
  static const _pomponHeight = 210.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final size = constraints.biggest;
      final unit = math
          .min(size.width / 390, size.height / 700)
          .clamp(0.5, 1.2);
      final standing = Offset(size.width / 2, size.height / 2 + 98 * unit);
      final height = _pomponHeight * unit;
      final motion = OpeningMotion(
        unit: unit,
        start: size.width / 2 + height / 2,
        ground: math.min(250 * unit, size.height - standing.dy - 12),
      );

      final home = this.home;
      final pose = still
          ? (feet: Offset.zero, size: 1.0, wide: 1.0, tall: 1.0, turn: 0.0)
          : motion.pompon(
              at,
              home: home == null ? null : home.bottomCenter - standing,
              homeSize: home == null ? 1 : home.height / height,
            );
      final feet = standing + pose.feet;

      return AnnotatedRegion(
        value: SystemUiOverlayStyle.light,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRect(
                clipper: _FromTheTop(still ? 1 : motion.blue(at)),
                child: Material(
                  color: AppColors.primary,
                  child: Stack(
                    children: [
                      Positioned(
                        top: standing.dy + 8 * unit,
                        left: 0,
                        right: 0,
                        child: _nameAndLine(motion, unit),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: feet.dx - size.width / 2,
              width: size.width,
              top: feet.dy - height,
              height: height,
              child: Transform(
                alignment: Alignment.bottomCenter,
                transform: Matrix4.rotationZ(pose.turn)
                  ..scaleByDouble(
                    pose.size * pose.wide,
                    pose.size * pose.tall,
                    1,
                    1,
                  ),
                child: Center(
                  child: StandingPompon(
                    height: height,
                    hideWhileLoading: true,
                    onReady: onPomponReady,
                    reaction: still
                        ? PomponReaction.wave
                        : OpeningMotion.isHappy(at)
                        ? PomponReaction.happy
                        : PomponReaction.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );

  Widget _nameAndLine(OpeningMotion motion, double unit) {
    final letters = AppText.bigWord.copyWith(
      color: AppColors.onPrimary,
      fontSize: AppText.bigWord.fontSize! * unit,
    );

    Widget letter(int i) {
      final text = Text(
        _name[i],
        style: letters,
        textScaler: TextScaler.noScaling,
      );
      if (still) return text;
      final pose = motion.letter(at, i - _name.length ~/ 2);
      return Transform(
        alignment: Alignment.bottomCenter,
        transform: Matrix4.translationValues(0, pose.down, 0)
          ..scaleByDouble(pose.wide, pose.tall, 1, 1),
        child: text,
      );
    }

    return Column(
      children: [
        Opacity(
          opacity: still ? 1 : motion.name(at),
          child: Semantics(
            label: _name,
            excludeSemantics: true,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [for (var i = 0; i < _name.length; i++) letter(i)],
            ),
          ),
        ),
        const SizedBox(height: AppSpace.xs),
        Opacity(
          opacity: still ? 1 : motion.line(at),
          child: Text(
            'Speak French from day one.',
            textAlign: TextAlign.center,
            style: AppText.bodyBold.copyWith(color: AppColors.onPrimary),
          ),
        ),
      ],
    );
  }
}

/// Keeps a [share] of the screen, from the top.
class _FromTheTop extends CustomClipper<Rect> {
  const _FromTheTop(this.share);

  final double share;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width, size.height * share);

  @override
  bool shouldReclip(_FromTheTop old) => old.share != share;
}
