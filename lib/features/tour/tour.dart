import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tour.g.dart';

/// What Pompon says about each tab, in the order of the tabs, and then about
/// the first lesson.
enum TourStep {
  home('This is Home', 'Your next lesson and a small plan for today.'),
  road('This is your Road', 'Every unit on the way, in order.'),
  practice(
    'Practice any time',
    'Words you learn come here, so you keep them.',
  ),
  me('Me is for you', 'Your plan, how fast I speak, and help.'),
  start(
    'Start here',
    'Your next lesson is always on Home. This is your first one.',
  );

  const TourStep(this.title, this.message);

  final String title;
  final String message;

  /// The tab that is lit. The first lesson is on Home.
  int get tab => this == start ? home.index : index;

  bool get isLast => this == values.last;
}

/// The first look around the app, right after the welcome. Null when nobody is
/// on it.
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

/// On the lesson card of Home, so that the tour's last step can point at it.
@Riverpod(keepAlive: true)
GlobalKey lessonCardAnchor(Ref ref) => GlobalKey();
