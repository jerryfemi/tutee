import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/hero_card.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import 'use_hello_wave.dart';

/// The blue card on Home. On a phone Pompon is in the greeting above it. On a
/// wider screen he stands in here.
class HomeHero extends StatelessWidget {
  const HomeHero({
    super.key,
    this.above,
    required this.title,
    required this.children,
  });

  final Widget? above;
  final String title;

  /// Under the title.
  final List<Widget> children;

  /// How wide a card needs to be for a big title.
  static const _bigFrom = 640.0;

  /// A button as wide as a desktop card is no longer a button.
  static const _maxText = 440.0;

  @override
  Widget build(BuildContext context) {
    if (ScreenSize.of(context) == ScreenSize.phone) {
      return HeroCard(children: _content(AppText.heading2));
    }
    return LayoutBuilder(
      builder: (context, box) {
        final pompon = (box.maxWidth * 0.32).clamp(130.0, 230.0);
        final title = box.maxWidth < _bigFrom
            ? AppText.heading2
            : AppText.heading1;
        return Stack(
          children: [
            HeroCard(
              children: [
                Container(
                  constraints: BoxConstraints(minHeight: pompon),
                  padding: EdgeInsets.only(
                    left: AppSpace.sm,
                    right: pompon + AppSpace.xl,
                  ),
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: _maxText),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _content(title),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              right: AppSpace.xl,
              bottom: 0,
              child: _Pompon(height: pompon),
            ),
          ],
        );
      },
    );
  }

  List<Widget> _content(TextStyle style) => [
    if (above case final above?) ...[
      above,
      const SizedBox(height: AppSpace.md),
    ],
    Text(title, style: style.copyWith(color: AppColors.onPrimary)),
    ...children,
  ];
}

class _Pompon extends HookWidget {
  const _Pompon({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: StandingPompon(height: height, reaction: useHelloWave()),
  );
}
