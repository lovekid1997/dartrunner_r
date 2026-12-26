// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'v4_records.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$R {

 (int,) get one; (int, String,) get two; ({int a, List<int> b,}) get named; (int, int,) get withConst; List<(int,)> get list;@JsonKey(includeFromJson: false, includeToJson: false) Conf get conf; Map<String, ({int x,})> get map;@Assert('one != null') int? get gone;
/// Create a copy of R
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RCopyWith<R> get copyWith => _$RCopyWithImpl<R>(this as R, _$identity);

  /// Serializes this R to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as R;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is R&&(identical(other.one, _this.one) || other.one == _this.one)&&(identical(other.two, _this.two) || other.two == _this.two)&&(identical(other.named, _this.named) || other.named == _this.named)&&(identical(other.withConst, _this.withConst) || other.withConst == _this.withConst)&&const DeepCollectionEquality().equals(other.list, _this.list)&&(identical(other.conf, _this.conf) || other.conf == _this.conf)&&const DeepCollectionEquality().equals(other.map, _this.map)&&(identical(other.gone, _this.gone) || other.gone == _this.gone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as R;
  return Object.hash(runtimeType,_this.one,_this.two,_this.named,_this.withConst,const DeepCollectionEquality().hash(_this.list),_this.conf,const DeepCollectionEquality().hash(_this.map),_this.gone);
}

@override
String toString() {
  final _this = this as R;
  return 'R(one: ${_this.one}, two: ${_this.two}, named: ${_this.named}, withConst: ${_this.withConst}, list: ${_this.list}, conf: ${_this.conf}, map: ${_this.map}, gone: ${_this.gone})';
}


}

