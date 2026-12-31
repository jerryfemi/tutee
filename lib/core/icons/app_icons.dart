import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Every icon in Tutee. Screens use these names, never file paths, so an icon
/// can be redrawn or swapped by replacing its files.
///
/// To add one: save the Solar "bold" and "bold duotone" SVGs under the same
/// name in assets/icons/solid/ and assets/icons/duotone/, then add the name
/// here. A test checks that both files exist.
enum AppIcons {
  // Tabs
  home,
  road,
  practice,
  me,
  // Speaking and listening
  mic,
  micOff,
  listen,
  slower,
  replay,
  translate,
  hint,
  captions,
  endCall,
  chat,
  // Status
  tick,
  done,
  close,
  lock,
  goal,
  warning,
  // Playing and moving around
  play,
  playCircle,
  pause,
  stop,
  next,
  back,
  chevron,
  // Everything else
  cards,
  book,
  streak,
  star,
  trophy,
  clock,
  search,
  settings,
  edit,
  leaf,
  cup,
  shield,
  help,
  mail,
  eye,
  eyeOff,
  bell,
  wifi,
  download,
  // What to practise
  running,
  headphones,
  tag,
  hand,
  calendar;

  String get solidAsset => 'assets/icons/solid/$name.svg';
  String get duotoneAsset => 'assets/icons/duotone/$name.svg';
}

/// Draws one of [AppIcons].
///
/// Colour and size come from the surrounding [IconTheme] unless given, so it
/// works inside ListTile, IconButton and AppBar just like Flutter's Icon.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  }) : duotone = false;

  /// Two-tone version, for 40px and larger (lesson intros, empty screens).
  /// Smaller than that, the pale half is too faint: use the solid one.
  const AppIcon.duotone(
    this.icon, {
    super.key,
    this.size = 64,
    this.color,
    this.semanticLabel,
  })  : duotone = true,
        assert(size == null || size >= 40, 'Use the solid icon below 40px');

  final AppIcons icon;
  final double? size;
  final Color? color;
  final bool duotone;

  /// Leave empty when text or a button label nearby already says it.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final size = this.size ?? theme.size ?? 24.0;
    final color = this.color ?? theme.color ?? const Color(0xFF000000);

    // The box keeps the icon its own size when a parent (such as a round
    // button) is larger, and stops the layout jumping while the file loads.
    return Center(
      widthFactor: 1,
      heightFactor: 1,
      child: SvgPicture.asset(
        duotone ? icon.duotoneAsset : icon.solidAsset,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        semanticsLabel: semanticLabel,
        excludeFromSemantics: semanticLabel == null,
      ),
    );
  }
}
