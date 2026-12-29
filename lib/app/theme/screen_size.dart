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

  /// The empty edge on both sides of a page.
  double get gutter => this == phone ? AppSpace.phoneGutter : AppSpace.xxl;
}