/// @nodoc
abstract mixin class $RCopyWith<$Res>  {
  factory $RCopyWith(R value, $Res Function(R) _then) = _$RCopyWithImpl;
@useResult
$Res call({
 (int,) one, (int, String,) two, ({int a, List<int> b,}) named, (int, int,) withConst, List<(int,)> list,@JsonKey(includeFromJson: false, includeToJson: false) Conf conf, Map<String, ({int x,})> map,@Assert('one != null') int? gone
});




}
/// @nodoc
class _$RCopyWithImpl<$Res>
    implements $RCopyWith<$Res> {
  _$RCopyWithImpl(this._self, this._then);

  final R _self;
  final $Res Function(R) _then;

/// Create a copy of R
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? one = null,Object? two = null,Object? named = null,Object? withConst = null,Object? list = null,Object? conf = null,Object? map = null,Object? gone = freezed,}) {
  return _then(R(
one: null == one ? _self.one : one // ignore: cast_nullable_to_non_nullable
as (int,),two: null == two ? _self.two : two // ignore: cast_nullable_to_non_nullable
as (int, String,),named: null == named ? _self.named : named // ignore: cast_nullable_to_non_nullable
as ({int a, List<int> b,}),withConst: null == withConst ? _self.withConst : withConst // ignore: cast_nullable_to_non_nullable
as (int, int,),list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<(int,)>,conf: null == conf ? _self.conf : conf // ignore: cast_nullable_to_non_nullable
as Conf,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as Map<String, ({int x,})>,gone: freezed == gone ? _self.gone : gone // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [R].
extension RPatterns on R {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _R value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _R() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _R value)  $default,){
final _that = this;
switch (_that) {
case _R():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _R value)?  $default,){
final _that = this;
switch (_that) {
case _R() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( (int,) one,  (int, String,) two,  ({int a, List<int> b,}) named,  (int, int,) withConst,  List<(int,)> list, @JsonKey(includeFromJson: false, includeToJson: false)  Conf conf,  Map<String, ({int x,})> map, @Assert('one != null')  int? gone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _R() when $default != null:
return $default(_that.one,_that.two,_that.named,_that.withConst,_that.list,_that.conf,_that.map,_that.gone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( (int,) one,  (int, String,) two,  ({int a, List<int> b,}) named,  (int, int,) withConst,  List<(int,)> list, @JsonKey(includeFromJson: false, includeToJson: false)  Conf conf,  Map<String, ({int x,})> map, @Assert('one != null')  int? gone)  $default,) {final _that = this;
switch (_that) {
case _R():
return $default(_that.one,_that.two,_that.named,_that.withConst,_that.list,_that.conf,_that.map,_that.gone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( (int,) one,  (int, String,) two,  ({int a, List<int> b,}) named,  (int, int,) withConst,  List<(int,)> list, @JsonKey(includeFromJson: false, includeToJson: false)  Conf conf,  Map<String, ({int x,})> map, @Assert('one != null')  int? gone)?  $default,) {final _that = this;
switch (_that) {
case _R() when $default != null:
return $default(_that.one,_that.two,_that.named,_that.withConst,_that.list,_that.conf,_that.map,_that.gone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _R implements R {
  const _R({this.one = const (1,), this.two = const (1, 'a'), this.named = const (a: 1, b: const <int>[1]), this.withConst = const (1, 2),  List<(int,)> list = const [(1,), (2,)], @JsonKey(includeFromJson: false, includeToJson: false) this.conf = const Conf((1, 'x'), f: twice),  Map<String, ({int x,})> map = const {'k' : (x: 1)}, @Assert('one != null') this.gone}): _list = list,_map = map;
  factory _R.fromJson(Map<String, dynamic> json) => _$RFromJson(json);

@override@JsonKey() final  (int,) one;
@override@JsonKey() final  (int, String,) two;
@override@JsonKey() final  ({int a, List<int> b,}) named;
@override@JsonKey() final  (int, int,) withConst;
 final  List<(int,)> _list;
@override@JsonKey() List<(int,)> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}

@override@JsonKey(includeFromJson: false, includeToJson: false) final  Conf conf;
 final  Map<String, ({int x,})> _map;
@override@JsonKey() Map<String, ({int x,})> get map {
  if (_map is EqualUnmodifiableMapView) return _map;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_map);
}

@override@Assert('one != null') final  int? gone;

/// Create a copy of R
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RCopyWith<_R> get copyWith => __$RCopyWithImpl<_R>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _R&&(identical(other.one, one) || other.one == one)&&(identical(other.two, two) || other.two == two)&&(identical(other.named, named) || other.named == named)&&(identical(other.withConst, withConst) || other.withConst == withConst)&&const DeepCollectionEquality().equals(other.list, _list)&&(identical(other.conf, conf) || other.conf == conf)&&const DeepCollectionEquality().equals(other.map, _map)&&(identical(other.gone, gone) || other.gone == gone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,one,two,named,withConst,const DeepCollectionEquality().hash(_list),conf,const DeepCollectionEquality().hash(_map),gone);
}

@override
String toString() {
    return 'R(one: $one, two: $two, named: $named, withConst: $withConst, list: $list, conf: $conf, map: $map, gone: $gone)';
}


}

/// @nodoc
abstract mixin class _$RCopyWith<$Res> implements $RCopyWith<$Res> {
  factory _$RCopyWith(_R value, $Res Function(_R) _then) = __$RCopyWithImpl;
@override @useResult
$Res call({
 (int,) one, (int, String,) two, ({int a, List<int> b,}) named, (int, int,) withConst, List<(int,)> list,@JsonKey(includeFromJson: false, includeToJson: false) Conf conf, Map<String, ({int x,})> map,@Assert('one != null') int? gone
});




}
/// @nodoc
class __$RCopyWithImpl<$Res>
    implements _$RCopyWith<$Res> {
  __$RCopyWithImpl(this._self, this._then);

  final _R _self;
  final $Res Function(_R) _then;

/// Create a copy of R
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? one = null,Object? two = null,Object? named = null,Object? withConst = null,Object? list = null,Object? conf = null,Object? map = null,Object? gone = freezed,}) {
  return _then(_R(
one: null == one ? _self.one : one // ignore: cast_nullable_to_non_nullable
as (int,),two: null == two ? _self.two : two // ignore: cast_nullable_to_non_nullable
as (int, String,),named: null == named ? _self.named : named // ignore: cast_nullable_to_non_nullable
as ({int a, List<int> b,}),withConst: null == withConst ? _self.withConst : withConst // ignore: cast_nullable_to_non_nullable
as (int, int,),list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<(int,)>,conf: null == conf ? _self.conf : conf // ignore: cast_nullable_to_non_nullable
as Conf,map: null == map ? _self._map : map // ignore: cast_nullable_to_non_nullable
as Map<String, ({int x,})>,gone: freezed == gone ? _self.gone : gone // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$U<T> {

 (int,)? get x;
/// Create a copy of U
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UCopyWith<T, U<T>> get copyWith => _$UCopyWithImpl<T, U<T>>(this as U<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as U<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is U<T>&&(identical(other.x, _this.x) || other.x == _this.x));
}


@override
int get hashCode {
  final _this = this as U<T>;
  return Object.hash(runtimeType,_this.x);
}

@override
String toString() {
  final _this = this as U<T>;
  return 'U<$T>(x: ${_this.x})';
}


}

/// @nodoc
abstract mixin class $UCopyWith<T,$Res>  {
  factory $UCopyWith(U<T> value, $Res Function(U<T>) _then) = _$UCopyWithImpl;
@useResult
$Res call({
 (int,) x
});




}
/// @nodoc
class _$UCopyWithImpl<T,$Res>
    implements $UCopyWith<T, $Res> {
  _$UCopyWithImpl(this._self, this._then);

  final U<T> _self;
  final $Res Function(U<T>) _then;

/// Create a copy of U
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,}) {
  return _then(_self.copyWith(
x: null == x ? _self.x! : x // ignore: cast_nullable_to_non_nullable
as (int,),
  ));
}

}


/// Adds pattern-matching-related methods to [U].
extension UPatterns<T> on U<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Ua<T> value)?  a,TResult Function( Ub<T> value)?  b,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Ua() when a != null:
return a(_that);case Ub() when b != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Ua<T> value)  a,required TResult Function( Ub<T> value)  b,}){
final _that = this;
switch (_that) {
case Ua():
return a(_that);case Ub():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Ua<T> value)?  a,TResult? Function( Ub<T> value)?  b,}){
final _that = this;
switch (_that) {
case Ua() when a != null:
return a(_that);case Ub() when b != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( (int,) x,  (int,) y)?  a,TResult Function( T value,  (int,)? x)?  b,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Ua() when a != null:
return a(_that.x,_that.y);case Ub() when b != null:
return b(_that.value,_that.x);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( (int,) x,  (int,) y)  a,required TResult Function( T value,  (int,)? x)  b,}) {final _that = this;
switch (_that) {
case Ua():
return a(_that.x,_that.y);case Ub():
return b(_that.value,_that.x);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( (int,) x,  (int,) y)?  a,TResult? Function( T value,  (int,)? x)?  b,}) {final _that = this;
switch (_that) {
case Ua() when a != null:
return a(_that.x,_that.y);case Ub() when b != null:
return b(_that.value,_that.x);case _:
  return null;

}
}

}

