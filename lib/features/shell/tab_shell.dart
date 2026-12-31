import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/course_providers.dart';
import '../../app/now_provider.dart';
import '../../app/providers.dart';
import '../../core/icons/app_icons.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_side_bar.dart';
import '../../core/widgets/app_tab.dart';
import '../../core/widgets/app_tab_bar.dart';
import '../../core/widgets/motion/flight_area.dart';
import '../../domain/srs/due_cards.dart';
import '../home/continue_card.dart';
import '../tour/bubble_place.dart';
import '../tour/tour.dart';
import '../tour/tour_layer.dart';
import 'ducking_pompon.dart';

/// The four main screens, with the tab bar floating over them on a phone and
/// the sidebar beside them on anything wider. The tour goes over the screens
/// and leaves the tabs bright.
class TabShell extends HookConsumerWidget {
  const TabShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  /// The calm tab, without a Pompon.
  static const _me = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(nowProvider);
    final cards = ref.watch(cardsProvider).value ?? const [];
    final due = dueCards(cards, now).length;
    final tour = ref.watch(tourProvider);
    final nextLesson = ref.watch(nextLessonProvider).value;
    final anchors = useMemoized(
      () => [for (var i = 0; i < 4; i++) GlobalKey()],
    );

    final size = ScreenSize.of(context);
    final onPhone = size == ScreenSize.phone;

    // The open tab goes back to its start.
    void open(int i) =>
        shell.goBranch(i, initialLocation: i == shell.currentIndex);

    void startLesson() {
      ref.read(tourProvider.notifier).end();
      context.push(nextLesson!.path);
    }

    final tabs = [
      AppTab(AppIcons.home, 'Home', anchor: anchors[0]),
      AppTab(AppIcons.road, 'Road', anchor: anchors[1]),
      AppTab(
        AppIcons.cards,
        'Practice',
        count: due,
        countMeaning: due == 1 ? 'word to review' : 'words to review',
        anchor: anchors[2],
      ),
      AppTab(AppIcons.me, 'Me', anchor: anchors[3]),
    ];
    // The tour lights up the tab it talks about, without opening it.
    final selected = tour?.tab ?? shell.currentIndex;

    // Its last step points at the lesson card on Home instead.
    final atLesson = tour == TourStep.start;

    return Scaffold(
      // Screens reach under the tab bar, and scroll clear of it (see AppPage).
      extendBody: true,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!onPhone)
            _OutOfReach(
              when: tour != null,
              child: AppSideBar(
                tabs: tabs,
                selected: selected,
                onSelected: open,
                slim: size == ScreenSize.tablet,
              ),
            ),
          Expanded(
            // From in here, because only the body knows how tall the bar is.
            child: Builder(
              builder: (context) => MediaQuery.removePadding(
                context: context,
                // The sidebar already keeps clear of a camera on that side.
                removeLeft: !onPhone,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _OutOfReach(
                      when: tour != null,
                      // Pompon runs through it from tab to tab.
                      child: FlightArea(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            shell,
                            if (shell.currentIndex == _me)
                              const DuckingPompon(),
                          ],
                        ),
                      ),
                    ),
                    if (tour != null)
                      TourLayer(
                        step: tour,
                        target: atLesson
                            ? ref.watch(lessonCardAnchorProvider)
                            : anchors[tour.tab],
                        side: switch (onPhone) {
                          _ when atLesson => BubbleSide.below,
                          true => BubbleSide.above,
                          false => BubbleSide.right,
                        },
                        lit: atLesson && nextLesson != null
                            ? ContinueCard(
                                next: nextLesson,
                                onPressed: startLesson,
                              )
                            : null,
                        onNext: ref.read(tourProvider.notifier).next,
                        onSkip: ref.read(tourProvider.notifier).end,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: onPhone
          ? _OutOfReach(
              when: tour != null,
              child: AppTabBar(
                tabs: tabs,
                selected: selected,
                onSelected: open,
              ),
            )
          : null,
    );
  }
}

/// Keeps taps, the keyboard and screen readers away during the tour.
class _OutOfReach extends StatelessWidget {
  const _OutOfReach({required this.when, required this.child});

  final bool when;
  final Widget child;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    ignoring: when,
    child: ExcludeFocus(
      excluding: when,
      child: ExcludeSemantics(excluding: when, child: child),
    ),
  );
}
