// Saves the recordings that Kaggle made as the MP3 files the app plays.
//
//   dart run tool/voice/save_clips.dart <folder>
//
// Takes the unpacked ZIP file of on_kaggle.py. Needs ffmpeg. Run
// time_mouths.dart afterwards, so Pompon's mouth moves with the words.

import 'dart:io';

import 'save_mp3.dart';

Future<void> main(List<String> args) async {
  final folder = Directory(args.single);
  final takes = [
    for (final file in folder.listSync(recursive: true))
      if (file is File && file.path.endsWith('.wav')) file,
  ];
  for (final take in takes) {
    final path = take.path
        .substring(folder.path.length)
        .replaceFirst(RegExp(r'^[/\\]+'), '')
        .replaceFirst(RegExp(r'wav$'), 'mp3');
    // The ZIP file comes from elsewhere: nothing outside the recordings.
    if (!RegExp(r'^assets/audio/[a-z0-9_/]+\.mp3$').hasMatch(path)) {
      throw FormatException('Not a recording of a lesson: $path');
    }
    await saveMp3(await take.readAsBytes(), path);
  }
  stdout.writeln('Saved ${takes.length} recordings');
}
