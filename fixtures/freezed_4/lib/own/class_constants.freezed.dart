// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_constants.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClassConstants {

@key int get a;@shadowed int get b;@old int? get c;
/// Create a copy of ClassConstants
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassConstantsCopyWith<ClassConstants> get copyWith => _$ClassConstantsCopyWithImpl<ClassConstants>(this as ClassConstants, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ClassConstants;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassConstants&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.b, _this.b) || other.b == _this.b)&&(identical(other.c, _this.c) || other.c == _this.c));
}


@override
int get hashCode {
  final _this = this as ClassConstants;
  return Object.hash(runtimeType,_this.a,_this.b,_this.c);
}

@override
String toString() {
  final _this = this as ClassConstants;
  return 'ClassConstants(a: ${_this.a}, b: ${_this.b}, c: ${_this.c})';
}


}

/// @nodoc
abstract mixin class $ClassConstantsCopyWith<$Res>  {
  factory $ClassConstantsCopyWith(ClassConstants value, $Res Function(ClassConstants) _then) = _$ClassConstantsCopyWithImpl;
@useResult
$Res call({
@key int a,@shadowed int b,@old int? c
});




}
/// @nodoc
class _$ClassConstantsCopyWithImpl<$Res>
    implements $ClassConstantsCopyWith<$Res> {
  _$ClassConstantsCopyWithImpl(this._self, this._then);

  final ClassConstants _self;
  final $Res Function(ClassConstants) _then;

/// Create a copy of ClassConstants
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = null,Object? c = freezed,}) {
  return _then(ClassConstants(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,c: freezed == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClassConstants].
extension ClassConstantsPatterns on ClassConstants {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClassConstants value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClassConstants() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClassConstants value)  $default,){
final _that = this;
switch (_that) {
case _ClassConstants():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClassConstants value)?  $default,){
final _that = this;
switch (_that) {
case _ClassConstants() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@key  int a, @shadowed  int b, @old  int? c)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClassConstants() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@key  int a, @shadowed  int b, @old  int? c)  $default,) {final _that = this;
switch (_that) {
case _ClassConstants():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@key  int a, @shadowed  int b, @old  int? c)?  $default,) {final _that = this;
switch (_that) {
case _ClassConstants() when $default != null:
return $default(_that.a,_that.b,_that.c);case _:
  return null;

}
}

}

/// @nodoc


class _ClassConstants implements ClassConstants {
  const _ClassConstants({@key required this.a, @shadowed required this.b, @old this.c});
  

@override@key final  int a;
@override@shadowed final  int b;
@override@old final  int? c;

/// Create a copy of ClassConstants
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassConstantsCopyWith<_ClassConstants> get copyWith => __$ClassConstantsCopyWithImpl<_ClassConstants>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassConstants&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b)&&(identical(other.c, c) || other.c == c));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b,c);
}

@override
String toString() {
    return 'ClassConstants(a: $a, b: $b, c: $c)';
}


}

/// @nodoc
abstract mixin class _$ClassConstantsCopyWith<$Res> implements $ClassConstantsCopyWith<$Res> {
  factory _$ClassConstantsCopyWith(_ClassConstants value, $Res Function(_ClassConstants) _then) = __$ClassConstantsCopyWithImpl;
@override @useResult
$Res call({
@key int a,@shadowed int b,@old int? c
});




}
/// @nodoc
class __$ClassConstantsCopyWithImpl<$Res>
    implements _$ClassConstantsCopyWith<$Res> {
  __$ClassConstantsCopyWithImpl(this._self, this._then);

  final _ClassConstants _self;
  final $Res Function(_ClassConstants) _then;

/// Create a copy of ClassConstants
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = null,Object? c = freezed,}) {
  return _then(_ClassConstants(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,c: freezed == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
