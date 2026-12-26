// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
Shape _$ShapeFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'circle':
          return Circle.fromJson(
            json
          );
                case 'square':
          return _Square.fromJson(
            json
          );
                case 'default':
          return NoShape.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'Shape',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$Shape implements DiagnosticableTreeMixin {



  /// Serializes this Shape to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Shape'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Shape);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Shape()';
}


}

/// @nodoc
class $ShapeCopyWith<$Res>  {
$ShapeCopyWith(Shape _, $Res Function(Shape) __);
}


/// Adds pattern-matching-related methods to [Shape].
extension ShapePatterns on Shape {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( NoShape value)?  $default,{TResult Function( Circle value)?  circle,TResult Function( _Square value)?  square,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Circle() when circle != null:
return circle(_that);case _Square() when square != null:
return square(_that);case NoShape() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( NoShape value)  $default,{required TResult Function( Circle value)  circle,required TResult Function( _Square value)  square,}){
final _that = this;
switch (_that) {
case Circle():
return circle(_that);case _Square():
return square(_that);case NoShape():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( NoShape value)?  $default,{TResult? Function( Circle value)?  circle,TResult? Function( _Square value)?  square,}){
final _that = this;
switch (_that) {
case Circle() when circle != null:
return circle(_that);case _Square() when square != null:
return square(_that);case NoShape() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function()?  $default,{TResult Function( double radius,  Color? color)?  circle,TResult Function( int radius,  int? width)?  square,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Circle() when circle != null:
return circle(_that.radius,_that.color);case _Square() when square != null:
return square(_that.radius,_that.width);case NoShape() when $default != null:
return $default();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function()  $default,{required TResult Function( double radius,  Color? color)  circle,required TResult Function( int radius,  int? width)  square,}) {final _that = this;
switch (_that) {
case Circle():
return circle(_that.radius,_that.color);case _Square():
return square(_that.radius,_that.width);case NoShape():
return $default();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function()?  $default,{TResult? Function( double radius,  Color? color)?  circle,TResult? Function( int radius,  int? width)?  square,}) {final _that = this;
switch (_that) {
case Circle() when circle != null:
return circle(_that.radius,_that.color);case _Square() when square != null:
return square(_that.radius,_that.width);case NoShape() when $default != null:
return $default();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class Circle with DiagnosticableTreeMixin implements Shape {
  const Circle(this.radius, {this.color,  String? $type}): $type = $type ?? 'circle';
  factory Circle.fromJson(Map<String, dynamic> json) => _$CircleFromJson(json);

 final  double radius;
 final  Color? color;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Shape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CircleCopyWith<Circle> get copyWith => _$CircleCopyWithImpl<Circle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CircleToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Shape.circle'))
    ..add(DiagnosticsProperty('radius', radius))..add(DiagnosticsProperty('color', color));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Circle&&(identical(other.radius, radius) || other.radius == radius)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,radius,color);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Shape.circle(radius: $radius, color: $color)';
}


}

/// @nodoc
abstract mixin class $CircleCopyWith<$Res> implements $ShapeCopyWith<$Res> {
  factory $CircleCopyWith(Circle value, $Res Function(Circle) _then) = _$CircleCopyWithImpl;
@useResult
$Res call({
 double radius, Color? color
});




}
/// @nodoc
class _$CircleCopyWithImpl<$Res>
    implements $CircleCopyWith<$Res> {
  _$CircleCopyWithImpl(this._self, this._then);

  final Circle _self;
  final $Res Function(Circle) _then;

/// Create a copy of Shape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,Object? color = freezed,}) {
  return _then(Circle(
null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as double,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _Square with DiagnosticableTreeMixin implements Shape {
  const _Square(this.radius, [this.width,  String? $type]): $type = $type ?? 'square';
  factory _Square.fromJson(Map<String, dynamic> json) => _$SquareFromJson(json);

 final  int radius;
 final  int? width;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Shape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SquareCopyWith<_Square> get copyWith => __$SquareCopyWithImpl<_Square>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SquareToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Shape.square'))
    ..add(DiagnosticsProperty('radius', radius))..add(DiagnosticsProperty('width', width));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Square&&(identical(other.radius, radius) || other.radius == radius)&&(identical(other.width, width) || other.width == width));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,radius,width);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Shape.square(radius: $radius, width: $width)';
}


}

/// @nodoc
abstract mixin class _$SquareCopyWith<$Res> implements $ShapeCopyWith<$Res> {
  factory _$SquareCopyWith(_Square value, $Res Function(_Square) _then) = __$SquareCopyWithImpl;
@useResult
$Res call({
 int radius, int? width
});




}
/// @nodoc
class __$SquareCopyWithImpl<$Res>
    implements _$SquareCopyWith<$Res> {
  __$SquareCopyWithImpl(this._self, this._then);

  final _Square _self;
  final $Res Function(_Square) _then;

/// Create a copy of Shape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,Object? width = freezed,}) {
  return _then(_Square(
null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as int,freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class NoShape with DiagnosticableTreeMixin implements Shape {
  const NoShape({ String? $type}): $type = $type ?? 'default';
  factory NoShape.fromJson(Map<String, dynamic> json) => _$NoShapeFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$NoShapeToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Shape'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoShape);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Shape()';
}


}




/// @nodoc
mixin _$NotSealed implements DiagnosticableTreeMixin {

/// The value.
 num get value;@JsonKey(name: 'x') String? get other;
/// Create a copy of NotSealed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotSealedCopyWith<NotSealed> get copyWith => _$NotSealedCopyWithImpl<NotSealed>(this as NotSealed, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as NotSealed;
  properties
    ..add(DiagnosticsProperty('type', 'NotSealed'))
    ..add(DiagnosticsProperty('value', _this.value))..add(DiagnosticsProperty('other', _this.other));
}

@override
bool operator ==(Object other) {
  final _this = this as NotSealed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotSealed&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.other, _this.other) || other.other == _this.other));
}


@override
int get hashCode {
  final _this = this as NotSealed;
  return Object.hash(runtimeType,_this.value,_this.other);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as NotSealed;
  return 'NotSealed(value: ${_this.value}, other: ${_this.other})';
}


}

/// @nodoc
abstract mixin class $NotSealedCopyWith<$Res>  {
  factory $NotSealedCopyWith(NotSealed value, $Res Function(NotSealed) _then) = _$NotSealedCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'x') String other
});




}
/// @nodoc
class _$NotSealedCopyWithImpl<$Res>
    implements $NotSealedCopyWith<$Res> {
  _$NotSealedCopyWithImpl(this._self, this._then);

  final NotSealed _self;
  final $Res Function(NotSealed) _then;

/// Create a copy of NotSealed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? other = null,}) {
  return _then(_self.copyWith(
other: null == other ? _self.other! : other // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NotSealed].
extension NotSealedPatterns on NotSealed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotSealedA value)?  a,TResult Function( NotSealedB value)?  b,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotSealedA() when a != null:
return a(_that);case NotSealedB() when b != null:
return b(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotSealedA value)  a,required TResult Function( NotSealedB value)  b,}){
final _that = this;
switch (_that) {
case NotSealedA():
return a(_that);case NotSealedB():
return b(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotSealedA value)?  a,TResult? Function( NotSealedB value)?  b,}){
final _that = this;
switch (_that) {
case NotSealedA() when a != null:
return a(_that);case NotSealedB() when b != null:
return b(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int value, @JsonKey(name: 'x')  String? other)?  a,TResult Function( num value,  String other)?  b,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotSealedA() when a != null:
return a(_that.value,_that.other);case NotSealedB() when b != null:
return b(_that.value,_that.other);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int value, @JsonKey(name: 'x')  String? other)  a,required TResult Function( num value,  String other)  b,}) {final _that = this;
switch (_that) {
case NotSealedA():
return a(_that.value,_that.other);case NotSealedB():
return b(_that.value,_that.other);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int value, @JsonKey(name: 'x')  String? other)?  a,TResult? Function( num value,  String other)?  b,}) {final _that = this;
switch (_that) {
case NotSealedA() when a != null:
return a(_that.value,_that.other);case NotSealedB() when b != null:
return b(_that.value,_that.other);case _:
  return null;

}
}

}

