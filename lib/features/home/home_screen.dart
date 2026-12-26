import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider).value;
    final currentUnit = progress?.currentUnitId ?? 'a1-u01';
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tutee')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text('Bonjour !', style: text.displaySmall),
              const SizedBox(height: 8),
              Text(
                '${progress?.completedLessonIds.length ?? 0} lessons done',
                style: text.bodyLarge,
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Continue learning'),
                onPressed: () => context.push('/unit/$currentUnit'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.mic_rounded),
                label: const Text('Talk with your tutor'),
                onPressed: () => context.push('/unit/$currentUnit/tutor'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.style_rounded),
                label: const Text('Review cards'),
                onPressed: () => context.push('/review'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.push('/syllabus'),
                child: const Text('See the full course (A1 to C2)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
