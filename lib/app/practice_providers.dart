import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/practice/practice_book.dart';
import 'course_providers.dart';
import 'now_provider.dart';
import 'providers.dart';

part 'practice_providers.g.dart';

/// What the learner can choose to practise.
@riverpod
Future<PracticeBook> practiceBook(Ref ref) async {
  // All watched before waiting, so none is let go of in between.
  final units = ref.watch(writtenUnitsProvider.future);
  final progress = ref.watch(progressProvider.future);
  final cards = ref.watch(cardsProvider.future);
  final now = ref.watch(nowProvider);
  return PracticeBook(
    units: await units,
    progress: await progress,
    cards: await cards,
    now: now,
  );
}