/// @nodoc


class NotSealedA with DiagnosticableTreeMixin implements NotSealed {
  const NotSealedA({required this.value, @JsonKey(name: 'x') this.other});
  

/// The value.
@override final  int value;
@override@JsonKey(name: 'x') final  String? other;

/// Create a copy of NotSealed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotSealedACopyWith<NotSealedA> get copyWith => _$NotSealedACopyWithImpl<NotSealedA>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotSealed.a'))
    ..add(DiagnosticsProperty('value', value))..add(DiagnosticsProperty('other', other));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotSealedA&&(identical(other.value, value) || other.value == value)&&(identical(other.other, this.other) || other.other == this.other));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value,other);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotSealed.a(value: $value, other: $other)';
}


}

/// @nodoc
abstract mixin class $NotSealedACopyWith<$Res> implements $NotSealedCopyWith<$Res> {
  factory $NotSealedACopyWith(NotSealedA value, $Res Function(NotSealedA) _then) = _$NotSealedACopyWithImpl;
@override @useResult
$Res call({
 int value,@JsonKey(name: 'x') String? other
});




}
/// @nodoc
class _$NotSealedACopyWithImpl<$Res>
    implements $NotSealedACopyWith<$Res> {
  _$NotSealedACopyWithImpl(this._self, this._then);

  final NotSealedA _self;
  final $Res Function(NotSealedA) _then;

/// Create a copy of NotSealed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? other = freezed,}) {
  return _then(NotSealedA(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class NotSealedB with DiagnosticableTreeMixin implements NotSealed {
  const NotSealedB({required this.value, this.other = 'b'});
  

@override final  num value;
@override@JsonKey() final  String other;

/// Create a copy of NotSealed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotSealedBCopyWith<NotSealedB> get copyWith => _$NotSealedBCopyWithImpl<NotSealedB>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NotSealed.b'))
    ..add(DiagnosticsProperty('value', value))..add(DiagnosticsProperty('other', other));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotSealedB&&(identical(other.value, value) || other.value == value)&&(identical(other.other, this.other) || other.other == this.other));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value,other);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NotSealed.b(value: $value, other: $other)';
}


}

/// @nodoc
abstract mixin class $NotSealedBCopyWith<$Res> implements $NotSealedCopyWith<$Res> {
  factory $NotSealedBCopyWith(NotSealedB value, $Res Function(NotSealedB) _then) = _$NotSealedBCopyWithImpl;
@override @useResult
$Res call({
 num value, String other
});




}
/// @nodoc
class _$NotSealedBCopyWithImpl<$Res>
    implements $NotSealedBCopyWith<$Res> {
  _$NotSealedBCopyWithImpl(this._self, this._then);

  final NotSealedB _self;
  final $Res Function(NotSealedB) _then;

/// Create a copy of NotSealed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? other = null,}) {
  return _then(NotSealedB(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as num,other: null == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SomePatterns implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SomePatterns'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SomePatterns);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SomePatterns()';
}


}

/// @nodoc
class $SomePatternsCopyWith<$Res>  {
$SomePatternsCopyWith(SomePatterns _, $Res Function(SomePatterns) __);
}


/// Adds pattern-matching-related methods to [SomePatterns].
extension SomePatternsPatterns on SomePatterns {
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int x)  a,required TResult Function()  b,}) {final _that = this;
switch (_that) {
case SomeA():
return a(_that.x);case SomeB():
return b();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int x)?  a,TResult? Function()?  b,}) {final _that = this;
switch (_that) {
case SomeA() when a != null:
return a(_that.x);case SomeB() when b != null:
return b();case _:
  return null;

}
}

}

/// @nodoc


class SomeA with DiagnosticableTreeMixin implements SomePatterns {
  const SomeA(this.x);
  

 final  int x;

/// Create a copy of SomePatterns
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SomeACopyWith<SomeA> get copyWith => _$SomeACopyWithImpl<SomeA>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SomePatterns.a'))
    ..add(DiagnosticsProperty('x', x));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SomeA&&(identical(other.x, x) || other.x == x));
}


@override
int get hashCode {
    return Object.hash(runtimeType,x);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SomePatterns.a(x: $x)';
}


}