/// @nodoc


class Ua<T> extends U<T> {
  const Ua(this.x, [this.y = const (1,)]): super._();
  

@override final  (int,) x;
@JsonKey() final  (int,) y;

/// Create a copy of U
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UaCopyWith<T, Ua<T>> get copyWith => _$UaCopyWithImpl<T, Ua<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Ua<T>&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y));
}


@override
int get hashCode {
    return Object.hash(runtimeType,x,y);
}

@override
String toString() {
    return 'U<$T>.a(x: $x, y: $y)';
}


}

/// @nodoc
abstract mixin class $UaCopyWith<T,$Res> implements $UCopyWith<T, $Res> {
  factory $UaCopyWith(Ua<T> value, $Res Function(Ua<T>) _then) = _$UaCopyWithImpl;
@override @useResult
$Res call({
 (int,) x, (int,) y
});




}
/// @nodoc
class _$UaCopyWithImpl<T,$Res>
    implements $UaCopyWith<T, $Res> {
  _$UaCopyWithImpl(this._self, this._then);

  final Ua<T> _self;
  final $Res Function(Ua<T>) _then;

/// Create a copy of U
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,Object? y = null,}) {
  return _then(Ua<T>(
null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as (int,),null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as (int,),
  ));
}


}

/// @nodoc


class Ub<T> extends U<T> {
  const Ub({required this.value, this.x}): super._();
  

 final  T value;
@override final  (int,)? x;

/// Create a copy of U
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UbCopyWith<T, Ub<T>> get copyWith => _$UbCopyWithImpl<T, Ub<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Ub<T>&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.x, x) || other.x == x));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value),x);
}

@override
String toString() {
    return 'U<$T>.b(value: $value, x: $x)';
}


}

/// @nodoc
abstract mixin class $UbCopyWith<T,$Res> implements $UCopyWith<T, $Res> {
  factory $UbCopyWith(Ub<T> value, $Res Function(Ub<T>) _then) = _$UbCopyWithImpl;
@override @useResult
$Res call({
 T value, (int,)? x
});




}
/// @nodoc
class _$UbCopyWithImpl<T,$Res>
    implements $UbCopyWith<T, $Res> {
  _$UbCopyWithImpl(this._self, this._then);

  final Ub<T> _self;
  final $Res Function(Ub<T>) _then;

/// Create a copy of U
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? x = freezed,}) {
  return _then(Ub<T>(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,x: freezed == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as (int,)?,
  ));
}


}

// dart format on
