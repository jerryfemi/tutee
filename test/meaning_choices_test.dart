import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/srs/meaning_choices.dart';

void main() {
  LessonItem item(
    String french,
    String english, [
    LessonItemType type = LessonItemType.word,
  ]) => LessonItem(id: french, type: type, french: french, english: english);

  final items = {
    for (final i in [
      item('Salut', 'Hi / Bye'),
      item('Coucou', 'Hi'),
      item('Au revoir', 'Goodbye'),
      item('Merci', 'Thank you'),
      item('Oui', 'Yes'),
      item('Comment ça va ?', 'How are you?', LessonItemType.phrase),
      item('tu / vous', 'Two ways to say "you"', LessonItemType.grammar),
    ])
      i.id: i,
  };
  const card = VocabCard(
    id: 'Salut',
    deck: Deck.lesson,
    french: 'Salut',
    english: 'Hi / Bye',
  );

  test('the right meaning and two others that can\'t pass for it', () {
    for (var seed = 0; seed < 50; seed++) {
      final choices = meaningChoices(card, items, random: Random(seed));
      expect(choices, hasLength(meaningCount));
      expect(choices.toSet(), hasLength(meaningCount));
      expect(choices, contains('Hi / Bye'));
      expect(choices, isNot(contains('Hi')));
      expect(choices, isNot(contains('Two ways to say "you"')));
    }
  });

  test('a word prefers other words to phrases', () {
    for (var seed = 0; seed < 50; seed++) {
      expect(
        meaningChoices(card, {
          for (final i in items.values)
            if (i.french != 'Coucou') i.id: i,
        }, random: Random(seed)),
        isNot(contains('Hi')),
      );
    }
  });

  test('a card whose lesson changed still gets choices', () {
    final choices = meaningChoices(
      const VocabCard(
        id: 'gone',
        deck: Deck.lesson,
        french: 'Chien',
        english: 'Dog',
      ),
      items,
    );
    expect(choices, hasLength(meaningCount));
    expect(choices, contains('Dog'));
  });
}
