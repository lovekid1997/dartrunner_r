// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'long_defaults.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LongDefaults {

@deprecated List<String> get named;
/// Create a copy of LongDefaults
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LongDefaultsCopyWith<LongDefaults> get copyWith => _$LongDefaultsCopyWithImpl<LongDefaults>(this as LongDefaults, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LongDefaults;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LongDefaults&&const DeepCollectionEquality().equals(other.named, _this.named));
}


@override
int get hashCode {
  final _this = this as LongDefaults;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.named));
}

@override
String toString() {
  final _this = this as LongDefaults;
  return 'LongDefaults(named: ${_this.named})';
}


}

/// @nodoc
abstract mixin class $LongDefaultsCopyWith<$Res>  {
  factory $LongDefaultsCopyWith(LongDefaults value, $Res Function(LongDefaults) _then) = _$LongDefaultsCopyWithImpl;
@useResult
$Res call({
@deprecated List<String> named
});




}
/// @nodoc
class _$LongDefaultsCopyWithImpl<$Res>
    implements $LongDefaultsCopyWith<$Res> {
  _$LongDefaultsCopyWithImpl(this._self, this._then);

  final LongDefaults _self;
  final $Res Function(LongDefaults) _then;

/// Create a copy of LongDefaults
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? named = null,}) {
  return _then(_self.copyWith(
named: null == named ? _self.named : named // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LongDefaults].
extension LongDefaultsPatterns on LongDefaults {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LongDefaults value)?  $default,{TResult Function( _Positional value)?  positional,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LongDefaults() when $default != null:
return $default(_that);case _Positional() when positional != null:
return positional(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LongDefaults value)  $default,{required TResult Function( _Positional value)  positional,}){
final _that = this;
switch (_that) {
case _LongDefaults():
return $default(_that);case _Positional():
return positional(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LongDefaults value)?  $default,{TResult? Function( _Positional value)?  positional,}){
final _that = this;
switch (_that) {
case _LongDefaults() when $default != null:
return $default(_that);case _Positional() when positional != null:
return positional(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@deprecated  List<String> named, @Deprecated('no')  Map<String, int> map,  List<String> plain, @deprecated@JsonKey(name: 'a_very_long_name_for_the_key_of_this_field_in_the_json_object', includeIfNull: false)  Duration both, @deprecated  String text)?  $default,{TResult Function(@deprecated  List<String> named, @deprecated  int short)?  positional,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LongDefaults() when $default != null:
return $default(_that.named,_that.map,_that.plain,_that.both,_that.text);case _Positional() when positional != null:
return positional(_that.named,_that.short);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@deprecated  List<String> named, @Deprecated('no')  Map<String, int> map,  List<String> plain, @deprecated@JsonKey(name: 'a_very_long_name_for_the_key_of_this_field_in_the_json_object', includeIfNull: false)  Duration both, @deprecated  String text)  $default,{required TResult Function(@deprecated  List<String> named, @deprecated  int short)  positional,}) {final _that = this;
switch (_that) {
case _LongDefaults():
return $default(_that.named,_that.map,_that.plain,_that.both,_that.text);case _Positional():
return positional(_that.named,_that.short);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@deprecated  List<String> named, @Deprecated('no')  Map<String, int> map,  List<String> plain, @deprecated@JsonKey(name: 'a_very_long_name_for_the_key_of_this_field_in_the_json_object', includeIfNull: false)  Duration both, @deprecated  String text)?  $default,{TResult? Function(@deprecated  List<String> named, @deprecated  int short)?  positional,}) {final _that = this;
switch (_that) {
case _LongDefaults() when $default != null:
return $default(_that.named,_that.map,_that.plain,_that.both,_that.text);case _Positional() when positional != null:
return positional(_that.named,_that.short);case _:
  return null;

}
}

}

/// @nodoc


class _LongDefaults implements LongDefaults {
  const _LongDefaults({@deprecated  List<String> named = const <String>['aaaaaaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'], @Deprecated('no')  Map<String, int> map = const <String, int>{'aaaaaaaaaaaaaaaaaaaaaaaa' : 1, 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb' : 2},  List<String> plain = const <String>['aaaaaaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'], @deprecated@JsonKey(name: 'a_very_long_name_for_the_key_of_this_field_in_the_json_object', includeIfNull: false) this.both = const Duration(days: 1, hours: 2, minutes: 3, seconds: 4, milliseconds: 5, microseconds: 6), @deprecated this.text = 'a string that is so long that it cannot stay on the line of its parameter'}): _named = named,_map = map,_plain = plain;
  

 final  List<String> _named;
@override@JsonKey()@deprecated List<String> get named {
  if (_named is EqualUnmodifiableListView) return _named;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_named);
}

 final  Map<String, int> _map;
@JsonKey()@Deprecated('no') Map<String, int> get map {
  if (_map is EqualUnmodifiableMapView) return _map;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_map);
}

 final  List<String> _plain;
@JsonKey() List<String> get plain {
  if (_plain is EqualUnmodifiableListView) return _plain;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plain);
}

@deprecated@JsonKey(name: 'a_very_long_name_for_the_key_of_this_field_in_the_json_object', includeIfNull: false) final  Duration both;
@JsonKey()@deprecated final  String text;

/// Create a copy of LongDefaults
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LongDefaultsCopyWith<_LongDefaults> get copyWith => __$LongDefaultsCopyWithImpl<_LongDefaults>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LongDefaults&&const DeepCollectionEquality().equals(other.named, _named)&&const DeepCollectionEquality().equals(other.map, _map)&&const DeepCollectionEquality().equals(other.plain, _plain)&&(identical(other.both, both) || other.both == both)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_named),const DeepCollectionEquality().hash(_map),const DeepCollectionEquality().hash(_plain),both,text);
}

@override
String toString() {
    return 'LongDefaults(named: $named, map: $map, plain: $plain, both: $both, text: $text)';
}


}

/// @nodoc
abstract mixin class _$LongDefaultsCopyWith<$Res> implements $LongDefaultsCopyWith<$Res> {
  factory _$LongDefaultsCopyWith(_LongDefaults value, $Res Function(_LongDefaults) _then) = __$LongDefaultsCopyWithImpl;
@override @useResult
$Res call({
@deprecated List<String> named,@Deprecated('no') Map<String, int> map, List<String> plain,@deprecated@JsonKey(name: 'a_very_long_name_for_the_key_of_this_field_in_the_json_object', includeIfNull: false) Duration both,@deprecated String text
});




}
/// @nodoc
class __$LongDefaultsCopyWithImpl<$Res>
    implements _$LongDefaultsCopyWith<$Res> {
  __$LongDefaultsCopyWithImpl(this._self, this._then);

  final _LongDefaults _self;
  final $Res Function(_LongDefaults) _then;

/// Create a copy of LongDefaults
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? named = null,Object? map = null,Object? plain = null,Object? both = null,Object? text = null,}) {
  return _then(_LongDefaults(
named: null == named ? _self._named : named // ignore: cast_nullable_to_non_nullable
as List<String>,map: null == map ? _self._map : map // ignore: cast_nullable_to_non_nullable
as Map<String, int>,plain: null == plain ? _self._plain : plain // ignore: cast_nullable_to_non_nullable
as List<String>,both: null == both ? _self.both : both // ignore: cast_nullable_to_non_nullable
as Duration,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Positional implements LongDefaults {
  const _Positional([@deprecated  List<String> named = const <String>['aaaaaaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'], @deprecated this.short = 1]): _named = named;
  

 final  List<String> _named;
@override@JsonKey()@deprecated List<String> get named {
  if (_named is EqualUnmodifiableListView) return _named;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_named);
}

@JsonKey()@deprecated final  int short;

/// Create a copy of LongDefaults
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PositionalCopyWith<_Positional> get copyWith => __$PositionalCopyWithImpl<_Positional>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Positional&&const DeepCollectionEquality().equals(other.named, _named)&&(identical(other.short, short) || other.short == short));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_named),short);
}

