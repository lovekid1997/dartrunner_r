// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'split.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SplitFirst {

 int get id;
/// Create a copy of SplitFirst
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplitFirstCopyWith<SplitFirst> get copyWith => _$SplitFirstCopyWithImpl<SplitFirst>(this as SplitFirst, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SplitFirst;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplitFirst&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as SplitFirst;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as SplitFirst;
  return 'SplitFirst(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $SplitFirstCopyWith<$Res>  {
  factory $SplitFirstCopyWith(SplitFirst value, $Res Function(SplitFirst) _then) = _$SplitFirstCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SplitFirstCopyWithImpl<$Res>
    implements $SplitFirstCopyWith<$Res> {
  _$SplitFirstCopyWithImpl(this._self, this._then);

  final SplitFirst _self;
  final $Res Function(SplitFirst) _then;

/// Create a copy of SplitFirst
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(SplitFirst(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SplitFirst].
extension SplitFirstPatterns on SplitFirst {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SplitFirst value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SplitFirst() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SplitFirst value)  $default,){
final _that = this;
switch (_that) {
case _SplitFirst():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SplitFirst value)?  $default,){
final _that = this;
switch (_that) {
case _SplitFirst() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SplitFirst() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id)  $default,) {final _that = this;
switch (_that) {
case _SplitFirst():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id)?  $default,) {final _that = this;
switch (_that) {
case _SplitFirst() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _SplitFirst implements SplitFirst {
  const _SplitFirst(this.id);
  

@override final  int id;

/// Create a copy of SplitFirst
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SplitFirstCopyWith<_SplitFirst> get copyWith => __$SplitFirstCopyWithImpl<_SplitFirst>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SplitFirst&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'SplitFirst(id: $id)';
}


}

/// @nodoc
abstract mixin class _$SplitFirstCopyWith<$Res> implements $SplitFirstCopyWith<$Res> {
  factory _$SplitFirstCopyWith(_SplitFirst value, $Res Function(_SplitFirst) _then) = __$SplitFirstCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$SplitFirstCopyWithImpl<$Res>
    implements _$SplitFirstCopyWith<$Res> {
  __$SplitFirstCopyWithImpl(this._self, this._then);

  final _SplitFirst _self;
  final $Res Function(_SplitFirst) _then;

/// Create a copy of SplitFirst
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_SplitFirst(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SplitSecond {

 int get id;
/// Create a copy of SplitSecond
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplitSecondCopyWith<SplitSecond> get copyWith => _$SplitSecondCopyWithImpl<SplitSecond>(this as SplitSecond, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SplitSecond;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplitSecond&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as SplitSecond;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as SplitSecond;
  return 'SplitSecond(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $SplitSecondCopyWith<$Res>  {
  factory $SplitSecondCopyWith(SplitSecond value, $Res Function(SplitSecond) _then) = _$SplitSecondCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SplitSecondCopyWithImpl<$Res>
    implements $SplitSecondCopyWith<$Res> {
  _$SplitSecondCopyWithImpl(this._self, this._then);

  final SplitSecond _self;
  final $Res Function(SplitSecond) _then;

/// Create a copy of SplitSecond
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(SplitSecond(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SplitSecond].
extension SplitSecondPatterns on SplitSecond {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SplitSecond value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SplitSecond() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SplitSecond value)  $default,){
final _that = this;
switch (_that) {
case _SplitSecond():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SplitSecond value)?  $default,){
final _that = this;
switch (_that) {
case _SplitSecond() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SplitSecond() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id)  $default,) {final _that = this;
switch (_that) {
case _SplitSecond():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id)?  $default,) {final _that = this;
switch (_that) {
case _SplitSecond() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _SplitSecond implements SplitSecond {
  const _SplitSecond(this.id);
  

@override final  int id;

/// Create a copy of SplitSecond
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SplitSecondCopyWith<_SplitSecond> get copyWith => __$SplitSecondCopyWithImpl<_SplitSecond>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SplitSecond&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'SplitSecond(id: $id)';
}


}

/// @nodoc
abstract mixin class _$SplitSecondCopyWith<$Res> implements $SplitSecondCopyWith<$Res> {
  factory _$SplitSecondCopyWith(_SplitSecond value, $Res Function(_SplitSecond) _then) = __$SplitSecondCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$SplitSecondCopyWithImpl<$Res>
    implements _$SplitSecondCopyWith<$Res> {
  __$SplitSecondCopyWithImpl(this._self, this._then);

  final _SplitSecond _self;
  final $Res Function(_SplitSecond) _then;

/// Create a copy of SplitSecond
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_SplitSecond(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
