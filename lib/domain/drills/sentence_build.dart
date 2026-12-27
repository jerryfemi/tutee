import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/exercise.dart';
import 'mix.dart';

part 'sentence_build.freezed.dart';

/// A sentence being built from word tiles, for [BuildSentenceExercise] and
/// for a [TranslateExercise] that has tiles.
///
/// Tiles are known by their position in [tiles], because the same word can
/// come twice.
@freezed
abstract class SentenceBuild with _$SentenceBuild {
  const SentenceBuild._();

  const factory SentenceBuild({
    required List<String> tiles,

    /// The tiles picked so far, in sentence order.
    @Default(<int>[]) List<int> placed,
  }) = _SentenceBuild;

  /// [exercise] marks the order, so the tiles never start out as an answer.
  factory SentenceBuild.start(
    Exercise exercise,
    List<String> tiles,
    Random random,
  ) =>
      SentenceBuild(
        tiles: mix(
          tiles,
          random: random,
          avoid: (order) => exercise.grade(order.join(' ')).passes,
        ),
      );

  bool isPlaced(int tile) => placed.contains(tile);

  SentenceBuild place(int tile) =>
      isPlaced(tile) ? this : copyWith(placed: [...placed, tile]);

  SentenceBuild takeBack(int tile) => copyWith(placed: [
        for (final i in placed)
          if (i != tile) i,
      ]);

  bool get canCheck => placed.isNotEmpty;

  /// What to pass to `exercise.grade`.
  String get sentence => [for (final i in placed) tiles[i]].join(' ');
}
