import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon_landing.dart';
import 'opening_motion.dart';
import 'opening_screen.dart';

/// Plays the opening over the app once. The app gets ready underneath, and at
/// the end Pompon stands in his own place there. A tap skips it.
class OpeningCurtain extends HookWidget {
  const OpeningCurtain({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final arrival = useMemoized(PomponArrival.new);
    useEffect(() => arrival.dispose, [arrival]);
    final play = useAnimationController(duration: AppMotion.opening);
    final fading = useState(false);
    final gone = useState(false);
    final started = useRef(false);

    void fade() {
      if (!context.mounted || gone.value) return;
      arrival.arrive();
      fading.value = true;
    }

    // Waits for Pompon to load, but not for long.
    void start() {
      if (!context.mounted || started.value) return;
      started.value = true;
      play.forward();
    }

    useEffect(() {
      final timer = Timer(AppMotion.openingWait, start);
      return timer.cancel;
    }, const []);

    useEffect(() {
      void onStatus(AnimationStatus status) {
        if (status != AnimationStatus.completed || fading.value) return;
        // On a page without a place for him, he fades with the rest.
        final box = context.findRenderObject();
        if (still || box is! RenderBox || arrival.placeIn(box) == null) {
          return fade();
        }
        arrival.arrive();
        gone.value = true;
      }

      play.addStatusListener(onStatus);
      return () => play.removeStatusListener(onStatus);
    }, [play, still]);

    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeFocus(
          excluding: !gone.value && !fading.value,
          child: PomponArrivalScope(arrival: arrival, child: child),
        ),
        if (!gone.value)
          IgnorePointer(
            ignoring: fading.value,
            child: BlockSemantics(
              blocking: !fading.value,
              child: AnimatedOpacity(
                opacity: fading.value ? 0 : 1,
                duration: AppMotion.arrive,
                onEnd: () => gone.value = true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  excludeFromSemantics: true,
                  onTap: fade,
                  child: AnimatedBuilder(
                    animation: play,
                    builder: (_, _) {
                      final box = context.findRenderObject();
                      return OpeningScreen(
                        at: play.value * OpeningMotion.end,
                        still: still,
                        home: box is RenderBox && box.hasSize
                            ? arrival.placeIn(box)
                            : null,
                        onPomponReady: start,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
