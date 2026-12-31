import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/services/sound.dart';
import 'package:tutee/core/widgets/example_card.dart';
import 'package:tutee/core/widgets/speaker_button.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/features/lesson/drills/word_card.dart';

import 'support/lesson_helpers.dart';

void main() {
  testWidgets("a new word's example plays Pompon's recording of it", (
    tester,
  ) async {
    await showDrill(
      tester,
      (_) => WordCard(
        item: const LessonItem(
          id: 'bonjour',
          type: LessonItemType.word,
          french: 'Bonjour',
          english: 'Hello',
          audio: 'bonjour.mp3',
          exampleFrench: 'Bonjour, madame.',
          exampleAudio: 'bonjour_madame.mp3',
          exampleEnglish: "Hello, ma'am.",
        ),
        number: 1,
        total: 3,
        onDone: () {},
      ),
    );
    await tester.pumpAndSettle();
    final button = tester.widget<SpeakerButton>(
      find.descendant(
        of: find.byType(ExampleCard),
        matching: find.byType(SpeakerButton),
      ),
    );
    expect(
      button.sound,
      const Sound.french('Bonjour, madame.', asset: 'bonjour_madame.mp3'),
    );
  });
}
