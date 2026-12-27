import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'now_provider.g.dart';

/// When the learner last opened or came back to the app. Tabs stay open in
/// the background, so without this a new day would still show yesterday's
/// streak and plan.
@riverpod
DateTime now(Ref ref) {
  final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(lifecycle.dispose);
  return DateTime.now();
}