/// @nodoc
abstract mixin class $SomeACopyWith<$Res> implements $SomePatternsCopyWith<$Res> {
  factory $SomeACopyWith(SomeA value, $Res Function(SomeA) _then) = _$SomeACopyWithImpl;
@useResult
$Res call({
 int x
});




}
/// @nodoc
class _$SomeACopyWithImpl<$Res>
    implements $SomeACopyWith<$Res> {
  _$SomeACopyWithImpl(this._self, this._then);

  final SomeA _self;
  final $Res Function(SomeA) _then;

/// Create a copy of SomePatterns
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? x = null,}) {
  return _then(SomeA(
null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SomeB with DiagnosticableTreeMixin implements SomePatterns {
  const SomeB();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SomePatterns.b'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SomeB);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SomePatterns.b()';
}


}




/// @nodoc
mixin _$NoPatterns implements DiagnosticableTreeMixin {

 int get x;
/// Create a copy of NoPatterns
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoPatternsCopyWith<NoPatterns> get copyWith => _$NoPatternsCopyWithImpl<NoPatterns>(this as NoPatterns, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as NoPatterns;
  properties
    ..add(DiagnosticsProperty('type', 'NoPatterns'))
    ..add(DiagnosticsProperty('x', _this.x));
}

@override
bool operator ==(Object other) {
  final _this = this as NoPatterns;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoPatterns&&(identical(other.x, _this.x) || other.x == _this.x));
}


@override
int get hashCode {
  final _this = this as NoPatterns;
  return Object.hash(runtimeType,_this.x);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as NoPatterns;
  return 'NoPatterns(x: ${_this.x})';
}


}

/// @nodoc
abstract mixin class $NoPatternsCopyWith<$Res>  {
  factory $NoPatternsCopyWith(NoPatterns value, $Res Function(NoPatterns) _then) = _$NoPatternsCopyWithImpl;
@useResult
$Res call({
 int x
});




}
/// @nodoc
class _$NoPatternsCopyWithImpl<$Res>
    implements $NoPatternsCopyWith<$Res> {
  _$NoPatternsCopyWithImpl(this._self, this._then);

  final NoPatterns _self;
  final $Res Function(NoPatterns) _then;

/// Create a copy of NoPatterns
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,}) {
  return _then(NoPatterns.a(
null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc


class NoA with DiagnosticableTreeMixin implements NoPatterns {
  const NoA(this.x);
  

@override final  int x;

/// Create a copy of NoPatterns
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoACopyWith<NoA> get copyWith => _$NoACopyWithImpl<NoA>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'NoPatterns.a'))
    ..add(DiagnosticsProperty('x', x));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoA&&(identical(other.x, x) || other.x == x));
}


@override
int get hashCode {
    return Object.hash(runtimeType,x);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'NoPatterns.a(x: $x)';
}


}

/// @nodoc
abstract mixin class $NoACopyWith<$Res> implements $NoPatternsCopyWith<$Res> {
  factory $NoACopyWith(NoA value, $Res Function(NoA) _then) = _$NoACopyWithImpl;
@override @useResult
$Res call({
 int x
});




}
/// @nodoc
class _$NoACopyWithImpl<$Res>
    implements $NoACopyWith<$Res> {
  _$NoACopyWithImpl(this._self, this._then);

  final NoA _self;
  final $Res Function(NoA) _then;

/// Create a copy of NoPatterns
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,}) {
  return _then(NoA(
null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Event<T> implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Event<$T>'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Event<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Event<$T>()';
}


}

/// @nodoc
class $EventCopyWith<T,$Res>  {
$EventCopyWith(Event<T> _, $Res Function(Event<T>) __);
}


/// Adds pattern-matching-related methods to [Event].
extension EventPatterns<T> on Event<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DidStart<T> value)?  didStart,TResult Function( DidStop<T> value)?  didStop,TResult Function( Other<T> value)?  other,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DidStart() when didStart != null:
return didStart(_that);case DidStop() when didStop != null:
return didStop(_that);case Other() when other != null:
return other(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DidStart<T> value)  didStart,required TResult Function( DidStop<T> value)  didStop,required TResult Function( Other<T> value)  other,}){
final _that = this;
switch (_that) {
case DidStart():
return didStart(_that);case DidStop():
return didStop(_that);case Other():
return other(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DidStart<T> value)?  didStart,TResult? Function( DidStop<T> value)?  didStop,TResult? Function( Other<T> value)?  other,}){
final _that = this;
switch (_that) {
case DidStart() when didStart != null:
return didStart(_that);case DidStop() when didStop != null:
return didStop(_that);case Other() when other != null:
return other(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T data)?  didStart,TResult Function( String kind)?  didStop,TResult Function()?  other,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DidStart() when didStart != null:
return didStart(_that.data);case DidStop() when didStop != null:
return didStop(_that.kind);case Other() when other != null:
return other();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T data)  didStart,required TResult Function( String kind)  didStop,required TResult Function()  other,}) {final _that = this;
switch (_that) {
case DidStart():
return didStart(_that.data);case DidStop():
return didStop(_that.kind);case Other():
return other();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T data)?  didStart,TResult? Function( String kind)?  didStop,TResult? Function()?  other,}) {final _that = this;
switch (_that) {
case DidStart() when didStart != null:
return didStart(_that.data);case DidStop() when didStop != null:
return didStop(_that.kind);case Other() when other != null:
return other();case _:
  return null;

}
}

}

/// @nodoc


class DidStart<T> with DiagnosticableTreeMixin implements Event<T> {
  const DidStart(this.data);
  

 final  T data;

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DidStartCopyWith<T, DidStart<T>> get copyWith => _$DidStartCopyWithImpl<T, DidStart<T>>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Event<$T>.didStart'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DidStart<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(data));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Event<$T>.didStart(data: $data)';
}


}

/// @nodoc
abstract mixin class $DidStartCopyWith<T,$Res> implements $EventCopyWith<T, $Res> {
  factory $DidStartCopyWith(DidStart<T> value, $Res Function(DidStart<T>) _then) = _$DidStartCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$DidStartCopyWithImpl<T,$Res>
    implements $DidStartCopyWith<T, $Res> {
  _$DidStartCopyWithImpl(this._self, this._then);

  final DidStart<T> _self;
  final $Res Function(DidStart<T>) _then;

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(DidStart<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class DidStop<T> with DiagnosticableTreeMixin implements Event<T> {
  const DidStop({required this.kind});
  

 final  String kind;

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DidStopCopyWith<T, DidStop<T>> get copyWith => _$DidStopCopyWithImpl<T, DidStop<T>>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Event<$T>.didStop'))
    ..add(DiagnosticsProperty('kind', kind));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DidStop<T>&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Event<$T>.didStop(kind: $kind)';
}


}

/// @nodoc
abstract mixin class $DidStopCopyWith<T,$Res> implements $EventCopyWith<T, $Res> {
  factory $DidStopCopyWith(DidStop<T> value, $Res Function(DidStop<T>) _then) = _$DidStopCopyWithImpl;
@useResult
$Res call({
 String kind
});




}
/// @nodoc
class _$DidStopCopyWithImpl<T,$Res>
    implements $DidStopCopyWith<T, $Res> {
  _$DidStopCopyWithImpl(this._self, this._then);

  final DidStop<T> _self;
  final $Res Function(DidStop<T>) _then;

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,}) {
  return _then(DidStop<T>(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Other<T> with DiagnosticableTreeMixin implements Event<T> {
  const Other();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Event<$T>.other'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Other<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Event<$T>.other()';
}


}




/// @nodoc
mixin _$Bare {

 int get a; List<int>? get b;







}




/// Adds pattern-matching-related methods to [Bare].
extension BarePatterns on Bare {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bare value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bare() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bare value)  $default,){
final _that = this;
switch (_that) {
case _Bare():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bare value)?  $default,){
final _that = this;
switch (_that) {
case _Bare() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int a,  List<int>? b)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bare() when $default != null:
return $default(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int a,  List<int>? b)  $default,) {final _that = this;
switch (_that) {
case _Bare():
return $default(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int a,  List<int>? b)?  $default,) {final _that = this;
switch (_that) {
case _Bare() when $default != null:
return $default(_that.a,_that.b);case _:
  return null;

}
}

}

/// @nodoc


class _Bare implements Bare {
  const _Bare({required this.a,  List<int>? b}): _b = b;
  

@override final  int a;
 final  List<int>? _b;
@override List<int>? get b {
  final value = _b;
  if (value == null) return null;
  if (_b is EqualUnmodifiableListView) return _b;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}









}




/// @nodoc
mixin _$Raw implements DiagnosticableTreeMixin {

 List<int> get a; Set<String>? get b; Map<String, Object?>? get c; Iterable<int>? get d;
/// Create a copy of Raw
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RawCopyWith<Raw> get copyWith => _$RawCopyWithImpl<Raw>(this as Raw, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as Raw;
  properties
    ..add(DiagnosticsProperty('type', 'Raw'))
    ..add(DiagnosticsProperty('a', _this.a))..add(DiagnosticsProperty('b', _this.b))..add(DiagnosticsProperty('c', _this.c))..add(DiagnosticsProperty('d', _this.d));
}

@override
bool operator ==(Object other) {
  final _this = this as Raw;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Raw&&const DeepCollectionEquality().equals(other.a, _this.a)&&const DeepCollectionEquality().equals(other.b, _this.b)&&const DeepCollectionEquality().equals(other.c, _this.c)&&const DeepCollectionEquality().equals(other.d, _this.d));
}


@override
int get hashCode {
  final _this = this as Raw;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.a),const DeepCollectionEquality().hash(_this.b),const DeepCollectionEquality().hash(_this.c),const DeepCollectionEquality().hash(_this.d));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as Raw;
  return 'Raw(a: ${_this.a}, b: ${_this.b}, c: ${_this.c}, d: ${_this.d})';
}


}

