/// Lets Pompon's mouth keep up with real speech, for add_reactions.dart.
///
/// The original file is a demo: tap a letter, see one mouth shape. Two things
/// in it get in the way of talking:
///
/// 1. A change of shape takes half a second and can't be interrupted. Speech
///    needs about ten shapes a second, so he missed most of them.
/// 2. A little after he starts talking, the file closes his mouth and ends the
///    talking pose by itself, also in the middle of a sentence.
library;

import 'rive_format.dart';
import 'rive_keys.dart';

typedef RiveEdit = ({int start, int end, List<int> bytes});

/// How long a change of shape takes. AppMotion.mouthLead starts it early.
const mouthChangeMs = 60;

/// The file's own "ease in and out" curve, by its place in the artboard.
const _easeId = 684;
const _cubic = 2;

const _interruptible = 32;
const _onEvent = 5;

List<RiveEdit> quickMouth(List<RiveObject> objects) => [
      ..._quickChanges(objects),
      ..._withoutSelfReset(objects),
    ];

/// The mouth is the second layer. Its changes are the ones with a duration.
Iterable<RiveEdit> _quickChanges(List<RiveObject> objects) sync* {
  final layers = [
    for (final o in objects)
      if (o.type == RiveType.layer) o.start,
  ];
  for (final o in objects) {
    if (o.type != RiveType.transition ||
        o.start < layers[1] ||
        o.start > layers[2] ||
        !o.numbers.containsKey(RiveKey.transitionMs)) {
      continue;
    }
    yield (
      start: o.start,
      end: o.end,
      bytes: riveObject(RiveType.transition, {
        RiveKey.toState: riveUint(o.numbers[RiveKey.toState]!),
        RiveKey.transitionFlags: riveUint(_interruptible),
        RiveKey.transitionMs: riveUint(mouthChangeMs),
        RiveKey.transitionInterpolation: riveUint(_cubic),
        RiveKey.transitionInterpolator: riveUint(_easeId),
      }),
    );
  }
}

/// Leaves out the two listeners that react to the file's own timer. The app
/// says when he starts and stops talking.
Iterable<RiveEdit> _withoutSelfReset(List<RiveObject> objects) sync* {
  const parts = {
    RiveType.bindableEnum,
    RiveType.bindableBool,
    RiveType.dataBind,
    RiveType.listenerAction,
  };
  for (final (i, o) in objects.indexed) {
    if (o.type != RiveType.listener ||
        o.numbers[RiveKey.listenerKind] != _onEvent) {
      continue;
    }
    var last = i;
    while (last + 1 < objects.length &&
        parts.contains(objects[last + 1].type)) {
      last++;
    }
    yield (start: o.start, end: objects[last].end, bytes: const []);
  }
}
