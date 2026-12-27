// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'whole.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Whole {

 int get id;
/// Create a copy of Whole
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WholeCopyWith<Whole> get copyWith => _$WholeCopyWithImpl<Whole>(this as Whole, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Whole;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Whole&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as Whole;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as Whole;
  return 'Whole(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WholeCopyWith<$Res>  {
  factory $WholeCopyWith(Whole value, $Res Function(Whole) _then) = _$WholeCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$WholeCopyWithImpl<$Res>
    implements $WholeCopyWith<$Res> {
  _$WholeCopyWithImpl(this._self, this._then);

  final Whole _self;
  final $Res Function(Whole) _then;

/// Create a copy of Whole
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(Whole(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Whole].
extension WholePatterns on Whole {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Whole value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Whole() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Whole value)  $default,){
final _that = this;
switch (_that) {
case _Whole():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Whole value)?  $default,){
final _that = this;
switch (_that) {
case _Whole() when $default != null:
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
case _Whole() when $default != null:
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
case _Whole():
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
case _Whole() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _Whole implements Whole {
  const _Whole(this.id);
  

@override final  int id;

/// Create a copy of Whole
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WholeCopyWith<_Whole> get copyWith => __$WholeCopyWithImpl<_Whole>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Whole&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'Whole(id: $id)';
}


}

/// @nodoc
abstract mixin class _$WholeCopyWith<$Res> implements $WholeCopyWith<$Res> {
  factory _$WholeCopyWith(_Whole value, $Res Function(_Whole) _then) = __$WholeCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$WholeCopyWithImpl<$Res>
    implements _$WholeCopyWith<$Res> {
  __$WholeCopyWithImpl(this._self, this._then);

  final _Whole _self;
  final $Res Function(_Whole) _then;

/// Create a copy of Whole
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Whole(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$WholePart {

 int get id;
/// Create a copy of WholePart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WholePartCopyWith<WholePart> get copyWith => _$WholePartCopyWithImpl<WholePart>(this as WholePart, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WholePart;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WholePart&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as WholePart;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as WholePart;
  return 'WholePart(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WholePartCopyWith<$Res>  {
  factory $WholePartCopyWith(WholePart value, $Res Function(WholePart) _then) = _$WholePartCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$WholePartCopyWithImpl<$Res>
    implements $WholePartCopyWith<$Res> {
  _$WholePartCopyWithImpl(this._self, this._then);

  final WholePart _self;
  final $Res Function(WholePart) _then;

/// Create a copy of WholePart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(WholePart(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WholePart].
extension WholePartPatterns on WholePart {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WholePart value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WholePart() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WholePart value)  $default,){
final _that = this;
switch (_that) {
case _WholePart():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WholePart value)?  $default,){
final _that = this;
switch (_that) {
case _WholePart() when $default != null:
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
case _WholePart() when $default != null:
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
case _WholePart():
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
case _WholePart() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _WholePart implements WholePart {
  const _WholePart(this.id);
  

@override final  int id;

/// Create a copy of WholePart
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WholePartCopyWith<_WholePart> get copyWith => __$WholePartCopyWithImpl<_WholePart>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WholePart&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WholePart(id: $id)';
}


}

/// @nodoc
abstract mixin class _$WholePartCopyWith<$Res> implements $WholePartCopyWith<$Res> {
  factory _$WholePartCopyWith(_WholePart value, $Res Function(_WholePart) _then) = __$WholePartCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$WholePartCopyWithImpl<$Res>
    implements _$WholePartCopyWith<$Res> {
  __$WholePartCopyWithImpl(this._self, this._then);

  final _WholePart _self;
  final $Res Function(_WholePart) _then;

/// Create a copy of WholePart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_WholePart(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
