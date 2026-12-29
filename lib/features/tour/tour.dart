import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tour.g.dart';

/// What Pompon says about each tab, in the order of the tabs.
enum TourStep {
  home('This is Home', 'Your next lesson and a small plan for today.'),
  road('This is your Road', 'Every unit on the way, and how far you have come.'),
  practice(
    'Practise any time',
    'Finish the lesson and its words come here to stay fresh.',
  ),
  me('Me is for you', 'Your plan, how fast I speak, and help.');

  const TourStep(this.title, this.message);

  final String title;
  final String message;

  bool get isLast => this == values.last;
}

/// The first look around the app, from the break in the first lesson. Null when
/// nobody is on it.
@Riverpod(keepAlive: true)
class Tour extends _$Tour {
  @override
  TourStep? build() => null;

  void start() => state = TourStep.values.first;

  void next() {
    final step = state;
    if (step == null || step.isLast) return end();
    state = TourStep.values[step.index + 1];
  }

  void end() => state = null;
}
