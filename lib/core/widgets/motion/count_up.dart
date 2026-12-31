import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';

/// A text that starts with a number, such as "92%", counting up to it once.
/// Screen readers hear the end result. With "reduce motion" on, it is there at
/// once.
class CountUp extends HookWidget {
  const CountUp(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  static final _number = RegExp(r'^\d+');

  @override
  Widget build(BuildContext context) {
    final digits = _number.stringMatch(text) ?? '';
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (still || digits.isEmpty) return Text(text, style: style);

    final rest = text.substring(digits.length);
    return TweenAnimationBuilder(
      tween: IntTween(begin: 0, end: int.parse(digits)),
      duration: AppMotion.countUp,
      curve: Curves.easeOutCubic,
      builder: (context, number, _) =>
          Text('$number$rest', style: style, semanticsLabel: text),
    );
  }
}
