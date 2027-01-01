import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/progress_repository.dart';

void main() {
  const progressKey = 'tutee.progress';
  const cardsKey = 'tutee.cards';
  const learner = UserProgress(completedLessonIds: {'a1-u01-l1'});
  final card = VocabCard(
    id: 'bonjour',
    deck: Deck.values.first,
    french: 'bonjour',
    english: 'hello',
  );

  /// Things a save could turn into: cut off, not what the app writes, and a
  /// shape from some other version.
  final broken = <Object>[
    '{"completedLessonIds": ["a1-',
    '',
    '"hello"',
    'null',
    '{"completedLessonIds": 7}',
    42,
  ];

  final repository = ProgressRepository();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<SharedPreferences> prefs() => SharedPreferences.getInstance();

  test('a new learner starts empty', () async {
    expect(await repository.loadProgress(), const UserProgress());
    expect(await repository.loadCards(), isEmpty);
  });

  test('progress saved before there was a second copy is kept', () async {
    SharedPreferences.setMockInitialValues({
      progressKey: jsonEncode(learner.toJson()),
      cardsKey: jsonEncode([card.toJson()]),
    });
    expect(await repository.loadProgress(), learner);
    expect(await repository.loadCards(), [card]);
    final saved = await prefs();
    expect(saved.get('$progressKey.backup'), saved.get(progressKey));
    expect(saved.get('$cardsKey.backup'), saved.get(cardsKey));
  });

  test('a save that cannot be read opens the second copy', () async {
    for (final damage in broken) {
      SharedPreferences.setMockInitialValues({});
      await repository.saveProgress(learner);
      await repository.saveCards([card]);
      SharedPreferences.setMockInitialValues({
        progressKey: damage,
        '$progressKey.backup': jsonEncode(learner.toJson()),
        cardsKey: damage,
        '$cardsKey.backup': jsonEncode([card.toJson()]),
      });
      expect(await repository.loadProgress(), learner, reason: '$damage');
      expect(await repository.loadCards(), [card], reason: '$damage');
      // Put right, and what was there is not thrown away.
      final saved = await prefs();
      expect(saved.get(progressKey), jsonEncode(learner.toJson()));
      expect(saved.get('$progressKey.unreadable'), '$damage');
    }
  });

  test('with no copy to open, the learner starts again', () async {
    SharedPreferences.setMockInitialValues({
      progressKey: '{"oops',
      cardsKey: '{"oops',
    });
    expect(await repository.loadProgress(), const UserProgress());
    expect(await repository.loadCards(), isEmpty);
    await repository.saveProgress(learner);
    expect(await repository.loadProgress(), learner);
    expect((await prefs()).get('$progressKey.unreadable'), '{"oops');
  });

  test('a missing save opens the second copy', () async {
    SharedPreferences.setMockInitialValues({
      '$progressKey.backup': jsonEncode(learner.toJson()),
    });
    expect(await repository.loadProgress(), learner);
  });
}
