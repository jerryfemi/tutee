// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'syllabus.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Syllabus {

 List<LevelSummary> get levels;
/// Create a copy of Syllabus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyllabusCopyWith<Syllabus> get copyWith => _$SyllabusCopyWithImpl<Syllabus>(this as Syllabus, _$identity);

  /// Serializes this Syllabus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Syllabus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Syllabus&&const DeepCollectionEquality().equals(other.levels, _this.levels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Syllabus;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.levels));
}

@override
String toString() {
  final _this = this as Syllabus;
  return 'Syllabus(levels: ${_this.levels})';
}


}

/// @nodoc
abstract mixin class $SyllabusCopyWith<$Res>  {
  factory $SyllabusCopyWith(Syllabus value, $Res Function(Syllabus) _then) = _$SyllabusCopyWithImpl;
@useResult
$Res call({
 List<LevelSummary> levels
});




}
/// @nodoc
class _$SyllabusCopyWithImpl<$Res>
    implements $SyllabusCopyWith<$Res> {
  _$SyllabusCopyWithImpl(this._self, this._then);

  final Syllabus _self;
  final $Res Function(Syllabus) _then;

/// Create a copy of Syllabus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? levels = null,}) {
  return _then(Syllabus(
levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as List<LevelSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [Syllabus].
extension SyllabusPatterns on Syllabus {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Syllabus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Syllabus() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Syllabus value)  $default,){
final _that = this;
switch (_that) {
case _Syllabus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Syllabus value)?  $default,){
final _that = this;
switch (_that) {
case _Syllabus() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LevelSummary> levels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Syllabus() when $default != null:
return $default(_that.levels);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LevelSummary> levels)  $default,) {final _that = this;
switch (_that) {
case _Syllabus():
return $default(_that.levels);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LevelSummary> levels)?  $default,) {final _that = this;
switch (_that) {
case _Syllabus() when $default != null:
return $default(_that.levels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Syllabus extends Syllabus {
  const _Syllabus({required  List<LevelSummary> levels}): _levels = levels,super._();
  factory _Syllabus.fromJson(Map<String, dynamic> json) => _$SyllabusFromJson(json);

 final  List<LevelSummary> _levels;
@override List<LevelSummary> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}


/// Create a copy of Syllabus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyllabusCopyWith<_Syllabus> get copyWith => __$SyllabusCopyWithImpl<_Syllabus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyllabusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Syllabus&&const DeepCollectionEquality().equals(other.levels, _levels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_levels));
}

@override
String toString() {
    return 'Syllabus(levels: $levels)';
}


}

/// @nodoc
abstract mixin class _$SyllabusCopyWith<$Res> implements $SyllabusCopyWith<$Res> {
  factory _$SyllabusCopyWith(_Syllabus value, $Res Function(_Syllabus) _then) = __$SyllabusCopyWithImpl;
@override @useResult
$Res call({
 List<LevelSummary> levels
});




}
/// @nodoc
class __$SyllabusCopyWithImpl<$Res>
    implements _$SyllabusCopyWith<$Res> {
  __$SyllabusCopyWithImpl(this._self, this._then);

  final _Syllabus _self;
  final $Res Function(_Syllabus) _then;

/// Create a copy of Syllabus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? levels = null,}) {
  return _then(_Syllabus(
levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<LevelSummary>,
  ));
}


}


/// @nodoc
mixin _$LevelSummary {

 CefrLevel get level; String get description;/// Cumulative guided-study hours to reach this level, e.g. "60-100".
 String get estimatedHours; List<UnitSummary> get units;
/// Create a copy of LevelSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LevelSummaryCopyWith<LevelSummary> get copyWith => _$LevelSummaryCopyWithImpl<LevelSummary>(this as LevelSummary, _$identity);

  /// Serializes this LevelSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LevelSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LevelSummary&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.estimatedHours, _this.estimatedHours) || other.estimatedHours == _this.estimatedHours)&&const DeepCollectionEquality().equals(other.units, _this.units));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LevelSummary;
  return Object.hash(runtimeType,_this.level,_this.description,_this.estimatedHours,const DeepCollectionEquality().hash(_this.units));
}

@override
String toString() {
  final _this = this as LevelSummary;
  return 'LevelSummary(level: ${_this.level}, description: ${_this.description}, estimatedHours: ${_this.estimatedHours}, units: ${_this.units})';
}


}

/// @nodoc
abstract mixin class $LevelSummaryCopyWith<$Res>  {
  factory $LevelSummaryCopyWith(LevelSummary value, $Res Function(LevelSummary) _then) = _$LevelSummaryCopyWithImpl;
@useResult
$Res call({
 CefrLevel level, String description, String estimatedHours, List<UnitSummary> units
});




}
/// @nodoc
class _$LevelSummaryCopyWithImpl<$Res>
    implements $LevelSummaryCopyWith<$Res> {
  _$LevelSummaryCopyWithImpl(this._self, this._then);

  final LevelSummary _self;
  final $Res Function(LevelSummary) _then;

/// Create a copy of LevelSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? description = null,Object? estimatedHours = null,Object? units = null,}) {
  return _then(LevelSummary(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CefrLevel,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,estimatedHours: null == estimatedHours ? _self.estimatedHours : estimatedHours // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as List<UnitSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [LevelSummary].
extension LevelSummaryPatterns on LevelSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LevelSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LevelSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LevelSummary value)  $default,){
final _that = this;
switch (_that) {
case _LevelSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LevelSummary value)?  $default,){
final _that = this;
switch (_that) {
case _LevelSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CefrLevel level,  String description,  String estimatedHours,  List<UnitSummary> units)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LevelSummary() when $default != null:
return $default(_that.level,_that.description,_that.estimatedHours,_that.units);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CefrLevel level,  String description,  String estimatedHours,  List<UnitSummary> units)  $default,) {final _that = this;
switch (_that) {
case _LevelSummary():
return $default(_that.level,_that.description,_that.estimatedHours,_that.units);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CefrLevel level,  String description,  String estimatedHours,  List<UnitSummary> units)?  $default,) {final _that = this;
switch (_that) {
case _LevelSummary() when $default != null:
return $default(_that.level,_that.description,_that.estimatedHours,_that.units);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LevelSummary implements LevelSummary {
  const _LevelSummary({required this.level, required this.description, required this.estimatedHours, required  List<UnitSummary> units}): _units = units;
  factory _LevelSummary.fromJson(Map<String, dynamic> json) => _$LevelSummaryFromJson(json);

@override final  CefrLevel level;
@override final  String description;
/// Cumulative guided-study hours to reach this level, e.g. "60-100".
@override final  String estimatedHours;
 final  List<UnitSummary> _units;
@override List<UnitSummary> get units {
  if (_units is EqualUnmodifiableListView) return _units;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_units);
}


/// Create a copy of LevelSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LevelSummaryCopyWith<_LevelSummary> get copyWith => __$LevelSummaryCopyWithImpl<_LevelSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LevelSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LevelSummary&&(identical(other.level, level) || other.level == level)&&(identical(other.description, description) || other.description == description)&&(identical(other.estimatedHours, estimatedHours) || other.estimatedHours == estimatedHours)&&const DeepCollectionEquality().equals(other.units, _units));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level,description,estimatedHours,const DeepCollectionEquality().hash(_units));
}

@override
String toString() {
    return 'LevelSummary(level: $level, description: $description, estimatedHours: $estimatedHours, units: $units)';
}


}

/// @nodoc
abstract mixin class _$LevelSummaryCopyWith<$Res> implements $LevelSummaryCopyWith<$Res> {
  factory _$LevelSummaryCopyWith(_LevelSummary value, $Res Function(_LevelSummary) _then) = __$LevelSummaryCopyWithImpl;
@override @useResult
$Res call({
 CefrLevel level, String description, String estimatedHours, List<UnitSummary> units
});




}
/// @nodoc
class __$LevelSummaryCopyWithImpl<$Res>
    implements _$LevelSummaryCopyWith<$Res> {
  __$LevelSummaryCopyWithImpl(this._self, this._then);

  final _LevelSummary _self;
  final $Res Function(_LevelSummary) _then;

/// Create a copy of LevelSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? description = null,Object? estimatedHours = null,Object? units = null,}) {
  return _then(_LevelSummary(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CefrLevel,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,estimatedHours: null == estimatedHours ? _self.estimatedHours : estimatedHours // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self._units : units // ignore: cast_nullable_to_non_nullable
as List<UnitSummary>,
  ));
}


}