/// @nodoc
abstract mixin class $RawCopyWith<$Res>  {
  factory $RawCopyWith(Raw value, $Res Function(Raw) _then) = _$RawCopyWithImpl;
@useResult
$Res call({
 List<int> a, Set<String>? b, Map<String, Object?>? c, Iterable<int>? d
});




}
/// @nodoc
class _$RawCopyWithImpl<$Res>
    implements $RawCopyWith<$Res> {
  _$RawCopyWithImpl(this._self, this._then);

  final Raw _self;
  final $Res Function(Raw) _then;

/// Create a copy of Raw
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = freezed,Object? c = freezed,Object? d = freezed,}) {
  return _then(Raw(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as List<int>,b: freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as Set<String>?,c: freezed == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>?,d: freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as Iterable<int>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Raw].
extension RawPatterns on Raw {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Raw value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Raw() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Raw value)  $default,){
final _that = this;
switch (_that) {
case _Raw():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Raw value)?  $default,){
final _that = this;
switch (_that) {
case _Raw() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> a,  Set<String>? b,  Map<String, Object?>? c,  Iterable<int>? d)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Raw() when $default != null:
return $default(_that.a,_that.b,_that.c,_that.d);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> a,  Set<String>? b,  Map<String, Object?>? c,  Iterable<int>? d)  $default,) {final _that = this;
switch (_that) {
case _Raw():
return $default(_that.a,_that.b,_that.c,_that.d);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> a,  Set<String>? b,  Map<String, Object?>? c,  Iterable<int>? d)?  $default,) {final _that = this;
switch (_that) {
case _Raw() when $default != null:
return $default(_that.a,_that.b,_that.c,_that.d);case _:
  return null;

}
}

}

/// @nodoc


class _Raw with DiagnosticableTreeMixin implements Raw {
   _Raw(this.a, {this.b, this.c, this.d}): assert(a.isNotEmpty, 'empty'),assert(b != null);
  

@override final  List<int> a;
@override final  Set<String>? b;
@override final  Map<String, Object?>? c;
@override final  Iterable<int>? d;

/// Create a copy of Raw
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RawCopyWith<_Raw> get copyWith => __$RawCopyWithImpl<_Raw>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Raw'))
    ..add(DiagnosticsProperty('a', a))..add(DiagnosticsProperty('b', b))..add(DiagnosticsProperty('c', c))..add(DiagnosticsProperty('d', d));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Raw&&const DeepCollectionEquality().equals(other.a, a)&&const DeepCollectionEquality().equals(other.b, b)&&const DeepCollectionEquality().equals(other.c, c)&&const DeepCollectionEquality().equals(other.d, d));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(a),const DeepCollectionEquality().hash(b),const DeepCollectionEquality().hash(c),const DeepCollectionEquality().hash(d));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Raw(a: $a, b: $b, c: $c, d: $d)';
}


}

/// @nodoc
abstract mixin class _$RawCopyWith<$Res> implements $RawCopyWith<$Res> {
  factory _$RawCopyWith(_Raw value, $Res Function(_Raw) _then) = __$RawCopyWithImpl;
@override @useResult
$Res call({
 List<int> a, Set<String>? b, Map<String, Object?>? c, Iterable<int>? d
});




}
/// @nodoc
class __$RawCopyWithImpl<$Res>
    implements _$RawCopyWith<$Res> {
  __$RawCopyWithImpl(this._self, this._then);

  final _Raw _self;
  final $Res Function(_Raw) _then;

/// Create a copy of Raw
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = freezed,Object? c = freezed,Object? d = freezed,}) {
  return _then(_Raw(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as List<int>,b: freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as Set<String>?,c: freezed == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>?,d: freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as Iterable<int>?,
  ));
}


}

/// @nodoc
mixin _$Collections implements DiagnosticableTreeMixin {

 List<int> get a; Set<String>? get b; Map<String, Object?> get c;
/// Create a copy of Collections
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionsCopyWith<Collections> get copyWith => _$CollectionsCopyWithImpl<Collections>(this as Collections, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as Collections;
  properties
    ..add(DiagnosticsProperty('type', 'Collections'))
    ..add(DiagnosticsProperty('a', _this.a))..add(DiagnosticsProperty('b', _this.b))..add(DiagnosticsProperty('c', _this.c));
}

@override
bool operator ==(Object other) {
  final _this = this as Collections;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Collections&&const DeepCollectionEquality().equals(other.a, _this.a)&&const DeepCollectionEquality().equals(other.b, _this.b)&&const DeepCollectionEquality().equals(other.c, _this.c));
}


@override
int get hashCode {
  final _this = this as Collections;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.a),const DeepCollectionEquality().hash(_this.b),const DeepCollectionEquality().hash(_this.c));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as Collections;
  return 'Collections(a: ${_this.a}, b: ${_this.b}, c: ${_this.c})';
}


}

