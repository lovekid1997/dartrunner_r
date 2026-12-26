// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diagnostics_hidden.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Hidden {

 DiagnosticLevel get level;
/// Create a copy of Hidden
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HiddenCopyWith<Hidden> get copyWith => _$HiddenCopyWithImpl<Hidden>(this as Hidden, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Hidden;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Hidden&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as Hidden;
  return Object.hash(runtimeType,_this.level);
}

@override
String toString() {
  final _this = this as Hidden;
  return 'Hidden(level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $HiddenCopyWith<$Res>  {
  factory $HiddenCopyWith(Hidden value, $Res Function(Hidden) _then) = _$HiddenCopyWithImpl;
@useResult
$Res call({
 DiagnosticLevel level
});




}
/// @nodoc
class _$HiddenCopyWithImpl<$Res>
    implements $HiddenCopyWith<$Res> {
  _$HiddenCopyWithImpl(this._self, this._then);

  final Hidden _self;
  final $Res Function(Hidden) _then;

/// Create a copy of Hidden
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,}) {
  return _then(Hidden(
null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as DiagnosticLevel,
  ));
}

}


/// Adds pattern-matching-related methods to [Hidden].
extension HiddenPatterns on Hidden {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Hidden value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Hidden() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Hidden value)  $default,){
final _that = this;
switch (_that) {
case _Hidden():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Hidden value)?  $default,){
final _that = this;
switch (_that) {
case _Hidden() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DiagnosticLevel level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Hidden() when $default != null:
return $default(_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DiagnosticLevel level)  $default,) {final _that = this;
switch (_that) {
case _Hidden():
return $default(_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DiagnosticLevel level)?  $default,) {final _that = this;
switch (_that) {
case _Hidden() when $default != null:
return $default(_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _Hidden implements Hidden {
  const _Hidden(this.level);
  

@override final  DiagnosticLevel level;

/// Create a copy of Hidden
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HiddenCopyWith<_Hidden> get copyWith => __$HiddenCopyWithImpl<_Hidden>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hidden&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,level);
}

@override
String toString() {
    return 'Hidden(level: $level)';
}


}

/// @nodoc
abstract mixin class _$HiddenCopyWith<$Res> implements $HiddenCopyWith<$Res> {
  factory _$HiddenCopyWith(_Hidden value, $Res Function(_Hidden) _then) = __$HiddenCopyWithImpl;
@override @useResult
$Res call({
 DiagnosticLevel level
});




}
/// @nodoc
class __$HiddenCopyWithImpl<$Res>
    implements _$HiddenCopyWith<$Res> {
  __$HiddenCopyWithImpl(this._self, this._then);

  final _Hidden _self;
  final $Res Function(_Hidden) _then;

/// Create a copy of Hidden
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,}) {
  return _then(_Hidden(
null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as DiagnosticLevel,
  ));
}


}

// dart format on
