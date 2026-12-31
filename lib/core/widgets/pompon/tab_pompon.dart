import 'package:flutter/widgets.dart';

import '../motion/flight.dart';
import 'pompon.dart';
import 'pompon_landing.dart';
import 'standing_pompon.dart';

/// Pompon in one of the tabs. He is one character, so when another tab opens
/// he runs from here to his place there.
class TabPompon extends StatelessWidget {
  const TabPompon({
    super.key,
    required this.height,
    this.reaction = PomponReaction.none,
  });

  final double height;
  final PomponReaction reaction;

  static const Object flight = #tabPompon;

  @override
  Widget build(BuildContext context) => Flight.betweenTabs(
    id: flight,
    child: PomponLanding(
      figure: (size) => Offset.zero & size,
      child: StandingPompon(height: height, reaction: reaction),
    ),
  );
}
