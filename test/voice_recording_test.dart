import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/voice/gemini_voice.dart';
import '../tool/voice/spoken_line.dart';

/// Answers one request like Gemini would, and keeps what it was asked.
Future<(HttpServer, Future<Map<String, dynamic>>)> _fakeGemini(
  int status,
  Object answer,
) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  final asked = server.first.then((request) async {
    final body = jsonDecode(await utf8.decodeStream(request));
    request.response
      ..statusCode = status
      ..write(jsonEncode(answer));
    await request.response.close();
    return {
      'key': request.headers.value('x-goog-api-key'),
      ...body as Map<String, dynamic>,
    };
  });
  return (server, asked);
}

GeminiVoice _voiceAt(HttpServer server) => GeminiVoice(
  apiKey: 'test',
  model: 'a-model',
  voice: 'Puck',
  language: 'fr-FR',
  style: 'warm',
  endpoint: Uri.parse('http://127.0.0.1:${server.port}/'),
);

void main() {
  group('lines to record', () {
    test('every audio file of Unit 1 has one French line', () {
      final unit = File('assets/content/a1/unit_01.json').readAsStringSync();
      final lines = spokenLinesIn(jsonDecode(unit));
      final paths = lines.map((line) => line.path);
      expect(paths.toSet(), hasLength(lines.length));
      expect(paths, everyElement(startsWith('assets/audio/a1/u01/')));
      final bonjour = lines.firstWhere((l) => l.path.endsWith('/bonjour.mp3'));
      expect(bonjour.french, 'Bonjour');
    });

    test('a drill that hides its French is recorded from the answer', () {
      final lines = spokenLinesIn([
        {'audio': 'a.mp3', 'answer': 'Salut'},
      ]);
      expect(lines.single.french, 'Salut');
    });

    test('two different lines cannot share a file', () {
      expect(
        () => spokenLinesIn([
          {'audio': 'a.mp3', 'french': 'Salut'},
          {'audio': 'a.mp3', 'french': 'Bonsoir'},
        ]),
        throwsFormatException,
      );
    });
  });

  // Flutter's tests block real requests, even to this computer.
  group('Gemini', () {
    setUp(() => HttpOverrides.global = null);

    test('is asked for the line, and its audio comes back', () async {
      final (server, asked) = await _fakeGemini(200, {
        'steps': [
          {
            'type': 'model_output',
            'content': [
              {
                'type': 'audio',
                'data': base64Encode([1, 2, 3]),
              },
            ],
          },
        ],
      });
      addTearDown(server.close);
      final voice = _voiceAt(server);
      addTearDown(voice.close);

      expect(await voice.say('Bonsoir'), [1, 2, 3]);
      final request = await asked;
      expect(request['key'], 'test');
      expect(request['model'], 'a-model');
      final content = request['input'][0]['content'][0];
      expect(content['text'], 'Bonsoir');
      expect(content['annotations'][0]['style'], 'warm');
      expect(request['generation_config']['speech_config'], [
        {'voice': 'Puck', 'language': 'fr-FR'},
      ]);
    });

    test('says when to try again after too many requests', () async {
      final (server, _) = await _fakeGemini(429, {
        'error': 'Rate limit exceeded. Please retry in 41s.',
      });
      addTearDown(server.close);
      final voice = _voiceAt(server);
      addTearDown(voice.close);
      await expectLater(
        voice.say('Bonsoir'),
        throwsA(
          isA<GeminiException>()
              .having((e) => e.outOfRequests, 'out', isTrue)
              .having((e) => e.retryIn?.inSeconds, 'wait', 42),
        ),
      );
    });
  });
}
