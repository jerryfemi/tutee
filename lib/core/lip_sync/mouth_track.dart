import '../widgets/pompon/pompon_controller.dart';
import 'french_mouth.dart';

/// The mouth shapes of one line, spread over the time it takes to say it.
class MouthTrack {
  MouthTrack(String french, this.length) : _shapes = mouthShapesFor(french);

  final Duration length;
  final List<MouthShape> _shapes;

  late final double _beats = beatsIn(_shapes);

  static double beatsIn(List<MouthShape> shapes) =>
      shapes.fold(0, (sum, shape) => sum + shape.beats);

  /// The mouth at this moment. Closed once the line is over.
  String shapeAt(Duration time) {
    var end = 0.0;
    for (final shape in _shapes) {
      end += shape.beats;
      if (time < length * (end / _beats)) return shape.viseme;
    }
    return Visemes.idle;
  }

  /// When the word that begins at this letter is said.
  Duration startOf(int letter) {
    var before = 0.0;
    for (final shape in _shapes) {
      if (shape.wordStart >= letter) break;
      before += shape.beats;
    }
    return _beats == 0 ? Duration.zero : length * (before / _beats);
  }
}
