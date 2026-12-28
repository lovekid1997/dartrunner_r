// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'frozen.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Frozen {

 int get id; int get count; List<String> get names; Level get level; String? get note;
/// Create a copy of Frozen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrozenCopyWith<Frozen> get copyWith => _$FrozenCopyWithImpl<Frozen>(this as Frozen, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Frozen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Frozen&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.names, _this.names)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as Frozen;
  return Object.hash(runtimeType,_this.id,_this.count,const DeepCollectionEquality().hash(_this.names),_this.level,_this.note);
}

@override
String toString() {
  final _this = this as Frozen;
  return 'Frozen(id: ${_this.id}, count: ${_this.count}, names: ${_this.names}, level: ${_this.level}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $FrozenCopyWith<$Res>  {
  factory $FrozenCopyWith(Frozen value, $Res Function(Frozen) _then) = _$FrozenCopyWithImpl;
@useResult
$Res call({
 int id, int count, List<String> names, Level level, String? note
});




}
/// @nodoc
class _$FrozenCopyWithImpl<$Res>
    implements $FrozenCopyWith<$Res> {
  _$FrozenCopyWithImpl(this._self, this._then);

  final Frozen _self;
  final $Res Function(Frozen) _then;

/// Create a copy of Frozen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? count = null,Object? names = null,Object? level = null,Object? note = freezed,}) {
  return _then(Frozen(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as List<String>,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as Level,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Frozen].
extension FrozenPatterns on Frozen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Frozen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Frozen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Frozen value)  $default,){
final _that = this;
switch (_that) {
case _Frozen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Frozen value)?  $default,){
final _that = this;
switch (_that) {
case _Frozen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int count,  List<String> names,  Level level,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Frozen() when $default != null:
return $default(_that.id,_that.count,_that.names,_that.level,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int count,  List<String> names,  Level level,  String? note)  $default,) {final _that = this;
switch (_that) {
case _Frozen():
return $default(_that.id,_that.count,_that.names,_that.level,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int count,  List<String> names,  Level level,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _Frozen() when $default != null:
return $default(_that.id,_that.count,_that.names,_that.level,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _Frozen implements Frozen {
  const _Frozen({required this.id, this.count = 3,  List<String> names = const <String>['a'], this.level = Level.high, this.note}): _names = names;
  

@override final  int id;
@override@JsonKey() final  int count;
 final  List<String> _names;
@override@JsonKey() List<String> get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}

@override@JsonKey() final  Level level;
@override final  String? note;

/// Create a copy of Frozen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FrozenCopyWith<_Frozen> get copyWith => __$FrozenCopyWithImpl<_Frozen>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Frozen&&(identical(other.id, id) || other.id == id)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.names, _names)&&(identical(other.level, level) || other.level == level)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,count,const DeepCollectionEquality().hash(_names),level,note);
}

@override
String toString() {
    return 'Frozen(id: $id, count: $count, names: $names, level: $level, note: $note)';
}


}

/// @nodoc
abstract mixin class _$FrozenCopyWith<$Res> implements $FrozenCopyWith<$Res> {
  factory _$FrozenCopyWith(_Frozen value, $Res Function(_Frozen) _then) = __$FrozenCopyWithImpl;
@override @useResult
$Res call({
 int id, int count, List<String> names, Level level, String? note
});




}
/// @nodoc
class __$FrozenCopyWithImpl<$Res>
    implements _$FrozenCopyWith<$Res> {
  __$FrozenCopyWithImpl(this._self, this._then);

  final _Frozen _self;
  final $Res Function(_Frozen) _then;

/// Create a copy of Frozen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? count = null,Object? names = null,Object? level = null,Object? note = freezed,}) {
  return _then(_Frozen(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as List<String>,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as Level,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
