import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import 'opening_screen.dart';

/// Shows the [OpeningScreen] over the app once, then fades it away. The app
/// gets ready underneath, and a tap opens it straight away.
class OpeningCurtain extends HookWidget {
  const OpeningCurtain({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final leaving = useState(false);
    final gone = useState(false);

    useEffect(() {
      final timer = Timer(AppMotion.opening, () => leaving.value = true);
      return timer.cancel;
    }, const []);

    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeFocus(excluding: !leaving.value, child: child),
        if (!gone.value)
          IgnorePointer(
            ignoring: leaving.value,
            child: BlockSemantics(
              blocking: !leaving.value,
              child: AnimatedOpacity(
                opacity: leaving.value ? 0 : 1,
                duration: AppMotion.arrive,
                onEnd: () => gone.value = true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  excludeFromSemantics: true,
                  onTap: () => leaving.value = true,
                  child: const OpeningScreen(),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