/// @nodoc
mixin _$UnitSummary {

/// Stable id, e.g. "a1-u01". Used as the key for progress.
 String get id; int get number; String get title;/// Main grammar or skill focus, e.g. "être".
 String get focus;/// Asset path of the full unit JSON. Null until the unit is written.
 String? get contentPath; bool get isCapstone;
/// Create a copy of UnitSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitSummaryCopyWith<UnitSummary> get copyWith => _$UnitSummaryCopyWithImpl<UnitSummary>(this as UnitSummary, _$identity);

  /// Serializes this UnitSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.focus, _this.focus) || other.focus == _this.focus)&&(identical(other.contentPath, _this.contentPath) || other.contentPath == _this.contentPath)&&(identical(other.isCapstone, _this.isCapstone) || other.isCapstone == _this.isCapstone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitSummary;
  return Object.hash(runtimeType,_this.id,_this.number,_this.title,_this.focus,_this.contentPath,_this.isCapstone);
}

@override
String toString() {
  final _this = this as UnitSummary;
  return 'UnitSummary(id: ${_this.id}, number: ${_this.number}, title: ${_this.title}, focus: ${_this.focus}, contentPath: ${_this.contentPath}, isCapstone: ${_this.isCapstone})';
}


}

/// @nodoc
abstract mixin class $UnitSummaryCopyWith<$Res>  {
  factory $UnitSummaryCopyWith(UnitSummary value, $Res Function(UnitSummary) _then) = _$UnitSummaryCopyWithImpl;
@useResult
$Res call({
 String id, int number, String title, String focus, String? contentPath, bool isCapstone
});




}
/// @nodoc
class _$UnitSummaryCopyWithImpl<$Res>
    implements $UnitSummaryCopyWith<$Res> {
  _$UnitSummaryCopyWithImpl(this._self, this._then);

  final UnitSummary _self;
  final $Res Function(UnitSummary) _then;

/// Create a copy of UnitSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? title = null,Object? focus = null,Object? contentPath = freezed,Object? isCapstone = null,}) {
  return _then(UnitSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String,contentPath: freezed == contentPath ? _self.contentPath : contentPath // ignore: cast_nullable_to_non_nullable
as String?,isCapstone: null == isCapstone ? _self.isCapstone : isCapstone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UnitSummary].
extension UnitSummaryPatterns on UnitSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitSummary value)  $default,){
final _that = this;
switch (_that) {
case _UnitSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitSummary value)?  $default,){
final _that = this;
switch (_that) {
case _UnitSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int number,  String title,  String focus,  String? contentPath,  bool isCapstone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitSummary() when $default != null:
return $default(_that.id,_that.number,_that.title,_that.focus,_that.contentPath,_that.isCapstone);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int number,  String title,  String focus,  String? contentPath,  bool isCapstone)  $default,) {final _that = this;
switch (_that) {
case _UnitSummary():
return $default(_that.id,_that.number,_that.title,_that.focus,_that.contentPath,_that.isCapstone);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int number,  String title,  String focus,  String? contentPath,  bool isCapstone)?  $default,) {final _that = this;
switch (_that) {
case _UnitSummary() when $default != null:
return $default(_that.id,_that.number,_that.title,_that.focus,_that.contentPath,_that.isCapstone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitSummary extends UnitSummary {
  const _UnitSummary({required this.id, required this.number, required this.title, required this.focus, this.contentPath, this.isCapstone = false}): super._();
  factory _UnitSummary.fromJson(Map<String, dynamic> json) => _$UnitSummaryFromJson(json);

/// Stable id, e.g. "a1-u01". Used as the key for progress.
@override final  String id;
@override final  int number;
@override final  String title;
/// Main grammar or skill focus, e.g. "être".
@override final  String focus;
/// Asset path of the full unit JSON. Null until the unit is written.
@override final  String? contentPath;
@override@JsonKey() final  bool isCapstone;

/// Create a copy of UnitSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitSummaryCopyWith<_UnitSummary> get copyWith => __$UnitSummaryCopyWithImpl<_UnitSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.title, title) || other.title == title)&&(identical(other.focus, focus) || other.focus == focus)&&(identical(other.contentPath, contentPath) || other.contentPath == contentPath)&&(identical(other.isCapstone, isCapstone) || other.isCapstone == isCapstone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,number,title,focus,contentPath,isCapstone);
}

@override
String toString() {
    return 'UnitSummary(id: $id, number: $number, title: $title, focus: $focus, contentPath: $contentPath, isCapstone: $isCapstone)';
}


}

/// @nodoc
abstract mixin class _$UnitSummaryCopyWith<$Res> implements $UnitSummaryCopyWith<$Res> {
  factory _$UnitSummaryCopyWith(_UnitSummary value, $Res Function(_UnitSummary) _then) = __$UnitSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, int number, String title, String focus, String? contentPath, bool isCapstone
});




}
/// @nodoc
class __$UnitSummaryCopyWithImpl<$Res>
    implements _$UnitSummaryCopyWith<$Res> {
  __$UnitSummaryCopyWithImpl(this._self, this._then);

  final _UnitSummary _self;
  final $Res Function(_UnitSummary) _then;

/// Create a copy of UnitSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? title = null,Object? focus = null,Object? contentPath = freezed,Object? isCapstone = null,}) {
  return _then(_UnitSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,focus: null == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as String,contentPath: freezed == contentPath ? _self.contentPath : contentPath // ignore: cast_nullable_to_non_nullable
as String?,isCapstone: null == isCapstone ? _self.isCapstone : isCapstone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
