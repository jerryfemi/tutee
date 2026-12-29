import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// A scrolling screen that uses the room it has: [side] stands beside [main]
/// when both fit, and below it when they don't.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.header,
    required this.main,
    this.side = const [],
    this.edgeToEdge = false,
  });

  /// Reaches the edges and starts under the status bar, so it can colour
  /// behind it.
  final Widget header;
  final List<Widget> main;

  /// Extra cards, good to see but not what the screen is for.
  final List<Widget> side;

  /// Leaves no gutter around [main], for something that keeps its own.
  final bool edgeToEdge;

  @override
  Widget build(BuildContext context) {
    final gutter = edgeToEdge ? 0.0 : ScreenSize.of(context).gutter;

    return SingleChildScrollView(
      // Room at the end for a phone's own bar, or the tab bar.
      padding: EdgeInsets.only(
        bottom: AppSpace.xl + MediaQuery.paddingOf(context).bottom,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.desktopMaxContent,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              header,
              Padding(
                padding: EdgeInsets.fromLTRB(gutter, AppSpace.lg, gutter, 0),
                child: side.isEmpty ? _column(main) : _mainAndSide(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mainAndSide() => LayoutBuilder(
    builder: (context, box) => box.maxWidth < AppLayout.twoColumnsFrom
        ? _column([
            ...main,
            const SizedBox(height: AppSpace.lg),
            _SideBelow(side),
          ])
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _column(main)),
              const SizedBox(width: AppSpace.xl),
              SizedBox(
                width: AppLayout.sideColumn,
                child: _column(_spaced(side)),
              ),
            ],
          ),
  );
}

/// The side cards under the main part: next to each other when they fit.
class _SideBelow extends StatelessWidget {
  const _SideBelow(this.cards);

  final List<Widget> cards;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) =>
        box.maxWidth < cards.length * AppLayout.sideCardFrom
        ? _column(_spaced(cards))
        : IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, card) in cards.indexed) ...[
                  if (i > 0) const SizedBox(width: AppSpace.lg),
                  Expanded(child: card),
                ],
              ],
            ),
          ),
  );
}

Widget _column(List<Widget> children) => Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: children,
);

List<Widget> _spaced(List<Widget> children) => [
  for (final (i, child) in children.indexed) ...[
    if (i > 0) const SizedBox(height: AppSpace.lg),
    child,
  ],
];
