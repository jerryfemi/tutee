import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import 'bottom_panel.dart';
import 'fill_or_scroll.dart';
import 'motion/flight_area.dart';
import 'two_halves.dart';

/// The shape of a lesson: something to look at, and a white panel to act on.
///
/// The panel sits along the bottom, near the thumb. On a wide screen it is a
/// card on the right. Things can fly from one to the other (see Flight).
class StageAndPanel extends HookWidget {
  const StageAndPanel({
    super.key,
    required this.stage,
    this.stageAlignment = MainAxisAlignment.end,
    required this.panel,
    this.feedback,
  });

  /// From top to bottom. May hold a SizeToSpace.
  final List<Widget> stage;

  /// Where the stage goes above the panel. By default it stands on it, as
  /// Pompon does. Beside the panel it is always in the middle.
  final MainAxisAlignment stageAlignment;
  final Widget panel;

  /// Opens under the panel and stays in sight. It scrolls when large text needs
  /// more than its share.
  final Widget? feedback;

  @override
  Widget build(BuildContext context) {
    // Turning a tablet moves both parts. Without keys, a half-typed answer
    // would be lost.
    final stageKey = useMemoized(GlobalKey.new);
    final panelKey = useMemoized(GlobalKey.new);
    final beside = ScreenSize.fitsTwoHalves(context);

    final stage = Column(
      key: stageKey,
      mainAxisAlignment: beside ? MainAxisAlignment.center : stageAlignment,
      children: this.stage,
    );
    final panel = KeyedSubtree(key: panelKey, child: this.panel);

    if (beside) {
      return FlightArea(
        child: TwoHalves(
          left: stage,
          right: Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.xl),
              boxShadow: AppShadows.float,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ScreenSize.of(context).gutter),
                    child: panel,
                  ),
                ),
                if (feedback case final feedback?) _Feedback(child: feedback),
              ],
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, box) {
        // Padding, because a box with a maximum width is measured wrong inside
        // FillOrScroll.
        final side = max(
          AppSpace.phoneGutter,
          (box.maxWidth - AppLayout.lesson) / 2,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: FillOrScroll(
                child: FlightArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: side),
                            child: stage,
                          ),
                        ),
                      ),
                      BottomPanel(
                        side: side,
                        child: SafeArea(
                          top: false,
                          bottom: feedback == null,
                          child: panel,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (feedback case final feedback?) _Feedback(child: feedback),
          ],
        );
      },
    );
  }
}

class _Feedback extends StatelessWidget {
  const _Feedback({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface, // behind the round corners
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.6,
      ),
      child: SingleChildScrollView(child: child),
    );
  }
}