/// @nodoc
abstract mixin class $CollectionsCopyWith<$Res>  {
  factory $CollectionsCopyWith(Collections value, $Res Function(Collections) _then) = _$CollectionsCopyWithImpl;
@useResult
$Res call({
 List<int> a, Set<String>? b, Map<String, Object?> c
});




}
/// @nodoc
class _$CollectionsCopyWithImpl<$Res>
    implements $CollectionsCopyWith<$Res> {
  _$CollectionsCopyWithImpl(this._self, this._then);

  final Collections _self;
  final $Res Function(Collections) _then;

/// Create a copy of Collections
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = freezed,Object? c = null,}) {
  return _then(Collections(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as List<int>,b: freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as Set<String>?,c: null == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [Collections].
extension CollectionsPatterns on Collections {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Collections value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Collections() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Collections value)  $default,){
final _that = this;
switch (_that) {
case _Collections():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Collections value)?  $default,){
final _that = this;
switch (_that) {
case _Collections() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> a,  Set<String>? b,  Map<String, Object?> c)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Collections() when $default != null:
return $default(_that.a,_that.b,_that.c);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> a,  Set<String>? b,  Map<String, Object?> c)  $default,) {final _that = this;
switch (_that) {
case _Collections():
return $default(_that.a,_that.b,_that.c);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> a,  Set<String>? b,  Map<String, Object?> c)?  $default,) {final _that = this;
switch (_that) {
case _Collections() when $default != null:
return $default(_that.a,_that.b,_that.c);case _:
  return null;

}
}

}

/// @nodoc


class _Collections with DiagnosticableTreeMixin implements Collections {
  const _Collections( List<int> a, { Set<String>? b,  Map<String, Object?> c = const {}}): _a = a,_b = b,_c = c;
  

 final  List<int> _a;
@override List<int> get a {
  if (_a is EqualUnmodifiableListView) return _a;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_a);
}

 final  Set<String>? _b;
@override Set<String>? get b {
  final value = _b;
  if (value == null) return null;
  if (_b is EqualUnmodifiableSetView) return _b;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

 final  Map<String, Object?> _c;
@override@JsonKey() Map<String, Object?> get c {
  if (_c is EqualUnmodifiableMapView) return _c;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_c);
}


/// Create a copy of Collections
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollectionsCopyWith<_Collections> get copyWith => __$CollectionsCopyWithImpl<_Collections>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Collections'))
    ..add(DiagnosticsProperty('a', a))..add(DiagnosticsProperty('b', b))..add(DiagnosticsProperty('c', c));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Collections&&const DeepCollectionEquality().equals(other.a, _a)&&const DeepCollectionEquality().equals(other.b, _b)&&const DeepCollectionEquality().equals(other.c, _c));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_a),const DeepCollectionEquality().hash(_b),const DeepCollectionEquality().hash(_c));
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Collections(a: $a, b: $b, c: $c)';
}


}

/// @nodoc
abstract mixin class _$CollectionsCopyWith<$Res> implements $CollectionsCopyWith<$Res> {
  factory _$CollectionsCopyWith(_Collections value, $Res Function(_Collections) _then) = __$CollectionsCopyWithImpl;
@override @useResult
$Res call({
 List<int> a, Set<String>? b, Map<String, Object?> c
});




}
/// @nodoc
class __$CollectionsCopyWithImpl<$Res>
    implements _$CollectionsCopyWith<$Res> {
  __$CollectionsCopyWithImpl(this._self, this._then);

  final _Collections _self;
  final $Res Function(_Collections) _then;

/// Create a copy of Collections
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = freezed,Object? c = null,}) {
  return _then(_Collections(
null == a ? _self._a : a // ignore: cast_nullable_to_non_nullable
as List<int>,b: freezed == b ? _self._b : b // ignore: cast_nullable_to_non_nullable
as Set<String>?,c: null == c ? _self._c : c // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}

/// @nodoc
mixin _$Decorated implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Decorated'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Decorated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Decorated()';
}


}

/// @nodoc
class $DecoratedCopyWith<$Res>  {
$DecoratedCopyWith(Decorated _, $Res Function(Decorated) __);
}


/// Adds pattern-matching-related methods to [Decorated].
extension DecoratedPatterns on Decorated {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DecoratedA value)?  a,TResult Function( DecoratedB value)?  b,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DecoratedA() when a != null:
return a(_that);case DecoratedB() when b != null:
return b(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DecoratedA value)  a,required TResult Function( DecoratedB value)  b,}){
final _that = this;
switch (_that) {
case DecoratedA():
return a(_that);case DecoratedB():
return b(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DecoratedA value)?  a,TResult? Function( DecoratedB value)?  b,}){
final _that = this;
switch (_that) {
case DecoratedA() when a != null:
return a(_that);case DecoratedB() when b != null:
return b(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  a,TResult Function( int $a)?  b,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DecoratedA() when a != null:
return a();case DecoratedB() when b != null:
return b(_that.$a);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  a,required TResult Function( int $a)  b,}) {final _that = this;
switch (_that) {
case DecoratedA():
return a();case DecoratedB():
return b(_that.$a);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  a,TResult? Function( int $a)?  b,}) {final _that = this;
switch (_that) {
case DecoratedA() when a != null:
return a();case DecoratedB() when b != null:
return b(_that.$a);case _:
  return null;

}
}

}

/// @nodoc


class DecoratedA with DiagnosticableTreeMixin, Named, Aged<int> implements Decorated, Comparable<Object> {
  const DecoratedA();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Decorated.a'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DecoratedA);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Decorated.a()';
}


}




/// @nodoc


class DecoratedB with DiagnosticableTreeMixin, Named, Named implements Decorated {
  const DecoratedB(this.$a);
  

 final  int $a;

/// Create a copy of Decorated
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecoratedBCopyWith<DecoratedB> get copyWith => _$DecoratedBCopyWithImpl<DecoratedB>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Decorated.b'))
    ..add(DiagnosticsProperty('$a', $a));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DecoratedB&&(identical(other.$a, $a) || other.$a == $a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,$a);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Decorated.b(\$a: ${$a})';
}


}

