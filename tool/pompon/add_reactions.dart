// Adds Pompon's reactions to his Rive file and makes his mouth quick enough
// for real speech (see quick_mouth.dart), without the Rive editor.
//
//   dart run tool/pompon/add_reactions.dart
//
// Reads pompon-original.riv (as downloaded), writes assets/rive/pompon.riv.
// The new file has one more property, `reaction`, which picks an animation
// from poses.dart. Everything the original could do still works.
//
// File format: https://rive.app/docs/runtimes/advanced-topic/format

import 'dart:io';
import 'dart:typed_data';

import 'poses.dart';
import 'quick_mouth.dart';
import 'rive_format.dart';
import 'rive_keys.dart';

const _source = 'tool/pompon/pompon-original.riv';
const _target = 'assets/rive/pompon.riv';

/// The file's own "ease in and out" curve, by its place in the artboard.
const _easeId = 684;
const _cubic = 2;
const _changeMs = 260;

void main() {
  final riv = File(_source).readAsBytesSync();
  final objects = readObjects(riv);
  int count(int type) => objects.where((o) => o.type == type).length;
  Iterable<RiveObject> ofTypes(Set<int> types) =>
      objects.where((o) => types.contains(o.type));

  final enumId = count(RiveType.dataEnum);
  final propertyId = ofTypes(RiveType.viewModelProperties).length;
  final firstAnimation = count(RiveType.animation);

  final inserts = <int, List<int>>{
    ofTypes({RiveType.viewModel}).first.start: _names(),
    ofTypes(RiveType.viewModelProperties).last.end: riveObject(
      RiveType.viewModelPropertyEnum,
      {RiveKey.viewModelName: riveText('reaction'), RiveKey.enumId: riveUint(enumId)},
    ),
    ofTypes(RiveType.viewModelInstanceValues).last.end: riveObject(
      RiveType.viewModelInstanceEnum,
      {RiveKey.instancePropertyId: riveUint(propertyId), RiveKey.instanceEnum: riveUint(0)},
    ),
    ofTypes({RiveType.stateMachine}).first.start: [
      for (final reaction in reactions) ..._animation(reaction),
    ],
    ofTypes({RiveType.listener}).first.start: _layer(propertyId, firstAnimation),
  };

  final edits = [
    for (final MapEntry(key: at, :value) in inserts.entries)
      (start: at, end: at, bytes: value),
    ...quickMouth(objects),
  ]..sort((a, b) => a.start.compareTo(b.start));

  final out = BytesBuilder();
  var from = 0;
  for (final edit in edits) {
    out
      ..add(riv.sublist(from, edit.start))
      ..add(edit.bytes);
    from = edit.end;
  }
  out.add(riv.sublist(from));
  File(_target).writeAsBytesSync(out.takeBytes());
  stdout.writeln('$_target: added ${reactions.map((r) => r.name).join(', ')}');
}

/// The choices of `reaction`: none, then every pose.
List<int> _names() => [
      ...riveObject(RiveType.dataEnum, {RiveKey.enumName: riveText('reactionsEnum')}),
      for (final name in ['none', ...reactions.map((r) => r.name)])
        ...riveObject(RiveType.dataEnumValue, {RiveKey.enumValue: riveText(name)}),
    ];

List<int> _animation(Reaction reaction) => [
      ...riveObject(RiveType.animation, {
        RiveKey.animationName: riveText(reaction.name),
        RiveKey.duration: riveUint(reaction.frames),
        RiveKey.loop: riveUint(reaction.loops ? 1 : 0),
      }),
      for (final part in reaction.moves.entries) ...[
        ...riveObject(RiveType.keyedObject, {RiveKey.objectId: riveUint(part.key)}),
        for (final move in part.value.entries) ...[
          ...riveObject(RiveType.keyedProperty, {
            RiveKey.propertyKey: riveUint(_keyOf(part.key, move.key)),
          }),
          for (final frame in move.value.entries)
            ...riveObject(RiveType.keyFrame, {
              RiveKey.frame: riveUint(frame.key),
              RiveKey.frameInterpolation: riveUint(_cubic),
              RiveKey.frameInterpolator: riveUint(_easeId),
              RiveKey.frameValue: riveNumber(frame.value),
            }),
        ],
      ],
    ];

/// A layer above the others, so a reaction wins over idling and blinking. Its
/// first state is empty and changes nothing.
List<int> _layer(int propertyId, int firstAnimation) {
  const none = 0, firstReaction = 4;
  List<int> when(int value, int state) => [
        ...riveObject(RiveType.transition, {
          RiveKey.toState: riveUint(state),
          RiveKey.transitionFlags: riveUint(32), // may be interrupted
          RiveKey.transitionMs: riveUint(_changeMs),
          RiveKey.transitionInterpolation: riveUint(_cubic),
          RiveKey.transitionInterpolator: riveUint(_easeId),
        }),
        ...riveObject(RiveType.condition, {}),
        ...riveObject(RiveType.bindableEnum, {}),
        ...riveObject(RiveType.dataBind, {
          RiveKey.boundProperty: riveUint(RiveKey.bindableEnumValue),
          RiveKey.boundPath: [2, 0, propertyId], // two steps: view model, property
        }),
        ...riveObject(RiveType.comparator, {}),
        ...riveObject(RiveType.enumComparator, {RiveKey.comparedTo: riveUint(value)}),
      ];

  return [
    ...riveObject(RiveType.layer, {RiveKey.layerName: riveText('reactions')}),
    ...riveObject(RiveType.animationState, {}),
    ...riveObject(RiveType.entryState, {}),
    ...riveObject(RiveType.transition, {RiveKey.toState: riveUint(none)}),
    ...riveObject(RiveType.exitState, {}),
    ...riveObject(RiveType.anyState, {}),
    ...when(0, none),
    for (var i = 0; i < reactions.length; i++) ...when(i + 1, firstReaction + i),
    for (var i = 0; i < reactions.length; i++)
      ...riveObject(RiveType.animationState, {
        RiveKey.stateAnimation: riveUint(firstAnimation + i),
      }),
  ];
}

/// Bones and drawing points store their place under different keys.
int _keyOf(int part, Move move) => switch (move) {
      Move.x => Part.isBone(part) ? 90 : (Part.isPupil(part) ? 13 : 24),
      Move.y => Part.isBone(part) ? 91 : (Part.isPupil(part) ? 14 : 25),
      Move.turn => Part.isBone(part) ? 15 : 82,
      Move.stretch => 16,
      Move.reach => 83,
      Move.curveIn => 84,
      Move.curveOut => 86,
    };
