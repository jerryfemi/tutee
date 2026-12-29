import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'fill_or_scroll.dart';

/// Two halves of a full screen next to each other, both in the middle of its
/// height. Ask [ScreenSize.fitsTwoHalves] first.
class TwoHalves extends StatelessWidget {
  const TwoHalves({super.key, required this.left, required this.right});

  /// Gets all the height there is, and scrolls when it needs more.
  final Widget left;

  /// Never taller than the screen. It scrolls by itself, so it can keep a
  /// button in sight.
  final Widget right;

  @override
  Widget build(BuildContext context) {
    final gutter = ScreenSize.of(context).gutter;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.desktopMaxContent,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: FillOrScroll(
                  // Inside the scrolling, or it would cut off shadows.
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      gutter,
                      0,
                      AppSpace.xl,
                      AppSpace.xl,
                    ),
                    child: left,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpace.xl,
                    0,
                    gutter,
                    AppSpace.xl,
                  ),
                  child: Center(child: right),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
