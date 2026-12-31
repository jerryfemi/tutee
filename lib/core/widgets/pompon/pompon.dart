import 'package:flutter/material.dart';
import 'package:rive/rive.dart' as rive;

import '../../../app/theme.dart';
import 'pompon_controller.dart';

export 'pompon_controller.dart';

/// Pompon himself, animated by Rive.
///
/// File: assets/rive/pompon.riv (state machine "State Machine 1"), with three
/// data-binding properties: `talkPoseBool` (bool), `visemes` (enum) and
/// `reaction` (enum), which tool/pompon/add_reactions.dart adds.
/// Before release: check the file's licence (credit the creator if it's
/// CC BY).
///
/// The file also draws a pink square and a ring of letter buttons around him.
/// Only Pompon is shown: see [_PomponRiveController] and the round clip below.
class Pompon extends StatefulWidget {
  const Pompon({
    super.key,
    this.controller,
    this.reaction = PomponReaction.none,
    this.size = 240,
    this.hideWhileLoading = false,
    this.onReady,
  });

  static const asset = 'assets/rive/pompon.riv';
  static const stateMachine = 'State Machine 1';

  /// Which renderer draws Pompon. main.dart switches this to Flutter's own
  /// renderer if the faster Rive renderer isn't available on the device.
  static rive.Factory renderer = rive.Factory.rive;

  final PomponController? controller;

  /// For a Pompon without a [controller]; with one, the controller decides.
  final PomponReaction reaction;
  final double size;

  /// Leaves his place empty until he is there, instead of showing a circle.
  final bool hideWhileLoading;

  /// Called once he is there, or can't be loaded.
  final VoidCallback? onReady;

  @override
  State<Pompon> createState() => _PomponState();
}

class _PomponState extends State<Pompon> {
  rive.File? _file;
  _PomponRiveController? _rive;
  rive.ViewModelInstanceBoolean? _talk;
  rive.ViewModelInstanceEnum? _visemes;
  rive.ViewModelInstanceEnum? _reaction;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_sync);
    _load();
  }

  Future<void> _load() async {
    try {
      final file = await rive.File.asset(
        Pompon.asset,
        riveFactory: Pompon.renderer,
      );
      if (file == null) throw StateError('Could not read ${Pompon.asset}');
      final controller = _PomponRiveController(file);
      final vm = controller.viewModelInstance;
      if (!mounted) {
        // The controller also disposes the view model it bound (rive 0.15).
        controller.dispose();
        file.dispose();
        return;
      }
      setState(() {
        _file = file;
        _rive = controller;
        _talk = vm?.boolean('talkPoseBool');
        _visemes = vm?.enumerator('visemes');
        _reaction = vm?.enumerator('reaction');
      });
      if (_talk == null || _visemes == null || _reaction == null) {
        debugPrint(
          'Pompon: talkPoseBool, visemes or reaction not found in the Rive '
          'file.',
        );
      }
      _sync();
      widget.onReady?.call();
    } catch (e) {
      debugPrint('Pompon failed to load: $e');
      if (!mounted) return;
      setState(() => _failed = true);
      widget.onReady?.call();
    }
  }

  void _sync() {
    final c = widget.controller;
    final talking = c?.talking ?? false;
    final reaction = c?.reaction ?? widget.reaction;
    _reaction?.value = (talking ? PomponReaction.none : reaction).name;
    if (c == null) return;
    _talk?.value = c.talking;
    _visemes?.value = c.viseme;
  }

  @override
  void didUpdateWidget(covariant Pompon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_sync);
      widget.controller?.addListener(_sync);
    }
    _sync();
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_sync);
    _talk?.dispose();
    _visemes?.dispose();
    _reaction?.dispose();
    // _vm is owned by the controller in rive 0.15: disposing the controller
    // disposes it too, so it must not be disposed here.
    _rive?.dispose();
    _file?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _rive;
    return SizedBox.square(
      dimension: widget.size,
      child: controller != null
          // The letters are buttons, so touches must not reach them.
          ? IgnorePointer(
              child: ClipOval(
                child: rive.RiveWidget(
                  controller: controller,
                  keyboardFocus: false,
                ),
              ),
            )
          : widget.hideWhileLoading && !_failed
          ? null
          : _Placeholder(failed: _failed),
    );
  }
}

/// Draws the part of the Rive artboard that holds Pompon, without its pink
/// background.
base class _PomponRiveController extends rive.RiveWidgetController {
  _PomponRiveController(super.file)
    : super(
        stateMachineSelector: rive.StateMachineSelector.byName(
          Pompon.stateMachine,
        ),
      ) {
    // The pink square is the artboard's own fill, so an artboard with no size
    // has none. Its contents keep their size and place.
    artboard.width = 0;
    artboard.height = 0;
  }

  // In artboard units, measured from the drawing: the circle around Pompon
  // that leaves out the letters but has room for his hands when he talks.
  static const _center = Offset(249, 282.5);
  static const _radius = 267.0;

  @override
  void paint(rive.Renderer renderer, Size size, double paintPixelRatio) {
    // With no artboard size to fit, Rive leaves the placing to us.
    renderer.scale(size.shortestSide / (_radius * 2));
    renderer.translate(_radius - _center.dx, _radius - _center.dy);
    super.paint(renderer, size, paintPixelRatio);
  }
}

/// Shown while the Rive file loads, or if it can't load: a plain Pompon-purple
/// circle, so the layout never jumps.
class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.failed});
  final bool failed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Pompon',
      child: Center(
        child: FractionallySizedBox(
          widthFactor: 0.75,
          heightFactor: 0.75,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: failed
                  ? AppColors.mascotBody
                  : AppColors.mascotBody.withValues(alpha: 0.35),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
