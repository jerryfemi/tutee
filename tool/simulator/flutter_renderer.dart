// Pompon in eight ways on one screen, to see which ones Android draws. Only for
// .github/workflows/pompon-check.yml.
//
// Left: Rive's renderer. Right: Flutter's.
// 1: the app's Pompon. 2: Rive's own controller. 3: ours, but with the artboard
// at its real size. 4: ours, with an artboard of 1 by 1.
import 'package:flutter/material.dart';
import 'package:rive/rive.dart' as rive;
import 'package:tutee/core/widgets/pompon/pompon.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('CHECK init ${await rive.RiveNative.init()}');
  runApp(
    MaterialApp(
      home: ColoredBox(
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var way = 1; way <= 4; way++)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Cell(way, rive.Factory.rive),
                    _Cell(way, rive.Factory.flutter),
                  ],
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Cell extends StatefulWidget {
  const _Cell(this.way, this.factory);
  final int way;
  final rive.Factory factory;

  @override
  State<_Cell> createState() => _CellState();
}

class _CellState extends State<_Cell> {
  rive.RiveWidgetController? _controller;

  @override
  void initState() {
    super.initState();
    if (widget.way > 1) _load();
  }

  Future<void> _load() async {
    try {
      final file = await rive.File.asset(
        Pompon.asset,
        riveFactory: widget.factory,
      );
      debugPrint('CHECK way ${widget.way} file ${file != null}');
      final controller = widget.way == 2
          ? rive.RiveWidgetController(
              file!,
              stateMachineSelector: rive.StateMachineSelector.byName(
                Pompon.stateMachine,
              ),
            )
          : _Placed(file!, tiny: widget.way == 4);
      setState(() => _controller = controller);
    } catch (e, s) {
      debugPrint('CHECK way ${widget.way} failed: $e\n$s');
    }
  }

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 180,
    child: widget.way == 1
        ? Builder(
            builder: (_) {
              Pompon.renderer = widget.factory;
              return const Pompon(size: 180);
            },
          )
        : switch (_controller) {
            final c? => rive.RiveWidget(controller: c),
            null => const SizedBox(),
          },
  );
}

base class _Placed extends rive.RiveWidgetController {
  _Placed(super.file, {required bool tiny})
    : super(
        stateMachineSelector: rive.StateMachineSelector.byName(
          Pompon.stateMachine,
        ),
      ) {
    if (tiny) {
      artboard.width = 1;
      artboard.height = 1;
    }
  }

  @override
  void paint(rive.Renderer renderer, Size size, double paintPixelRatio) {
    renderer.scale(size.shortestSide / 534);
    renderer.translate(267 - 249, 267 - 282.5);
    super.paint(renderer, size, paintPixelRatio);
  }
}
