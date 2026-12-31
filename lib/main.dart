import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:rive/rive.dart' as rive;

import 'app/app.dart';
import 'app/providers.dart';
import 'core/widgets/pompon/pompon.dart';

Future<void> main() async {
  // Device frames for testing screen sizes. Never in release builds.
  if (kDebugMode) DevicePreview.enable();
  WidgetsFlutterBinding.ensureInitialized();

  // Starts the Rive runtime that animates Pompon. If the fast Rive renderer
  // isn't available, Pompon is drawn with Flutter's renderer instead.
  final riveInit = await rive.RiveNative.init();
  if (riveInit is rive.RiveRendererUnavailable) {
    Pompon.renderer = rive.Factory.flutter;
  } else if (riveInit is rive.RiveNativeInitFailed) {
    debugPrint('Rive could not start; Pompon will show a placeholder.');
  }

  // The Serverpod backend client is set up here in Phase 6 (docs/PLAN.md).

  // A link to one page, or a refresh there on the web, goes straight to it.
  final atHome =
      WidgetsBinding.instance.platformDispatcher.defaultRouteName == '/';

  runApp(
    ProviderScope(
      retry: noAutomaticRetry,
      child: TuteeApp(opening: atHome),
    ),
  );
}
