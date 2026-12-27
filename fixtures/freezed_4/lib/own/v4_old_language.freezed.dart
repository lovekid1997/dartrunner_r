// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

// @dart=3.12
part of 'v4_old_language.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Keyword {

 int get b;
/// Create a copy of Keyword
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeywordCopyWith<Keyword> get copyWith => _$KeywordCopyWithImpl<Keyword>(this as Keyword, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Keyword;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Keyword&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.b, _this.b) || other.b == _this.b));
}


@override
int get hashCode {
  final _this = this as Keyword;
  return Object.hash(runtimeType,_this.a,_this.b);
}

@override
String toString() {
  final _this = this as Keyword;
  return 'Keyword(a: ${_this.a}, b: ${_this.b})';
}


}

/// @nodoc
abstract mixin class $KeywordCopyWith<$Res>  {
  factory $KeywordCopyWith(Keyword value, $Res Function(Keyword) _then) = _$KeywordCopyWithImpl;
@useResult
$Res call({
 int a, int b
});




}
/// @nodoc
class _$KeywordCopyWithImpl<$Res>
    implements $KeywordCopyWith<$Res> {
  _$KeywordCopyWithImpl(this._self, this._then);

  final Keyword _self;
  final $Res Function(Keyword) _then;

/// Create a copy of Keyword
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = null,}) {
  return _then(Keyword(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Keyword].
extension KeywordPatterns on Keyword {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Keyword value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Keyword() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Keyword value)  $default,){
final _that = this;
switch (_that) {
case _Keyword():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Keyword value)?  $default,){
final _that = this;
switch (_that) {
case _Keyword() when $default != null:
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
case _Keyword() when $default != null:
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
case _Keyword():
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
case _Keyword() when $default != null:
return $default(_that.a,_that.b);case _:
  return null;

}
}

}

/// @nodoc


class _Keyword implements Keyword {
   _Keyword(this.a, {required this.b});
  

@override final  int a;
@override final  int b;

/// Create a copy of Keyword
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeywordCopyWith<_Keyword> get copyWith => __$KeywordCopyWithImpl<_Keyword>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Keyword&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b);
}

@override
String toString() {
    return 'Keyword(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class _$KeywordCopyWith<$Res> implements $KeywordCopyWith<$Res> {
  factory _$KeywordCopyWith(_Keyword value, $Res Function(_Keyword) _then) = __$KeywordCopyWithImpl;
@override @useResult
$Res call({
 int a, int b
});




}
/// @nodoc
class __$KeywordCopyWithImpl<$Res>
    implements _$KeywordCopyWith<$Res> {
  __$KeywordCopyWithImpl(this._self, this._then);

  final _Keyword _self;
  final $Res Function(_Keyword) _then;

/// Create a copy of Keyword
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = null,}) {
  return _then(_Keyword(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Keywords {

 int get a; int get b;
/// Create a copy of Keywords
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeywordsCopyWith<Keywords> get copyWith => _$KeywordsCopyWithImpl<Keywords>(this as Keywords, _$identity);





@override
String toString() {
  final _this = this as Keywords;
  return 'Keywords(a: ${_this.a}, b: ${_this.b})';
}


}

/// @nodoc
abstract mixin class $KeywordsCopyWith<$Res>  {
  factory $KeywordsCopyWith(Keywords value, $Res Function(Keywords) _then) = _$KeywordsCopyWithImpl;
@useResult
$Res call({
 int a, int b
});




}
/// @nodoc
class _$KeywordsCopyWithImpl<$Res>
    implements $KeywordsCopyWith<$Res> {
  _$KeywordsCopyWithImpl(this._self, this._then);

  final Keywords _self;
  final $Res Function(Keywords) _then;

/// Create a copy of Keywords
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = null,}) {
  return _then(_self.copyWith(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Keywords].
extension KeywordsPatterns on Keywords {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( KeywordsOne value)?  one,TResult Function( KeywordsTwo value)?  two,required TResult orElse(),}){
final _that = this;
switch (_that) {
case KeywordsOne() when one != null:
return one(_that);case KeywordsTwo() when two != null:
return two(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( KeywordsOne value)  one,required TResult Function( KeywordsTwo value)  two,}){
final _that = this;
switch (_that) {
case KeywordsOne():
return one(_that);case KeywordsTwo():
return two(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( KeywordsOne value)?  one,TResult? Function( KeywordsTwo value)?  two,}){
final _that = this;
switch (_that) {
case KeywordsOne() when one != null:
return one(_that);case KeywordsTwo() when two != null:
return two(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int a,  int b)?  one,TResult Function( int a,  int b)?  two,required TResult orElse(),}) {final _that = this;
switch (_that) {
case KeywordsOne() when one != null:
return one(_that.a,_that.b);case KeywordsTwo() when two != null:
return two(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int a,  int b)  one,required TResult Function( int a,  int b)  two,}) {final _that = this;
switch (_that) {
case KeywordsOne():
return one(_that.a,_that.b);case KeywordsTwo():
return two(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int a,  int b)?  one,TResult? Function( int a,  int b)?  two,}) {final _that = this;
switch (_that) {
case KeywordsOne() when one != null:
return one(_that.a,_that.b);case KeywordsTwo() when two != null:
return two(_that.a,_that.b);case _:
  return null;

}
}

}

/// @nodoc


class KeywordsOne implements Keywords {
   KeywordsOne(this.a, this.b);
  

@override final  int a;
@override  int b;

/// Create a copy of Keywords
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeywordsOneCopyWith<KeywordsOne> get copyWith => _$KeywordsOneCopyWithImpl<KeywordsOne>(this, _$identity);





@override
String toString() {
    return 'Keywords.one(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class $KeywordsOneCopyWith<$Res> implements $KeywordsCopyWith<$Res> {
  factory $KeywordsOneCopyWith(KeywordsOne value, $Res Function(KeywordsOne) _then) = _$KeywordsOneCopyWithImpl;
@override @useResult
$Res call({
 int a, int b
});




}
/// @nodoc
class _$KeywordsOneCopyWithImpl<$Res>
    implements $KeywordsOneCopyWith<$Res> {
  _$KeywordsOneCopyWithImpl(this._self, this._then);

  final KeywordsOne _self;
  final $Res Function(KeywordsOne) _then;

/// Create a copy of Keywords
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = null,}) {
  return _then(KeywordsOne(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class KeywordsTwo implements Keywords {
   KeywordsTwo(this.a, this.b);
  

@override  int a;
@override final  int b;

/// Create a copy of Keywords
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeywordsTwoCopyWith<KeywordsTwo> get copyWith => _$KeywordsTwoCopyWithImpl<KeywordsTwo>(this, _$identity);





@override
String toString() {
    return 'Keywords.two(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class $KeywordsTwoCopyWith<$Res> implements $KeywordsCopyWith<$Res> {
  factory $KeywordsTwoCopyWith(KeywordsTwo value, $Res Function(KeywordsTwo) _then) = _$KeywordsTwoCopyWithImpl;
@override @useResult
$Res call({
 int a, int b
});




}
/// @nodoc
class _$KeywordsTwoCopyWithImpl<$Res>
    implements $KeywordsTwoCopyWith<$Res> {
  _$KeywordsTwoCopyWithImpl(this._self, this._then);

  final KeywordsTwo _self;
  final $Res Function(KeywordsTwo) _then;

/// Create a copy of Keywords
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = null,}) {
  return _then(KeywordsTwo(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
