import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/domain/course/recordings.dart';

void main() {
  test('finds a line however it ends, but not as a question', () {
    final recordings = Recordings({'Salut': 'salut.mp3'});
    expect(recordings['Salut !'], 'salut.mp3');
    expect(recordings['salut.'], 'salut.mp3');
    expect(recordings['Salut ?'], isNull);
    expect(recordings[null], isNull);
  });

  test('knows words, examples and right answers of every unit', () {
    const unit = Unit(
      id: 'a1-u01',
      level: CefrLevel.a1,
      number: 1,
      title: 'Hello',
      goals: [],
      lessons: [
        Lesson(
          id: 'a1-u01-l1',
          title: 'Hello',
          items: [
            LessonItem(
              id: 'bonjour',
              type: LessonItemType.word,
              french: 'Bonjour',
              english: 'Hello',
              audio: 'word.mp3',
              exampleFrench: 'Bonjour, madame.',
              exampleAudio: 'example.mp3',
            ),
          ],
          exercises: [],
        ),
      ],
      answers: [RecordedLine(french: 'Merci, Awa !', audio: 'answer.mp3')],
    );
    final recordings = Recordings.inUnits([unit]);
    expect(recordings['Bonjour'], 'word.mp3');
    expect(recordings['Bonjour, madame.'], 'example.mp3');
    expect(recordings['Merci, Awa !'], 'answer.mp3');
  });
}
