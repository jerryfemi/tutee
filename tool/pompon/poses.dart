/// Pompon's reactions, for add_reactions.dart.
///
/// 60 frames are one second. Angles are in radians. Left and right are as seen
/// on the screen.
library;

class Reaction {
  const Reaction(
    this.name, {
    required this.frames,
    required this.moves,
    this.loops = true,
  });

  final String name;
  final int frames;
  final bool loops;

  /// For each part: what moves, and its value at each frame.
  final Map<int, Map<Move, Map<int, double>>> moves;
}

enum Move {
  x,
  y,
  turn,

  /// How tall a bone is: 1 is normal, less is a squash.
  stretch,

  /// How far a curve bends at a drawing point.
  reach,

  /// The direction of the curve on each side of a drawing point.
  curveIn,
  curveOut,
}

/// The parts of Pompon that reactions move, by their place in his file. The
/// file gives them no names.
abstract final class Part {
  static const root = 206;
  static const body = 211;
  static const hairRight = 213;
  static const hairMiddle = 214;
  static const hairLeft = 215;
  static const rightArm = 216;
  static const rightHand = 217;
  static const leftArm = 218;
  static const leftHand = 219;
  static const upperLip = 319;
  static const mouthLeft = 321;
  static const lowerLip = 323;
  static const mouthRight = 325;
  static const rightPupil = 357;
  static const leftPupil = 368;
  static const rightLid = 383;
  static const rightLowerLid = 387;
  static const leftLid = 394;
  static const leftLowerLid = 398;

  static bool isBone(int part) => part <= leftHand;
  static bool isPupil(int part) => part == rightPupil || part == leftPupil;
}

