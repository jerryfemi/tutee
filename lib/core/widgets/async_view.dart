import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import 'status_view.dart';

/// Shows the data of an [AsyncValue], or Pompon while it loads, when it fails,
/// or when there is nothing in it.
///
/// Data that is already on screen stays there while it reloads, even if the
/// reload fails.
class AsyncView<T> extends HookWidget {
  const AsyncView({
    super.key,
    required this.value,
    required this.onRetry,
    required this.builder,
    this.empty,
  });

  final AsyncValue<T> value;

  /// Loads it again, usually `() => ref.invalidate(someProvider)`.
  final VoidCallback onRetry;
  final Widget Function(T data) builder;

  /// Returns a [StatusView.empty] when the data has nothing to show, or null
  /// to build it as usual.
  final Widget? Function(T data)? empty;

  @override
  Widget build(BuildContext context) {
    final error = value.hasValue ? null : value.error;
    useEffect(() {
      // The learner sees a friendly message; the cause goes to the console.
      if (error != null) debugPrint('Could not load $T: $error');
      return null;
    }, [error]);

    if (value.hasValue) {
      final data = value.requireValue;
      return empty?.call(data) ?? builder(data);
    }
    if (error != null) {
      return StatusView.error(onRetry: onRetry, retrying: value.isLoading);
    }
    return const _AfterDelay(child: StatusView.loading());
  }
}

/// Shows nothing at first, then [child] once [AppMotion.loadingDelay] is over.
class _AfterDelay extends HookWidget {
  const _AfterDelay({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final waited = useState(false);
    useEffect(() {
      final timer = Timer(AppMotion.loadingDelay, () => waited.value = true);
      return timer.cancel;
    }, const []);
    return waited.value ? child : const SizedBox.shrink();
  }
}
