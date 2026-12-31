import 'package:freezed_annotation/freezed_annotation.dart';

part 'recorded_line.freezed.dart';
part 'recorded_line.g.dart';

/// A French line and Pompon's recording of it.
@freezed
abstract class RecordedLine with _$RecordedLine {
  const factory RecordedLine({
    required String french,

    /// Asset path of the MP3.
    required String audio,
  }) = _RecordedLine;

  factory RecordedLine.fromJson(Map<String, dynamic> json) =>
      _$RecordedLineFromJson(json);
}
