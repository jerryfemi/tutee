import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Google said no: a wrong key, or no requests left for today.
class GeminiException implements Exception {
  const GeminiException(this.status, this.message);
  final int status;
  final String message;

  bool get outOfRequests => status == HttpStatus.tooManyRequests;

  /// How long Google asks us to wait, when it says so in seconds.
  Duration? get retryIn {
    final seconds = RegExp(r'retry in (\d+)(\.\d+)?s').firstMatch(message)?[1];
    return seconds == null ? null : Duration(seconds: int.parse(seconds) + 1);
  }

  @override
  String toString() => 'Gemini answered $status: $message';
}

/// Turns text into speech with Gemini.
///
/// API: https://ai.google.dev/gemini-api/docs/speech-generation
class GeminiVoice {
  GeminiVoice({
    required this.apiKey,
    required this.model,
    required this.voice,
    required this.language,
    required this.style,
    Uri? endpoint,
  }) : _endpoint = endpoint ?? _google;

  static final _google = Uri.https(
    'generativelanguage.googleapis.com',
    '/v1beta/interactions',
  );

  final String apiKey;
  final String model;
  final String voice;
  final String language;
  final String style;
  final Uri _endpoint;
  final _client = HttpClient();

  /// [text] spoken aloud, as a WAV file.
  Future<Uint8List> say(String text) async {
    final request = await _client.postUrl(_endpoint);
    request.headers
      ..contentType = ContentType.json
      ..set('x-goog-api-key', apiKey);
    request.write(jsonEncode(_body(text)));
    final response = await request.close();
    final body = await utf8.decodeStream(response);
    if (response.statusCode != HttpStatus.ok) {
      throw GeminiException(response.statusCode, body);
    }
    return _audioIn(jsonDecode(body));
  }

  void close() => _client.close();

  Map<String, Object> _body(String text) => {
    'model': model,
    'input': [
      {
        'type': 'user_input',
        'content': [
          {
            'type': 'text',
            'text': text,
            'annotations': [
              {'type': 'speech_metadata', 'style': style},
            ],
          },
        ],
      },
    ],
    'response_format': {'type': 'audio'},
    'generation_config': {
      'speech_config': [
        {'voice': voice, 'language': language},
      ],
    },
  };

  Uint8List _audioIn(Object? json) {
    if (json case {'steps': final List<dynamic> steps}) {
      for (final step in steps.reversed) {
        if (step case {
          'type': 'model_output',
          'content': final List<dynamic> content,
        }) {
          for (final part in content) {
            if (part case {'type': 'audio', 'data': final String data}) {
              return base64Decode(data);
            }
          }
        }
      }
    }
    throw const FormatException('Gemini sent no audio');
  }
}
