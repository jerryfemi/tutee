import 'package:flutter/material.dart';

/// Builds something as tall as the space left in a column, from [min] to
/// [max]. Goes straight inside a Column.
///
/// A plain LayoutBuilder can't be measured, which breaks IntrinsicHeight
/// parents such as FillOrScroll. The stack hides it.
class SizeToSpace extends StatelessWidget {
  const SizeToSpace({
    super.key,
    required this.min,
    required this.max,
    required this.builder,
  });

  final double min;
  final double max;
  final Widget Function(double height) builder;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: min, maxHeight: max),
        child: Stack(
          children: [
            Positioned.fill(
              child: LayoutBuilder(
                builder: (context, box) =>
                    Center(child: builder(box.maxHeight)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
