// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'two_prefixes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TwoPrefixes {

 a.Shape get first; a.Box<a.Shape> get box;
/// Create a copy of TwoPrefixes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TwoPrefixesCopyWith<TwoPrefixes> get copyWith => _$TwoPrefixesCopyWithImpl<TwoPrefixes>(this as TwoPrefixes, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TwoPrefixes;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoPrefixes&&(identical(other.first, _this.first) || other.first == _this.first)&&(identical(other.box, _this.box) || other.box == _this.box));
}


@override
int get hashCode {
  final _this = this as TwoPrefixes;
  return Object.hash(runtimeType,_this.first,_this.box);
}

@override
String toString() {
  final _this = this as TwoPrefixes;
  return 'TwoPrefixes(first: ${_this.first}, box: ${_this.box})';
}


}

/// @nodoc
abstract mixin class $TwoPrefixesCopyWith<$Res>  {
  factory $TwoPrefixesCopyWith(TwoPrefixes value, $Res Function(TwoPrefixes) _then) = _$TwoPrefixesCopyWithImpl;
@useResult
$Res call({
 a.Shape first, a.Box<a.Shape> box
});




}
/// @nodoc
class _$TwoPrefixesCopyWithImpl<$Res>
    implements $TwoPrefixesCopyWith<$Res> {
  _$TwoPrefixesCopyWithImpl(this._self, this._then);

  final TwoPrefixes _self;
  final $Res Function(TwoPrefixes) _then;

/// Create a copy of TwoPrefixes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? first = null,Object? box = null,}) {
  return _then(TwoPrefixes(
first: null == first ? _self.first : first // ignore: cast_nullable_to_non_nullable
as a.Shape,box: null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as a.Box<a.Shape>,
  ));
}

}


/// Adds pattern-matching-related methods to [TwoPrefixes].
extension TwoPrefixesPatterns on TwoPrefixes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TwoPrefixes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TwoPrefixes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TwoPrefixes value)  $default,){
final _that = this;
switch (_that) {
case _TwoPrefixes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TwoPrefixes value)?  $default,){
final _that = this;
switch (_that) {
case _TwoPrefixes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( a.Shape first,  a.Box<a.Shape> box)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TwoPrefixes() when $default != null:
return $default(_that.first,_that.box);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( a.Shape first,  a.Box<a.Shape> box)  $default,) {final _that = this;
switch (_that) {
case _TwoPrefixes():
return $default(_that.first,_that.box);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( a.Shape first,  a.Box<a.Shape> box)?  $default,) {final _that = this;
switch (_that) {
case _TwoPrefixes() when $default != null:
return $default(_that.first,_that.box);case _:
  return null;

}
}

}

/// @nodoc


class _TwoPrefixes implements TwoPrefixes {
  const _TwoPrefixes({required this.first, required this.box});
  

@override final  a.Shape first;
@override final  a.Box<a.Shape> box;

/// Create a copy of TwoPrefixes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TwoPrefixesCopyWith<_TwoPrefixes> get copyWith => __$TwoPrefixesCopyWithImpl<_TwoPrefixes>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TwoPrefixes&&(identical(other.first, first) || other.first == first)&&(identical(other.box, box) || other.box == box));
}


@override
int get hashCode {
    return Object.hash(runtimeType,first,box);
}

@override
String toString() {
    return 'TwoPrefixes(first: $first, box: $box)';
}


}

/// @nodoc
abstract mixin class _$TwoPrefixesCopyWith<$Res> implements $TwoPrefixesCopyWith<$Res> {
  factory _$TwoPrefixesCopyWith(_TwoPrefixes value, $Res Function(_TwoPrefixes) _then) = __$TwoPrefixesCopyWithImpl;
@override @useResult
$Res call({
 a.Shape first, a.Box<a.Shape> box
});




}
/// @nodoc
class __$TwoPrefixesCopyWithImpl<$Res>
    implements _$TwoPrefixesCopyWith<$Res> {
  __$TwoPrefixesCopyWithImpl(this._self, this._then);

  final _TwoPrefixes _self;
  final $Res Function(_TwoPrefixes) _then;

/// Create a copy of TwoPrefixes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? first = null,Object? box = null,}) {
  return _then(_TwoPrefixes(
first: null == first ? _self.first : first // ignore: cast_nullable_to_non_nullable
as a.Shape,box: null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as a.Box<a.Shape>,
  ));
}


}

// dart format on
