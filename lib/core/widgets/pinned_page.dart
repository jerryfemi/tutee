import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// A scrolling screen in two columns: [pinned] stays in place on the left while
/// [children] scroll on the right. Without the room for that, they are under
/// each other and all of it scrolls.
class PinnedPage extends StatelessWidget {
  const PinnedPage({
    super.key,
    required this.header,
    required this.pinned,
    required this.children,
    this.tint,
  });

  /// Reaches the edges and starts under the status bar.
  final Widget header;

  /// What the screen is about, and its main button.
  final Widget pinned;
  final List<Widget> children;

  /// A colour behind [pinned]: a card in its own column, or the whole top of
  /// the page in one column.
  final Color? tint;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final text = MediaQuery.textScalerOf(context);
      final gutter = ScreenSize.of(context).gutter;
      final edge =
          math.max(0.0, box.maxWidth - AppLayout.desktopMaxContent) / 2;
      final room = box.maxWidth - 2 * (edge + gutter);
      final fits =
          room >= text.scale(AppLayout.twoColumnsFrom) &&
          box.maxHeight >= text.scale(AppLayout.pinnedFromHeight);

      // One scroll view for both, so a mouse wheel works over either column.
      return CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            sliver: SliverMainAxisGroup(
              slivers: fits ? _twoColumns(context, gutter) : _oneColumn(gutter),
            ),
          ),
          // Room at the end for a phone's own bar, or the tab bar.
          SliverPadding(
            padding: EdgeInsets.only(
              bottom: AppSpace.xl + MediaQuery.paddingOf(context).bottom,
            ),
          ),
        ],
      );
    },
  );

  List<Widget> _oneColumn(double gutter) {
    final sides = EdgeInsets.symmetric(horizontal: gutter);
    final top = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        Padding(padding: sides, child: pinned),
      ],
    );
    return [
      SliverToBoxAdapter(
        child: tint == null
            ? top
            : DecoratedBox(
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(AppRadius.xl),
                  ),
                ),
                child: top,
              ),
      ),
      SliverToBoxAdapter(
        child: Padding(
          padding: sides.copyWith(top: AppSpace.phoneGutter),
          child: _column,
        ),
      ),
    ];
  }

  List<Widget> _twoColumns(BuildContext context, double gutter) {
    // Clear of the status bar once the header has scrolled away.
    final top = math.max(AppSpace.md, MediaQuery.paddingOf(context).top);
    return [
      SliverToBoxAdapter(child: header),
      SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: gutter),
        sliver: SliverCrossAxisGroup(
          slivers: [
            SliverConstrainedCrossAxis(
              maxExtent: AppLayout.pinnedColumn,
              sliver: PinnedHeaderSliver(
                child: Padding(
                  padding: EdgeInsets.only(top: top),
                  child: tint == null
                      ? pinned
                      : DecoratedBox(
                          decoration: BoxDecoration(
                            color: tint,
                            borderRadius: BorderRadius.circular(AppRadius.xl),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: AppSpace.phoneGutter,
                              right: AppSpace.md,
                              top: AppSpace.phoneGutter,
                            ),
                            child: pinned,
                          ),
                        ),
                ),
              ),
            ),
            SliverCrossAxisExpanded(
              flex: 1,
              sliver: SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(left: AppSpace.xxl, top: top),
                  child: _column,
                ),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  Widget get _column => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: children,
  );
}
