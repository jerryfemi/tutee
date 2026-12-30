// The app with Pompon drawn by Flutter instead of Rive's own renderer. Only for
// comparing the two on an emulator; see .github/workflows/pompon-check.yml.
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart' as rive;
import 'package:tutee/app/app.dart';
import 'package:tutee/app/providers.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await rive.RiveNative.init();
  Pompon.renderer = rive.Factory.flutter;
  runApp(const ProviderScope(retry: noAutomaticRetry, child: TuteeApp()));
}
