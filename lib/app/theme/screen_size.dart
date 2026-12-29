import 'package:flutter/widgets.dart';

import 'tokens.dart';

/// How much room the window has. This is the only place that decides it, from
/// the window and not the device, so a resized browser and a split screen work
/// too.
///
/// Only the big pieces of a page ask for it. Smaller ones look at the space
/// they are given.
enum ScreenSize {
  phone,

  /// Also a phone held sideways.
  tablet,
  desktop;

  static ScreenSize of(BuildContext context) =>
      switch (MediaQuery.sizeOf(context).width) {
        < AppLayout.tabletFrom => phone,
        < AppLayout.desktopFrom => tablet,
        _ => desktop,
      };

  /// Whether a full screen, such as a lesson, shows its two halves next to each
  /// other. An upright tablet keeps them above each other, like a phone, and so
  /// does very large text.
  static bool fitsTwoHalves(BuildContext context) {
    final window = MediaQuery.sizeOf(context);
    final needed = MediaQuery.textScalerOf(context)
        .scale(AppLayout.twoHalvesFrom);
    return window.width > window.height && window.width >= needed;
  }

  /// The tallest Pompon gets, standing and in his orb.
  double get tallestPompon => this == phone ? 240 : 320;
  double get largestOrb => this == phone ? 290 : 400;

  /// The empty edge on both sides of a page.
  double get gutter => this == phone ? AppSpace.phoneGutter : AppSpace.xxl;
}