@override
String toString() {
    return 'LongDefaults.positional(named: $named, short: $short)';
}


}

/// @nodoc
abstract mixin class _$PositionalCopyWith<$Res> implements $LongDefaultsCopyWith<$Res> {
  factory _$PositionalCopyWith(_Positional value, $Res Function(_Positional) _then) = __$PositionalCopyWithImpl;
@override @useResult
$Res call({
@deprecated List<String> named,@deprecated int short
});




}
/// @nodoc
class __$PositionalCopyWithImpl<$Res>
    implements _$PositionalCopyWith<$Res> {
  __$PositionalCopyWithImpl(this._self, this._then);

  final _Positional _self;
  final $Res Function(_Positional) _then;

/// Create a copy of LongDefaults
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? named = null,Object? short = null,}) {
  return _then(_Positional(
null == named ? _self._named : named // ignore: cast_nullable_to_non_nullable
as List<String>,null == short ? _self.short : short // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LongMutable {

@JsonKey(name: 'x') List<int> get list;@JsonKey(name: 'x') set list(List<int> value);
/// Create a copy of LongMutable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LongMutableCopyWith<LongMutable> get copyWith => _$LongMutableCopyWithImpl<LongMutable>(this as LongMutable, _$identity);





@override
String toString() {
  final _this = this as LongMutable;
  return 'LongMutable(list: ${_this.list})';
}


}

/// @nodoc
abstract mixin class $LongMutableCopyWith<$Res>  {
  factory $LongMutableCopyWith(LongMutable value, $Res Function(LongMutable) _then) = _$LongMutableCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'x') List<int> list
});




}
/// @nodoc
class _$LongMutableCopyWithImpl<$Res>
    implements $LongMutableCopyWith<$Res> {
  _$LongMutableCopyWithImpl(this._self, this._then);

  final LongMutable _self;
  final $Res Function(LongMutable) _then;

/// Create a copy of LongMutable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? list = null,}) {
  return _then(LongMutable(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [LongMutable].
extension LongMutablePatterns on LongMutable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LongMutable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LongMutable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LongMutable value)  $default,){
final _that = this;
switch (_that) {
case _LongMutable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LongMutable value)?  $default,){
final _that = this;
switch (_that) {
case _LongMutable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'x')  List<int> list)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LongMutable() when $default != null:
return $default(_that.list);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'x')  List<int> list)  $default,) {final _that = this;
switch (_that) {
case _LongMutable():
return $default(_that.list);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'x')  List<int> list)?  $default,) {final _that = this;
switch (_that) {
case _LongMutable() when $default != null:
return $default(_that.list);case _:
  return null;

}
}

}

/// @nodoc


class _LongMutable implements LongMutable {
   _LongMutable({@JsonKey(name: 'x') this.list = const <int>[1111111111, 2222222222, 3333333333, 4444444444, 5555555555, 6666666666]});
  

@override@JsonKey(name: 'x')  List<int> list;

/// Create a copy of LongMutable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LongMutableCopyWith<_LongMutable> get copyWith => __$LongMutableCopyWithImpl<_LongMutable>(this, _$identity);





@override
String toString() {
    return 'LongMutable(list: $list)';
}


}

/// @nodoc
abstract mixin class _$LongMutableCopyWith<$Res> implements $LongMutableCopyWith<$Res> {
  factory _$LongMutableCopyWith(_LongMutable value, $Res Function(_LongMutable) _then) = __$LongMutableCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'x') List<int> list
});




}
/// @nodoc
class __$LongMutableCopyWithImpl<$Res>
    implements _$LongMutableCopyWith<$Res> {
  __$LongMutableCopyWithImpl(this._self, this._then);

  final _LongMutable _self;
  final $Res Function(_LongMutable) _then;

/// Create a copy of LongMutable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? list = null,}) {
  return _then(_LongMutable(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
