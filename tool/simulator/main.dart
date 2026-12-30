// Starts Tutee for the films on the Android emulator (simulators.yml).
//
// Rive's own renderer draws nothing there, most likely because the emulator has
// no graphics card, so Flutter draws Pompon. Phones use lib/main.dart.
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:rive/rive.dart' as rive;
import 'package:tutee/app/app.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final riveInit = await rive.RiveNative.init();
  debugPrint('Rive: $riveInit');
  Pompon.renderer = rive.Factory.flutter;
  runApp(const ProviderScope(retry: noAutomaticRetry, child: TuteeApp()));
}
