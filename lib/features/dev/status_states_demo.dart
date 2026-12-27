import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../core/widgets/async_view.dart';
import '../../core/widgets/status_view.dart';

enum _Demo { loading, error, retrying, empty, loaded }

/// Every state of [AsyncView], one at a time. "Try again" waits a moment, then
/// loads.
class StatusStatesDemo extends HookWidget {
  const StatusStatesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final demo = useState(_Demo.loading);
    useEffect(() {
      if (demo.value != _Demo.retrying) return null;
      var cancelled = false;
      Future.delayed(const Duration(seconds: 2), () {
        if (!cancelled) demo.value = _Demo.loaded;
      });
      return () => cancelled = true;
    }, [demo.value]);

    final value = switch (demo.value) {
      _Demo.loading => const AsyncLoading<List<String>>(),
      _Demo.error || _Demo.retrying => const AsyncError<List<String>>(
        'an example error',
        StackTrace.empty,
      ),
      _Demo.empty => const AsyncData(<String>[]),
      _Demo.loaded => const AsyncData(['Bonjour', 'Salut', 'Bonsoir']),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpace.sm,
          runSpacing: AppSpace.sm,
          children: [
            for (final d in _Demo.values)
              ChoiceChip(
                label: Text(d.name),
                selected: demo.value == d,
                onSelected: (_) => demo.value = d,
                shape: const StadiumBorder(),
              ),
          ],
        ),
        SizedBox(
          height: 480,
          child: demo.value == _Demo.retrying
              ? StatusView.error(onRetry: () {}, retrying: true)
              : AsyncView(
                  value: value,
                  onRetry: () => demo.value = _Demo.retrying,
                  empty: (words) => words.isEmpty
                      ? StatusView.empty(
                          french: 'Rien pour le moment',
                          message: 'Say why it is empty, and what fills it.',
                          actionLabel: 'One next step',
                          onAction: () => demo.value = _Demo.loaded,
                        )
                      : null,
                  builder: (words) => Center(
                    child: Text(words.join(', '), style: AppText.frenchLine),
                  ),
                ),
        ),
      ],
    );
  }
}