const reactions = [
  Reaction('wave', frames: 72, moves: {
    Part.mouthLeft: {
      Move.x: {0: -52.0},
      Move.y: {0: -8.0},
      Move.turn: {0: 2.2},
      Move.reach: {0: 8.0},
    },
    Part.mouthRight: {
      Move.x: {0: 52.0},
      Move.y: {0: -8.0},
      Move.turn: {0: -2.2},
      Move.reach: {0: 8.0},
    },
    Part.upperLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 6.0},
      Move.turn: {0: 3.142},
      Move.reach: {0: 26.0},
    },
    Part.lowerLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 42.0},
      Move.turn: {0: 0.0},
      Move.reach: {0: 34.0},
    },
    Part.rightArm: {
      Move.y: {0: 104.0},
      Move.turn: {0: 0.95},
    },
    Part.rightHand: {
      Move.turn: {0: -0.35, 18: 0.55, 36: -0.35, 54: 0.55, 72: -0.35},
    },
    Part.body: {
      Move.turn: {0: -0.05, 36: -0.02, 72: -0.05},
    },
  }),
  Reaction('sad', frames: 120, moves: {
    Part.mouthLeft: {
      Move.x: {0: -30.0},
      Move.y: {0: 14.0},
      Move.turn: {0: -1.9},
      Move.reach: {0: 2.0},
    },
    Part.mouthRight: {
      Move.x: {0: 30.0},
      Move.y: {0: 14.0},
      Move.turn: {0: 1.9},
      Move.reach: {0: 2.0},
    },
    Part.upperLip: {
      Move.x: {0: 0.0},
      Move.y: {0: -6.0},
      Move.turn: {0: 3.142},
      Move.reach: {0: 17.0},
    },
    Part.lowerLip: {
      Move.x: {0: 0.0},
      Move.y: {0: -4.0},
      Move.turn: {0: 0.0},
      Move.reach: {0: 15.0},
    },
    Part.rightLid: {
      Move.y: {0: -19.0},
      Move.curveIn: {0: 3.62},
      Move.curveOut: {0: 0.48},
    },
    Part.leftLid: {
      Move.y: {0: -19.0},
      Move.curveIn: {0: 2.66},
      Move.curveOut: {0: -0.48},
    },
    Part.rightPupil: {
      Move.x: {0: 98.0},
      Move.y: {0: 7.411},
    },
    Part.leftPupil: {
      Move.x: {0: 6.12},
      Move.y: {0: 7.411},
    },
    Part.body: {
      Move.turn: {0: 0.05, 60: 0.07, 120: 0.05},
      Move.x: {0: 78.0, 60: 74.0, 120: 78.0},
    },
    Part.root: {
      Move.stretch: {0: 0.96, 60: 0.94, 120: 0.96},
    },
    Part.rightArm: {
      Move.turn: {0: 2.95},
    },
    Part.leftArm: {
      Move.turn: {0: -2.95},
    },
    Part.hairRight: {
      Move.turn: {0: 1.5},
    },
    Part.hairMiddle: {
      Move.turn: {0: 0.9},
    },
    Part.hairLeft: {
      Move.turn: {0: -1.4},
    },
  }),
  Reaction('happy', frames: 48, moves: {
    Part.mouthLeft: {
      Move.x: {0: -52.0},
      Move.y: {0: -8.0},
      Move.turn: {0: 2.2},
      Move.reach: {0: 8.0},
    },
    Part.mouthRight: {
      Move.x: {0: 52.0},
      Move.y: {0: -8.0},
      Move.turn: {0: -2.2},
      Move.reach: {0: 8.0},
    },
    Part.upperLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 6.0},
      Move.turn: {0: 3.142},
      Move.reach: {0: 26.0},
    },
    Part.lowerLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 42.0},
      Move.turn: {0: 0.0},
      Move.reach: {0: 34.0},
    },
    Part.rightArm: {
      Move.y: {0: 106.0},
      Move.turn: {0: 1.15, 24: 0.8, 48: 1.15},
    },
    Part.leftArm: {
      Move.y: {0: -116.0},
      Move.turn: {0: -1.15, 24: -0.8, 48: -1.15},
    },
    Part.root: {
      Move.stretch: {0: 0.93, 24: 1.06, 48: 0.93},
    },
    Part.body: {
      Move.turn: {0: -0.04, 24: 0.04, 48: -0.04},
    },
  }),
  Reaction('offline', frames: 240, moves: {
    Part.mouthLeft: {
      Move.x: {0: -20.0},
      Move.y: {0: 4.0},
      Move.turn: {0: 1.8},
      Move.reach: {0: 1.5},
    },
    Part.mouthRight: {
      Move.x: {0: 20.0},
      Move.y: {0: 1.0},
      Move.turn: {0: -2.3},
      Move.reach: {0: 1.5},
    },
    Part.upperLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 1.0},
      Move.turn: {0: 3.142},
      Move.reach: {0: 9.0},
    },
    Part.lowerLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 3.0},
      Move.turn: {0: 0.0},
      Move.reach: {0: 9.0},
    },
    Part.rightPupil: {
      Move.x: {0: 89.0, 70: 89.0, 110: 107.0, 190: 107.0, 240: 89.0},
      Move.y: {0: -5.589},
    },
    Part.leftPupil: {
      Move.x: {0: -2.88, 70: -2.88, 110: 15.12, 190: 15.12, 240: -2.88},
      Move.y: {0: -5.589},
    },
    Part.body: {
      Move.turn: {0: -0.05, 70: -0.05, 110: 0.05, 190: 0.05, 240: -0.05},
    },
    Part.rightArm: {
      Move.turn: {0: 2.6, 110: 2.2, 240: 2.6},
    },
  }),
  Reaction('oops', frames: 90, moves: {
    Part.mouthLeft: {
      Move.x: {0: -17.0},
      Move.y: {0: 8.0},
      Move.turn: {0: 1.571},
      Move.reach: {0: 10.0},
    },
    Part.mouthRight: {
      Move.x: {0: 17.0},
      Move.y: {0: 8.0},
      Move.turn: {0: -1.571},
      Move.reach: {0: 10.0},
    },
    Part.upperLip: {
      Move.x: {0: 0.0},
      Move.y: {0: -10.0},
      Move.turn: {0: 3.142},
      Move.reach: {0: 10.0},
    },
    Part.lowerLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 28.0},
      Move.turn: {0: 0.0},
      Move.reach: {0: 10.0},
    },
    Part.rightArm: {
      Move.y: {0: 106.0},
      Move.turn: {0: 1.75},
    },
    Part.leftArm: {
      Move.y: {0: -116.0},
      Move.turn: {0: -1.75},
    },
    Part.rightLid: {
      Move.y: {0: -39.0},
      Move.x: {0: 0.0},
    },
    Part.rightLowerLid: {
      Move.y: {0: 38.0},
      Move.x: {0: 0.0},
    },
    Part.leftLid: {
      Move.y: {0: -39.0},
      Move.x: {0: 0.0},
    },
    Part.leftLowerLid: {
      Move.y: {0: 38.0},
      Move.x: {0: 0.0},
    },
    Part.rightHand: {
      Move.turn: {0: -1.0},
    },
    Part.leftHand: {
      Move.turn: {0: 1.0},
    },
    Part.hairRight: {
      Move.turn: {0: 0.35, 45: 0.45, 90: 0.35},
    },
    Part.hairMiddle: {
      Move.turn: {0: 0.0},
    },
    Part.hairLeft: {
      Move.turn: {0: -0.3, 45: -0.4, 90: -0.3},
    },
    Part.root: {
      Move.stretch: {0: 1.02},
    },
  }),
  Reaction('splash', frames: 110, loops: false, moves: {
    Part.mouthLeft: {
      Move.x: {0: -52.0},
      Move.y: {0: -8.0},
      Move.turn: {0: 2.2},
      Move.reach: {0: 8.0},
    },
    Part.mouthRight: {
      Move.x: {0: 52.0},
      Move.y: {0: -8.0},
      Move.turn: {0: -2.2},
      Move.reach: {0: 8.0},
    },
    Part.upperLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 6.0},
      Move.turn: {0: 3.142},
      Move.reach: {0: 26.0},
    },
    Part.lowerLip: {
      Move.x: {0: 0.0},
      Move.y: {0: 42.0},
      Move.turn: {0: 0.0},
      Move.reach: {0: 34.0},
    },
    Part.root: {
      Move.x: {0: 250.216},
      Move.y: {0: 1000.0, 20: 440.0, 32: 514.0, 110: 514.0},
      Move.stretch: {0: 1.1, 20: 1.08, 32: 0.86, 42: 1.05, 52: 1.0, 110: 1.0},
    },
    Part.rightArm: {
      Move.turn: {0: 2.6, 44: 2.6, 58: 0.95, 110: 0.95},
      Move.y: {0: 123.7, 44: 123.7, 58: 104.0, 110: 104.0},
    },
    Part.rightHand: {
      Move.turn: {0: 0.38, 58: -0.35, 71: 0.55, 84: -0.35, 97: 0.55, 110: 0.1},
    },
  }),
];
