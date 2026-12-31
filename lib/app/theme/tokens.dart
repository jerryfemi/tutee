import 'package:flutter/animation.dart';
import 'package:flutter/painting.dart';

/// Bleu Paris design tokens.
///
/// These match `tutee-design-tokens.json` in the Tutee project and the Figma
/// variables. Components must use these names, never raw hex values or sizes.
abstract final class AppColors {
  static const primary = Color(0xFF2F5BFF); // cobalt
  static const primaryEdge = Color(0xFF1E3FCC);
  static const primarySoft = Color(0xFFE6ECFF);
  static const primaryText = Color(0xFF1F3FD6);

  static const accent = Color(0xFFFF6B5B); // coral: text on it must be [text]
  static const accentEdge = Color(0xFFD9463A);
  static const accentSoft = Color(0xFFFFE6E3);
  static const accentSoftEdge = Color(0xFFFFC9C2);
  static const accentText = Color(0xFFB42A1C);

  static const success = Color(0xFF22C99A); // decoration only, never text
  static const successStrong = Color(0xFF0E8F68);
  static const successStrongEdge = Color(0xFF0A6E50);
  static const successSoft = Color(0xFFD7F7EC);
  static const successSoftEdge = Color(0xFFA9E8D3);
  static const successText = Color(0xFF0B6B4F);

  static const bg = Color(0xFFF3F6FF); // sky white
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFE1E7FF);
  static const text = Color(0xFF1E1B2E); // night ink
  static const textMuted = Color(0xFF5A5F7A);
  static const onPrimary = Color(0xFFFFFFFF);

  static const orbInner = Color(0xFF5B7CFF);
  static const orbOuter = Color(0xFF9DB1FF);
  static const iconButtonEdge = Color(0xFFD5DEFF);
  static const focusRing = primaryText; // 7:1 on sky white
  static const focusFill = iconButtonEdge; // behind stock list rows
  static const scrim = Color(0x801E1B2E); // night ink at 50%
  static const floatShadow = Color(0x1F2F5BFF); // cobalt at 12%

  // Pompon's own colours: keep them out of the interface palette.
  static const mascotBody = Color(0xFFA673CD);
  static const mascotBelly = Color(0xFFF05A6A);

  static const confetti = [accent, success, primary, Color(0xFFFFB23F)];
}

abstract final class AppRadius {
  static const xs = 6.0;
  static const sm = 12.0;
  static const md = 20.0;
  static const lg = 28.0;
  static const xl = 32.0;
  static const full = 999.0;
}

abstract final class AppSpace {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
  static const phoneGutter = 20.0;
  static const minTouch = 44.0;
}

/// The ring around whatever the keyboard is on (see FocusRing).
abstract final class AppFocus {
  static const width = 3.0;
  static const gap = 2.0;
}

abstract final class AppMotion {
  static const pressDown = Duration(milliseconds: 80);
  static const pressRelease = Duration(milliseconds: 160);
  static const listeningBreathe = Duration(milliseconds: 2400);
  static const thinkingRotate = Duration(milliseconds: 3000);
  static const tickPop = Duration(milliseconds: 300);

  /// How long a pair that doesn't fit stays marked.
  static const missedPair = Duration(milliseconds: 700);

  /// How long Word flash shows a result before the next word. A miss stays
  /// longer, to read the right answer.
  static const flashRight = Duration(milliseconds: 500);
  static const flashMiss = Duration(milliseconds: 1500);

  /// Between two readings of how loud the learner is.
  static const soundLevel = Duration(milliseconds: 100);

  /// A device voice that is silent for this long is not coming.
  static const voiceStart = Duration(seconds: 4);

  /// Between the parts of a word that are heard one after the other.
  static const betweenParts = Duration(milliseconds: 350);

  /// How early Pompon's mouth moves, because a change of shape takes 60 ms
  /// (tool/pompon/quick_mouth.dart).
  static const mouthLead = Duration(milliseconds: 40);

  /// The tab bar's button moving to another tab, a little past it and back.
  static const tabSlide = Duration(milliseconds: 360);
  static const spring = Cubic(0.34, 1.4, 0.64, 1);
  static const progress = Duration(milliseconds: 400);

  /// Something travelling to its new place, such as a word into a sentence.
  static const fly = Duration(milliseconds: 340);

  /// Pompon running to his place in another tab.
  static const run = Duration(milliseconds: 420);
  static const settle = Cubic(0.3, 0.1, 0.2, 1);

  /// Something new coming in, and the moment between two that come together.
  static const arrive = Duration(milliseconds: 280);
  static const arriveStep = Duration(milliseconds: 45);

  /// The words of a lesson coming together around Pompon, and its results
  /// counting up. Seen once, so they take their time.
  static const gather = Duration(milliseconds: 520);
  static const countUp = Duration(milliseconds: 1000);

  /// Home is back and the row has its tick. Then the flame leaves for the streak.
  static const flameWait = Duration(milliseconds: 600);

  /// One card leaving a deck and the next one stepping forward.
  static const deal = Duration(milliseconds: 420);

  /// A page growing out of what was tapped, and folding back.
  static const open = Duration(milliseconds: 320);
  static const close = Duration(milliseconds: 280);

  /// Pompon's jump at a right answer, and the shake of one that isn't.
  static const hop = Duration(milliseconds: 520);
  static const nudge = Duration(milliseconds: 260);

  /// Loading shows nothing for this long, so quick loads don't flicker.
  static const loadingDelay = Duration(milliseconds: 300);

  /// The opening screen, and how long it waits for Pompon to load.
  static const opening = Duration(milliseconds: 2300);
  static const openingWait = Duration(milliseconds: 800);

  /// How long Pompon waves hello.
  static const wave = Duration(seconds: 3);

  /// The streak screen: the number goes up, then today gets its tick.
  static const streakCount = Duration(milliseconds: 600);
  static const streakTick = Duration(milliseconds: 1000);
  static const confetti = Duration(milliseconds: 3200);
  static const levelUp = Duration(milliseconds: 1600);

  /// Pompon's step on the road after a lesson, with a moment to look first.
  static const roadStep = Duration(milliseconds: 1200);
  static const ease = Cubic(0.45, 0, 0.25, 1);
}

abstract final class AppShadows {
  /// Soft shadow for floating things (speech bubbles, call bar). Pressable
  /// things use a solid edge instead (see SquishyButton).
  static const float = [
    BoxShadow(
      color: AppColors.floatShadow,
      offset: Offset(0, 8),
      blurRadius: 24,
    ),
  ];
}

abstract final class AppLayout {
  static const phoneWidth = 390.0;

  /// The narrowest window that counts as a tablet, and as a desktop. Only
  /// ScreenSize reads these.
  static const tabletFrom = 600.0;
  static const desktopFrom = 1100.0;

  /// The room a page needs to put its side beside its main part.
  static const twoColumnsFrom = 880.0;
  static const sideColumn = 300.0;

  /// The column that stays in place while the rest of a page scrolls, and the
  /// height a window needs to show all of it.
  static const pinnedColumn = 400.0;
  static const pinnedFromHeight = 540.0;

  /// The narrowest a side card may be next to another one.
  static const sideCardFrom = 260.0;

  /// The room the road needs to run across instead of up.
  static const roadAcrossFrom = 600.0;

  /// The room a full screen needs to show its two halves next to each other.
  static const twoHalvesFrom = 720.0;

  /// As wide as answers, buttons and text fields get when they stand alone.
  static const lesson = 560.0;

  /// Content stops growing here. Backgrounds go on to the edges.
  static const desktopMaxContent = 1240.0;
}