/// @nodoc
abstract mixin class $DecoratedBCopyWith<$Res> implements $DecoratedCopyWith<$Res> {
  factory $DecoratedBCopyWith(DecoratedB value, $Res Function(DecoratedB) _then) = _$DecoratedBCopyWithImpl;
@useResult
$Res call({
 int $a
});




}
/// @nodoc
class _$DecoratedBCopyWithImpl<$Res>
    implements $DecoratedBCopyWith<$Res> {
  _$DecoratedBCopyWithImpl(this._self, this._then);

  final DecoratedB _self;
  final $Res Function(DecoratedB) _then;

/// Create a copy of Decorated
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? $a = null,}) {
  return _then(DecoratedB(
null == $a ? _self.$a : $a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Open implements DiagnosticableTreeMixin {

 int get a; set a(int value); int get b; set b(int value);
/// Create a copy of Open
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenCopyWith<Open> get copyWith => _$OpenCopyWithImpl<Open>(this as Open, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as Open;
  properties
    ..add(DiagnosticsProperty('type', 'Open'))
    ..add(DiagnosticsProperty('a', _this.a))..add(DiagnosticsProperty('b', _this.b));
}



@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as Open;
  return 'Open(a: ${_this.a}, b: ${_this.b})';
}


}

/// @nodoc
abstract mixin class $OpenCopyWith<$Res>  {
  factory $OpenCopyWith(Open value, $Res Function(Open) _then) = _$OpenCopyWithImpl;
@useResult
$Res call({
 int a, int b
});




}
/// @nodoc
class _$OpenCopyWithImpl<$Res>
    implements $OpenCopyWith<$Res> {
  _$OpenCopyWithImpl(this._self, this._then);

  final Open _self;
  final $Res Function(Open) _then;

/// Create a copy of Open
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = null,}) {
  return _then(Open(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Open].
extension OpenPatterns on Open {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Open value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Open() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Open value)  $default,){
final _that = this;
switch (_that) {
case _Open():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Open value)?  $default,){
final _that = this;
switch (_that) {
case _Open() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int a,  int b)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Open() when $default != null:
return $default(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int a,  int b)  $default,) {final _that = this;
switch (_that) {
case _Open():
return $default(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int a,  int b)?  $default,) {final _that = this;
switch (_that) {
case _Open() when $default != null:
return $default(_that.a,_that.b);case _:
  return null;

}
}

}

/// @nodoc


class _Open with DiagnosticableTreeMixin implements Open {
   _Open({required this.a, required this.b});
  

@override  int a;
@override  int b;

/// Create a copy of Open
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenCopyWith<_Open> get copyWith => __$OpenCopyWithImpl<_Open>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Open'))
    ..add(DiagnosticsProperty('a', a))..add(DiagnosticsProperty('b', b));
}



@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Open(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class _$OpenCopyWith<$Res> implements $OpenCopyWith<$Res> {
  factory _$OpenCopyWith(_Open value, $Res Function(_Open) _then) = __$OpenCopyWithImpl;
@override @useResult
$Res call({
 int a, int b
});




}
/// @nodoc
class __$OpenCopyWithImpl<$Res>
    implements _$OpenCopyWith<$Res> {
  __$OpenCopyWithImpl(this._self, this._then);

  final _Open _self;
  final $Res Function(_Open) _then;

/// Create a copy of Open
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = null,}) {
  return _then(_Open(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Many implements DiagnosticableTreeMixin {

 int? get a1; int? get a2; int? get a3; int? get a4; int? get a5; int? get a6; int? get a7; int? get a8; int? get a9; int? get a10; int? get a11; int? get a12; int? get a13; int? get a14; int? get a15; int? get a16; int? get a17; int? get a18; int? get a19; int? get a20; dynamic get other;
/// Create a copy of Many
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManyCopyWith<Many> get copyWith => _$ManyCopyWithImpl<Many>(this as Many, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as Many;
  properties
    ..add(DiagnosticsProperty('type', 'Many'))
    ..add(DiagnosticsProperty('a1', _this.a1))..add(DiagnosticsProperty('a2', _this.a2))..add(DiagnosticsProperty('a3', _this.a3))..add(DiagnosticsProperty('a4', _this.a4))..add(DiagnosticsProperty('a5', _this.a5))..add(DiagnosticsProperty('a6', _this.a6))..add(DiagnosticsProperty('a7', _this.a7))..add(DiagnosticsProperty('a8', _this.a8))..add(DiagnosticsProperty('a9', _this.a9))..add(DiagnosticsProperty('a10', _this.a10))..add(DiagnosticsProperty('a11', _this.a11))..add(DiagnosticsProperty('a12', _this.a12))..add(DiagnosticsProperty('a13', _this.a13))..add(DiagnosticsProperty('a14', _this.a14))..add(DiagnosticsProperty('a15', _this.a15))..add(DiagnosticsProperty('a16', _this.a16))..add(DiagnosticsProperty('a17', _this.a17))..add(DiagnosticsProperty('a18', _this.a18))..add(DiagnosticsProperty('a19', _this.a19))..add(DiagnosticsProperty('a20', _this.a20))..add(DiagnosticsProperty('other', _this.other));
}

@override
bool operator ==(Object other) {
  final _this = this as Many;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Many&&(identical(other.a1, _this.a1) || other.a1 == _this.a1)&&(identical(other.a2, _this.a2) || other.a2 == _this.a2)&&(identical(other.a3, _this.a3) || other.a3 == _this.a3)&&(identical(other.a4, _this.a4) || other.a4 == _this.a4)&&(identical(other.a5, _this.a5) || other.a5 == _this.a5)&&(identical(other.a6, _this.a6) || other.a6 == _this.a6)&&(identical(other.a7, _this.a7) || other.a7 == _this.a7)&&(identical(other.a8, _this.a8) || other.a8 == _this.a8)&&(identical(other.a9, _this.a9) || other.a9 == _this.a9)&&(identical(other.a10, _this.a10) || other.a10 == _this.a10)&&(identical(other.a11, _this.a11) || other.a11 == _this.a11)&&(identical(other.a12, _this.a12) || other.a12 == _this.a12)&&(identical(other.a13, _this.a13) || other.a13 == _this.a13)&&(identical(other.a14, _this.a14) || other.a14 == _this.a14)&&(identical(other.a15, _this.a15) || other.a15 == _this.a15)&&(identical(other.a16, _this.a16) || other.a16 == _this.a16)&&(identical(other.a17, _this.a17) || other.a17 == _this.a17)&&(identical(other.a18, _this.a18) || other.a18 == _this.a18)&&(identical(other.a19, _this.a19) || other.a19 == _this.a19)&&(identical(other.a20, _this.a20) || other.a20 == _this.a20)&&const DeepCollectionEquality().equals(other.other, _this.other));
}


@override
int get hashCode {
  final _this = this as Many;
  return Object.hashAll([runtimeType,_this.a1,_this.a2,_this.a3,_this.a4,_this.a5,_this.a6,_this.a7,_this.a8,_this.a9,_this.a10,_this.a11,_this.a12,_this.a13,_this.a14,_this.a15,_this.a16,_this.a17,_this.a18,_this.a19,_this.a20,const DeepCollectionEquality().hash(_this.other)]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as Many;
  return 'Many(a1: ${_this.a1}, a2: ${_this.a2}, a3: ${_this.a3}, a4: ${_this.a4}, a5: ${_this.a5}, a6: ${_this.a6}, a7: ${_this.a7}, a8: ${_this.a8}, a9: ${_this.a9}, a10: ${_this.a10}, a11: ${_this.a11}, a12: ${_this.a12}, a13: ${_this.a13}, a14: ${_this.a14}, a15: ${_this.a15}, a16: ${_this.a16}, a17: ${_this.a17}, a18: ${_this.a18}, a19: ${_this.a19}, a20: ${_this.a20}, other: ${_this.other})';
}


}

/// @nodoc
abstract mixin class $ManyCopyWith<$Res>  {
  factory $ManyCopyWith(Many value, $Res Function(Many) _then) = _$ManyCopyWithImpl;
@useResult
$Res call({
 int? a1, int? a2, int? a3, int? a4, int? a5, int? a6, int? a7, int? a8, int? a9, int? a10, int? a11, int? a12, int? a13, int? a14, int? a15, int? a16, int? a17, int? a18, int? a19, int? a20, dynamic other
});




}
/// @nodoc
class _$ManyCopyWithImpl<$Res>
    implements $ManyCopyWith<$Res> {
  _$ManyCopyWithImpl(this._self, this._then);

  final Many _self;
  final $Res Function(Many) _then;

/// Create a copy of Many
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a1 = freezed,Object? a2 = freezed,Object? a3 = freezed,Object? a4 = freezed,Object? a5 = freezed,Object? a6 = freezed,Object? a7 = freezed,Object? a8 = freezed,Object? a9 = freezed,Object? a10 = freezed,Object? a11 = freezed,Object? a12 = freezed,Object? a13 = freezed,Object? a14 = freezed,Object? a15 = freezed,Object? a16 = freezed,Object? a17 = freezed,Object? a18 = freezed,Object? a19 = freezed,Object? a20 = freezed,Object? other = freezed,}) {
  return _then(Many(
a1: freezed == a1 ? _self.a1 : a1 // ignore: cast_nullable_to_non_nullable
as int?,a2: freezed == a2 ? _self.a2 : a2 // ignore: cast_nullable_to_non_nullable
as int?,a3: freezed == a3 ? _self.a3 : a3 // ignore: cast_nullable_to_non_nullable
as int?,a4: freezed == a4 ? _self.a4 : a4 // ignore: cast_nullable_to_non_nullable
as int?,a5: freezed == a5 ? _self.a5 : a5 // ignore: cast_nullable_to_non_nullable
as int?,a6: freezed == a6 ? _self.a6 : a6 // ignore: cast_nullable_to_non_nullable
as int?,a7: freezed == a7 ? _self.a7 : a7 // ignore: cast_nullable_to_non_nullable
as int?,a8: freezed == a8 ? _self.a8 : a8 // ignore: cast_nullable_to_non_nullable
as int?,a9: freezed == a9 ? _self.a9 : a9 // ignore: cast_nullable_to_non_nullable
as int?,a10: freezed == a10 ? _self.a10 : a10 // ignore: cast_nullable_to_non_nullable
as int?,a11: freezed == a11 ? _self.a11 : a11 // ignore: cast_nullable_to_non_nullable
as int?,a12: freezed == a12 ? _self.a12 : a12 // ignore: cast_nullable_to_non_nullable
as int?,a13: freezed == a13 ? _self.a13 : a13 // ignore: cast_nullable_to_non_nullable
as int?,a14: freezed == a14 ? _self.a14 : a14 // ignore: cast_nullable_to_non_nullable
as int?,a15: freezed == a15 ? _self.a15 : a15 // ignore: cast_nullable_to_non_nullable
as int?,a16: freezed == a16 ? _self.a16 : a16 // ignore: cast_nullable_to_non_nullable
as int?,a17: freezed == a17 ? _self.a17 : a17 // ignore: cast_nullable_to_non_nullable
as int?,a18: freezed == a18 ? _self.a18 : a18 // ignore: cast_nullable_to_non_nullable
as int?,a19: freezed == a19 ? _self.a19 : a19 // ignore: cast_nullable_to_non_nullable
as int?,a20: freezed == a20 ? _self.a20 : a20 // ignore: cast_nullable_to_non_nullable
as int?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [Many].
extension ManyPatterns on Many {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Many value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Many() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Many value)  $default,){
final _that = this;
switch (_that) {
case _Many():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Many value)?  $default,){
final _that = this;
switch (_that) {
case _Many() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? a1,  int? a2,  int? a3,  int? a4,  int? a5,  int? a6,  int? a7,  int? a8,  int? a9,  int? a10,  int? a11,  int? a12,  int? a13,  int? a14,  int? a15,  int? a16,  int? a17,  int? a18,  int? a19,  int? a20,  dynamic other)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Many() when $default != null:
return $default(_that.a1,_that.a2,_that.a3,_that.a4,_that.a5,_that.a6,_that.a7,_that.a8,_that.a9,_that.a10,_that.a11,_that.a12,_that.a13,_that.a14,_that.a15,_that.a16,_that.a17,_that.a18,_that.a19,_that.a20,_that.other);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? a1,  int? a2,  int? a3,  int? a4,  int? a5,  int? a6,  int? a7,  int? a8,  int? a9,  int? a10,  int? a11,  int? a12,  int? a13,  int? a14,  int? a15,  int? a16,  int? a17,  int? a18,  int? a19,  int? a20,  dynamic other)  $default,) {final _that = this;
switch (_that) {
case _Many():
return $default(_that.a1,_that.a2,_that.a3,_that.a4,_that.a5,_that.a6,_that.a7,_that.a8,_that.a9,_that.a10,_that.a11,_that.a12,_that.a13,_that.a14,_that.a15,_that.a16,_that.a17,_that.a18,_that.a19,_that.a20,_that.other);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? a1,  int? a2,  int? a3,  int? a4,  int? a5,  int? a6,  int? a7,  int? a8,  int? a9,  int? a10,  int? a11,  int? a12,  int? a13,  int? a14,  int? a15,  int? a16,  int? a17,  int? a18,  int? a19,  int? a20,  dynamic other)?  $default,) {final _that = this;
switch (_that) {
case _Many() when $default != null:
return $default(_that.a1,_that.a2,_that.a3,_that.a4,_that.a5,_that.a6,_that.a7,_that.a8,_that.a9,_that.a10,_that.a11,_that.a12,_that.a13,_that.a14,_that.a15,_that.a16,_that.a17,_that.a18,_that.a19,_that.a20,_that.other);case _:
  return null;

}
}

}

/// @nodoc


class _Many with DiagnosticableTreeMixin implements Many {
  const _Many({this.a1, this.a2, this.a3, this.a4, this.a5, this.a6, this.a7, this.a8, this.a9, this.a10, this.a11, this.a12, this.a13, this.a14, this.a15, this.a16, this.a17, this.a18, this.a19, this.a20, this.other});
  

@override final  int? a1;
@override final  int? a2;
@override final  int? a3;
@override final  int? a4;
@override final  int? a5;
@override final  int? a6;
@override final  int? a7;
@override final  int? a8;
@override final  int? a9;
@override final  int? a10;
@override final  int? a11;
@override final  int? a12;
@override final  int? a13;
@override final  int? a14;
@override final  int? a15;
@override final  int? a16;
@override final  int? a17;
@override final  int? a18;
@override final  int? a19;
@override final  int? a20;
@override final  dynamic other;

/// Create a copy of Many
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManyCopyWith<_Many> get copyWith => __$ManyCopyWithImpl<_Many>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Many'))
    ..add(DiagnosticsProperty('a1', a1))..add(DiagnosticsProperty('a2', a2))..add(DiagnosticsProperty('a3', a3))..add(DiagnosticsProperty('a4', a4))..add(DiagnosticsProperty('a5', a5))..add(DiagnosticsProperty('a6', a6))..add(DiagnosticsProperty('a7', a7))..add(DiagnosticsProperty('a8', a8))..add(DiagnosticsProperty('a9', a9))..add(DiagnosticsProperty('a10', a10))..add(DiagnosticsProperty('a11', a11))..add(DiagnosticsProperty('a12', a12))..add(DiagnosticsProperty('a13', a13))..add(DiagnosticsProperty('a14', a14))..add(DiagnosticsProperty('a15', a15))..add(DiagnosticsProperty('a16', a16))..add(DiagnosticsProperty('a17', a17))..add(DiagnosticsProperty('a18', a18))..add(DiagnosticsProperty('a19', a19))..add(DiagnosticsProperty('a20', a20))..add(DiagnosticsProperty('other', other));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Many&&(identical(other.a1, a1) || other.a1 == a1)&&(identical(other.a2, a2) || other.a2 == a2)&&(identical(other.a3, a3) || other.a3 == a3)&&(identical(other.a4, a4) || other.a4 == a4)&&(identical(other.a5, a5) || other.a5 == a5)&&(identical(other.a6, a6) || other.a6 == a6)&&(identical(other.a7, a7) || other.a7 == a7)&&(identical(other.a8, a8) || other.a8 == a8)&&(identical(other.a9, a9) || other.a9 == a9)&&(identical(other.a10, a10) || other.a10 == a10)&&(identical(other.a11, a11) || other.a11 == a11)&&(identical(other.a12, a12) || other.a12 == a12)&&(identical(other.a13, a13) || other.a13 == a13)&&(identical(other.a14, a14) || other.a14 == a14)&&(identical(other.a15, a15) || other.a15 == a15)&&(identical(other.a16, a16) || other.a16 == a16)&&(identical(other.a17, a17) || other.a17 == a17)&&(identical(other.a18, a18) || other.a18 == a18)&&(identical(other.a19, a19) || other.a19 == a19)&&(identical(other.a20, a20) || other.a20 == a20)&&const DeepCollectionEquality().equals(other.other, this.other));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,const DeepCollectionEquality().hash(other)]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Many(a1: $a1, a2: $a2, a3: $a3, a4: $a4, a5: $a5, a6: $a6, a7: $a7, a8: $a8, a9: $a9, a10: $a10, a11: $a11, a12: $a12, a13: $a13, a14: $a14, a15: $a15, a16: $a16, a17: $a17, a18: $a18, a19: $a19, a20: $a20, other: $other)';
}


}

/// @nodoc
abstract mixin class _$ManyCopyWith<$Res> implements $ManyCopyWith<$Res> {
  factory _$ManyCopyWith(_Many value, $Res Function(_Many) _then) = __$ManyCopyWithImpl;
@override @useResult
$Res call({
 int? a1, int? a2, int? a3, int? a4, int? a5, int? a6, int? a7, int? a8, int? a9, int? a10, int? a11, int? a12, int? a13, int? a14, int? a15, int? a16, int? a17, int? a18, int? a19, int? a20, dynamic other
});




}
/// @nodoc
class __$ManyCopyWithImpl<$Res>
    implements _$ManyCopyWith<$Res> {
  __$ManyCopyWithImpl(this._self, this._then);

  final _Many _self;
  final $Res Function(_Many) _then;

/// Create a copy of Many
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a1 = freezed,Object? a2 = freezed,Object? a3 = freezed,Object? a4 = freezed,Object? a5 = freezed,Object? a6 = freezed,Object? a7 = freezed,Object? a8 = freezed,Object? a9 = freezed,Object? a10 = freezed,Object? a11 = freezed,Object? a12 = freezed,Object? a13 = freezed,Object? a14 = freezed,Object? a15 = freezed,Object? a16 = freezed,Object? a17 = freezed,Object? a18 = freezed,Object? a19 = freezed,Object? a20 = freezed,Object? other = freezed,}) {
  return _then(_Many(
a1: freezed == a1 ? _self.a1 : a1 // ignore: cast_nullable_to_non_nullable
as int?,a2: freezed == a2 ? _self.a2 : a2 // ignore: cast_nullable_to_non_nullable
as int?,a3: freezed == a3 ? _self.a3 : a3 // ignore: cast_nullable_to_non_nullable
as int?,a4: freezed == a4 ? _self.a4 : a4 // ignore: cast_nullable_to_non_nullable
as int?,a5: freezed == a5 ? _self.a5 : a5 // ignore: cast_nullable_to_non_nullable
as int?,a6: freezed == a6 ? _self.a6 : a6 // ignore: cast_nullable_to_non_nullable
as int?,a7: freezed == a7 ? _self.a7 : a7 // ignore: cast_nullable_to_non_nullable
as int?,a8: freezed == a8 ? _self.a8 : a8 // ignore: cast_nullable_to_non_nullable
as int?,a9: freezed == a9 ? _self.a9 : a9 // ignore: cast_nullable_to_non_nullable
as int?,a10: freezed == a10 ? _self.a10 : a10 // ignore: cast_nullable_to_non_nullable
as int?,a11: freezed == a11 ? _self.a11 : a11 // ignore: cast_nullable_to_non_nullable
as int?,a12: freezed == a12 ? _self.a12 : a12 // ignore: cast_nullable_to_non_nullable
as int?,a13: freezed == a13 ? _self.a13 : a13 // ignore: cast_nullable_to_non_nullable
as int?,a14: freezed == a14 ? _self.a14 : a14 // ignore: cast_nullable_to_non_nullable
as int?,a15: freezed == a15 ? _self.a15 : a15 // ignore: cast_nullable_to_non_nullable
as int?,a16: freezed == a16 ? _self.a16 : a16 // ignore: cast_nullable_to_non_nullable
as int?,a17: freezed == a17 ? _self.a17 : a17 // ignore: cast_nullable_to_non_nullable
as int?,a18: freezed == a18 ? _self.a18 : a18 // ignore: cast_nullable_to_non_nullable
as int?,a19: freezed == a19 ? _self.a19 : a19 // ignore: cast_nullable_to_non_nullable
as int?,a20: freezed == a20 ? _self.a20 : a20 // ignore: cast_nullable_to_non_nullable
as int?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
