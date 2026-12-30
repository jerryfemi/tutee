// Tutee for the Android emulator: Flutter draws Pompon, because Rive's own
// renderer draws nothing on an emulator without a graphics card. Phones use
// lib/main.dart.
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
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
