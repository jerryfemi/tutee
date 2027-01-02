import 'dart:convert';
import 'dart:io';

/// A sound as the speech model writes it (one sign of the phonetic alphabet),
/// and the millisecond it is heard at.
typedef Phone = ({String sign, int ms});

/// The sounds of each recording, in the order of [lines]. Needs uv and ffmpeg;
/// the first run downloads the speech model (380 MB) and what it runs on.
Future<List<List<Phone>>> hearPhones(
  List<({String path, String french})> lines,
) async {
  if (lines.isEmpty) return const [];
  final python = await Process.start('uv', [
    'run',
    '--script',
    'tool/voice/hear_phones.py',
  ]);
  python.stdin.add(
    utf8.encode(
      jsonEncode([
        for (final line in lines) {'path': line.path, 'french': line.french},
      ]),
    ),
  );
  await python.stdin.close();
  final errors = stderr.addStream(python.stderr);
  final output = await utf8.decodeStream(python.stdout);
  await errors;
  if (await python.exitCode != 0) {
    throw const ProcessException('uv', ['tool/voice/hear_phones.py']);
  }
  return [
    for (final line in jsonDecode(output) as List)
      [
        for (final [sign as String, ms as int] in line as List)
          (sign: sign, ms: ms),
      ],
  ];
}
