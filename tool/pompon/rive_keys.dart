/// Rive's own numbers for the object types and properties we use, from the
/// runtime's generated headers.
library;

abstract final class RiveType {
  static const keyedObject = 25;
  static const keyedProperty = 26;
  static const keyFrame = 30;
  static const animation = 31;
  static const stateMachine = 53;
  static const layer = 57;
  static const animationState = 61;
  static const anyState = 62;
  static const entryState = 63;
  static const exitState = 64;
  static const transition = 65;
  static const listener = 114;
  static const listenerAction = 487;
  static const viewModelInstanceEnum = 432;
  static const viewModel = 435;
  static const dataEnum = 438;
  static const viewModelPropertyEnum = 439;
  static const dataEnumValue = 445;
  static const dataBind = 447;
  static const bindableEnum = 474;
  static const bindableBool = 472;
  static const comparator = 479;
  static const condition = 482;
  static const enumComparator = 485;

  static const viewModelProperties = {viewModelPropertyEnum, 448};
  static const viewModelInstanceValues = {viewModelInstanceEnum, 449};
}

abstract final class RiveKey {
  static const objectId = 51;
  static const propertyKey = 53;
  static const animationName = 55;
  static const duration = 57;
  static const loop = 59;
  static const frame = 67;
  static const frameInterpolation = 68;
  static const frameInterpolator = 69;
  static const frameValue = 70;
  static const layerName = 138;
  static const stateAnimation = 149;
  static const toState = 151;
  static const transitionFlags = 152;
  static const transitionMs = 158;
  static const transitionInterpolation = 349;
  static const transitionInterpolator = 350;
  static const listenerKind = 225;
  static const instancePropertyId = 554;
  static const viewModelName = 557;
  static const instanceEnum = 560;
  static const enumName = 572;
  static const enumId = 574;
  static const enumValue = 578;
  static const boundProperty = 586;
  static const boundPath = 588;
  static const bindableEnumValue = 637;
  static const comparedTo = 653;
}
