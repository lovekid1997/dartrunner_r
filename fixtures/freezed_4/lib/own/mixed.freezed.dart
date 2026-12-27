// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mixed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Plain {


/// Create a copy of Plain
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlainCopyWith<Plain> get copyWith => _$PlainCopyWithImpl<Plain>(this as Plain, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Plain;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plain&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.b, _this.b) || other.b == _this.b)&&const DeepCollectionEquality().equals(other.names, _this.names));
}


@override
int get hashCode {
  final _this = this as Plain;
  return Object.hash(runtimeType,_this.a,_this.b,const DeepCollectionEquality().hash(_this.names));
}

@override
String toString() {
  final _this = this as Plain;
  return 'Plain(a: ${_this.a}, b: ${_this.b}, names: ${_this.names})';
}


}

/// @nodoc
abstract mixin class $PlainCopyWith<$Res>  {
  factory $PlainCopyWith(Plain value, $Res Function(Plain) _then) = _$PlainCopyWithImpl;
@useResult
$Res call({
 int a, int b, List<String> names
});




}
/// @nodoc
class _$PlainCopyWithImpl<$Res>
    implements $PlainCopyWith<$Res> {
  _$PlainCopyWithImpl(this._self, this._then);

  final Plain _self;
  final $Res Function(Plain) _then;

/// Create a copy of Plain
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = null,Object? names = null,}) {
  return _then(Plain(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Plain].
extension PlainPatterns on Plain {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

/// @nodoc
mixin _$Positional {


/// Create a copy of Positional
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PositionalCopyWith<Positional> get copyWith => _$PositionalCopyWithImpl<Positional>(this as Positional, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Positional;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Positional&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.b, _this.b) || other.b == _this.b)&&(identical(other.c, _this.c) || other.c == _this.c));
}


@override
int get hashCode {
  final _this = this as Positional;
  return Object.hash(runtimeType,_this.a,_this.b,_this.c);
}

@override
String toString() {
  final _this = this as Positional;
  return 'Positional(a: ${_this.a}, b: ${_this.b}, c: ${_this.c})';
}


}

/// @nodoc
abstract mixin class $PositionalCopyWith<$Res>  {
  factory $PositionalCopyWith(Positional value, $Res Function(Positional) _then) = _$PositionalCopyWithImpl;
@useResult
$Res call({
 int a, int? b, num c
});




}
/// @nodoc
class _$PositionalCopyWithImpl<$Res>
    implements $PositionalCopyWith<$Res> {
  _$PositionalCopyWithImpl(this._self, this._then);

  final Positional _self;
  final $Res Function(Positional) _then;

/// Create a copy of Positional
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = freezed,Object? c = null,}) {
  return _then(Positional(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int?,null == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [Positional].
extension PositionalPatterns on Positional {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

/// @nodoc
mixin _$OnlyPrivate<T extends Object> {


/// Create a copy of OnlyPrivate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlyPrivateCopyWith<T, OnlyPrivate<T>> get copyWith => _$OnlyPrivateCopyWithImpl<T, OnlyPrivate<T>>(this as OnlyPrivate<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlyPrivate<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlyPrivate<T>&&const DeepCollectionEquality().equals(other.value, _this.value)&&const DeepCollectionEquality().equals(other.other, _this.other));
}


@override
int get hashCode {
  final _this = this as OnlyPrivate<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.value),const DeepCollectionEquality().hash(_this.other));
}

@override
String toString() {
  final _this = this as OnlyPrivate<T>;
  return 'OnlyPrivate<$T>(value: ${_this.value}, other: ${_this.other})';
}


}

/// @nodoc
abstract mixin class $OnlyPrivateCopyWith<T extends Object,$Res>  {
  factory $OnlyPrivateCopyWith(OnlyPrivate<T> value, $Res Function(OnlyPrivate<T>) _then) = _$OnlyPrivateCopyWithImpl;
@useResult
$Res call({
 T value, T? other
});




}
/// @nodoc
class _$OnlyPrivateCopyWithImpl<T extends Object,$Res>
    implements $OnlyPrivateCopyWith<T, $Res> {
  _$OnlyPrivateCopyWithImpl(this._self, this._then);

  final OnlyPrivate<T> _self;
  final $Res Function(OnlyPrivate<T>) _then;

/// Create a copy of OnlyPrivate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? other = freezed,}) {
  return _then(OnlyPrivate._(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as T?,
  ));
}

}



/// @nodoc
mixin _$NamedOnly {


/// Create a copy of NamedOnly
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedOnlyCopyWith<NamedOnly> get copyWith => _$NamedOnlyCopyWithImpl<NamedOnly>(this as NamedOnly, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NamedOnly;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedOnly&&(identical(other.a, _this.a) || other.a == _this.a));
}


@override
int get hashCode {
  final _this = this as NamedOnly;
  return Object.hash(runtimeType,_this.a);
}

@override
String toString() {
  final _this = this as NamedOnly;
  return 'NamedOnly(a: ${_this.a})';
}


}

/// @nodoc
abstract mixin class $NamedOnlyCopyWith<$Res>  {
  factory $NamedOnlyCopyWith(NamedOnly value, $Res Function(NamedOnly) _then) = _$NamedOnlyCopyWithImpl;
@useResult
$Res call({
 int a
});




}
/// @nodoc
class _$NamedOnlyCopyWithImpl<$Res>
    implements $NamedOnlyCopyWith<$Res> {
  _$NamedOnlyCopyWithImpl(this._self, this._then);

  final NamedOnly _self;
  final $Res Function(NamedOnly) _then;

/// Create a copy of NamedOnly
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,}) {
  return _then(NamedOnly.make(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedOnly].
extension NamedOnlyPatterns on NamedOnly {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

/// @nodoc
mixin _$NoCopy {





@override
bool operator ==(Object other) {
  final _this = this as NoCopy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoCopy&&(identical(other.a, _this.a) || other.a == _this.a));
}


@override
int get hashCode {
  final _this = this as NoCopy;
  return Object.hash(runtimeType,_this.a);
}

@override
String toString() {
  final _this = this as NoCopy;
  return 'NoCopy(a: ${_this.a})';
}


}

/// @nodoc
class $NoCopyCopyWith<$Res>  {
$NoCopyCopyWith(NoCopy _, $Res Function(NoCopy) __);
}


/// Adds pattern-matching-related methods to [NoCopy].
extension NoCopyPatterns on NoCopy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

/// @nodoc
mixin _$Mixed {





@override
bool operator ==(Object other) {
  final _this = this as Mixed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Mixed&&(identical(other.time, _this.time) || other.time == _this.time));
}


@override
int get hashCode {
  final _this = this as Mixed;
  return Object.hash(runtimeType,_this.time);
}

@override
String toString() {
  final _this = this as Mixed;
  return 'Mixed(time: ${_this.time})';
}


}

/// @nodoc
class $MixedCopyWith<$Res>  {
$MixedCopyWith(Mixed _, $Res Function(Mixed) __);
}


/// Adds pattern-matching-related methods to [Mixed].
extension MixedPatterns on Mixed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MixedOne value)?  one,TResult Function( _MixedTwo value)?  two,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MixedOne() when one != null:
return one(_that);case _MixedTwo() when two != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MixedOne value)  one,required TResult Function( _MixedTwo value)  two,}){
final _that = this;
switch (_that) {
case MixedOne():
return one(_that);case _MixedTwo():
return two(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MixedOne value)?  one,TResult? Function( _MixedTwo value)?  two,}){
final _that = this;
switch (_that) {
case MixedOne() when one != null:
return one(_that);case _MixedTwo() when two != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int a,  DateTime? time)?  one,TResult Function( String b,  List<int>? list)?  two,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MixedOne() when one != null:
return one(_that.a,_that.time);case _MixedTwo() when two != null:
return two(_that.b,_that.list);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int a,  DateTime? time)  one,required TResult Function( String b,  List<int>? list)  two,}) {final _that = this;
switch (_that) {
case MixedOne():
return one(_that.a,_that.time);case _MixedTwo():
return two(_that.b,_that.list);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int a,  DateTime? time)?  one,TResult? Function( String b,  List<int>? list)?  two,}) {final _that = this;
switch (_that) {
case MixedOne() when one != null:
return one(_that.a,_that.time);case _MixedTwo() when two != null:
return two(_that.b,_that.list);case _:
  return null;

}
}

}

/// @nodoc


class MixedOne extends Mixed {
   MixedOne(this.a, { DateTime? time}): super._(time: time);
  

 final  int a;

/// Create a copy of Mixed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MixedOneCopyWith<MixedOne> get copyWith => _$MixedOneCopyWithImpl<MixedOne>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MixedOne&&(identical(other.a, a) || other.a == a)&&(identical(other.time, time) || other.time == time));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,time);
}

@override
String toString() {
    return 'Mixed.one(a: $a, time: $time)';
}


}

/// @nodoc
abstract mixin class $MixedOneCopyWith<$Res> implements $MixedCopyWith<$Res> {
  factory $MixedOneCopyWith(MixedOne value, $Res Function(MixedOne) _then) = _$MixedOneCopyWithImpl;
@useResult
$Res call({
 int a, DateTime? time
});




}
/// @nodoc
class _$MixedOneCopyWithImpl<$Res>
    implements $MixedOneCopyWith<$Res> {
  _$MixedOneCopyWithImpl(this._self, this._then);

  final MixedOne _self;
  final $Res Function(MixedOne) _then;

/// Create a copy of Mixed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? a = null,Object? time = freezed,}) {
  return _then(MixedOne(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class _MixedTwo extends Mixed {
  const _MixedTwo({required this.b,  List<int>? list}): _list = list,super._();
  

 final  String b;
 final  List<int>? _list;
 List<int>? get list {
  final value = _list;
  if (value == null) return null;
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Mixed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MixedTwoCopyWith<_MixedTwo> get copyWith => __$MixedTwoCopyWithImpl<_MixedTwo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MixedTwo&&(identical(other.b, b) || other.b == b)&&const DeepCollectionEquality().equals(other.list, _list));
}


@override
int get hashCode {
    return Object.hash(runtimeType,b,const DeepCollectionEquality().hash(_list));
}

@override
String toString() {
    return 'Mixed.two(b: $b, list: $list)';
}


}

/// @nodoc
abstract mixin class _$MixedTwoCopyWith<$Res> implements $MixedCopyWith<$Res> {
  factory _$MixedTwoCopyWith(_MixedTwo value, $Res Function(_MixedTwo) _then) = __$MixedTwoCopyWithImpl;
@useResult
$Res call({
 String b, List<int>? list
});




}
/// @nodoc
class __$MixedTwoCopyWithImpl<$Res>
    implements _$MixedTwoCopyWith<$Res> {
  __$MixedTwoCopyWithImpl(this._self, this._then);

  final _MixedTwo _self;
  final $Res Function(_MixedTwo) _then;

/// Create a copy of Mixed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? b = null,Object? list = freezed,}) {
  return _then(_MixedTwo(
b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as String,list: freezed == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}


}

/// @nodoc
mixin _$SuperNamed {

 List<int> get more;
/// Create a copy of SuperNamed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuperNamedCopyWith<SuperNamed> get copyWith => _$SuperNamedCopyWithImpl<SuperNamed>(this as SuperNamed, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SuperNamed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuperNamed&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&const DeepCollectionEquality().equals(other.more, _this.more));
}


@override
int get hashCode {
  final _this = this as SuperNamed;
  return Object.hash(runtimeType,_this.id,_this.tag,const DeepCollectionEquality().hash(_this.more));
}

@override
String toString() {
  final _this = this as SuperNamed;
  return 'SuperNamed(id: ${_this.id}, tag: ${_this.tag}, more: ${_this.more})';
}


}

/// @nodoc
abstract mixin class $SuperNamedCopyWith<$Res>  {
  factory $SuperNamedCopyWith(SuperNamed value, $Res Function(SuperNamed) _then) = _$SuperNamedCopyWithImpl;
@useResult
$Res call({
 int id, String? tag, List<int> more
});




}
/// @nodoc
class _$SuperNamedCopyWithImpl<$Res>
    implements $SuperNamedCopyWith<$Res> {
  _$SuperNamedCopyWithImpl(this._self, this._then);

  final SuperNamed _self;
  final $Res Function(SuperNamed) _then;

/// Create a copy of SuperNamed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tag = freezed,Object? more = null,}) {
  return _then(SuperNamed(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,more: null == more ? _self.more : more // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [SuperNamed].
extension SuperNamedPatterns on SuperNamed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuperNamed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuperNamed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuperNamed value)  $default,){
final _that = this;
switch (_that) {
case _SuperNamed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuperNamed value)?  $default,){
final _that = this;
switch (_that) {
case _SuperNamed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? tag,  List<int> more)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuperNamed() when $default != null:
return $default(_that.id,_that.tag,_that.more);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? tag,  List<int> more)  $default,) {final _that = this;
switch (_that) {
case _SuperNamed():
return $default(_that.id,_that.tag,_that.more);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? tag,  List<int> more)?  $default,) {final _that = this;
switch (_that) {
case _SuperNamed() when $default != null:
return $default(_that.id,_that.tag,_that.more);case _:
  return null;

}
}

}

/// @nodoc


class _SuperNamed extends SuperNamed {
  const _SuperNamed({required super.id,  String? tag,  List<int> more = const <int>[]}): _more = more,super._(tag: tag);
  

 final  List<int> _more;
@override@JsonKey() List<int> get more {
  if (_more is EqualUnmodifiableListView) return _more;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_more);
}


/// Create a copy of SuperNamed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuperNamedCopyWith<_SuperNamed> get copyWith => __$SuperNamedCopyWithImpl<_SuperNamed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuperNamed&&(identical(other.id, id) || other.id == id)&&(identical(other.tag, tag) || other.tag == tag)&&const DeepCollectionEquality().equals(other.more, _more));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,tag,const DeepCollectionEquality().hash(_more));
}

@override
String toString() {
    return 'SuperNamed(id: $id, tag: $tag, more: $more)';
}


}

/// @nodoc
abstract mixin class _$SuperNamedCopyWith<$Res> implements $SuperNamedCopyWith<$Res> {
  factory _$SuperNamedCopyWith(_SuperNamed value, $Res Function(_SuperNamed) _then) = __$SuperNamedCopyWithImpl;
@override @useResult
$Res call({
 int id, String? tag, List<int> more
});




}
/// @nodoc
class __$SuperNamedCopyWithImpl<$Res>
    implements _$SuperNamedCopyWith<$Res> {
  __$SuperNamedCopyWithImpl(this._self, this._then);

  final _SuperNamed _self;
  final $Res Function(_SuperNamed) _then;

/// Create a copy of SuperNamed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tag = freezed,Object? more = null,}) {
  return _then(_SuperNamed(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,more: null == more ? _self._more : more // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

/// @nodoc
mixin _$SuperPositional {

 String get name;
/// Create a copy of SuperPositional
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuperPositionalCopyWith<SuperPositional> get copyWith => _$SuperPositionalCopyWithImpl<SuperPositional>(this as SuperPositional, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SuperPositional;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuperPositional&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as SuperPositional;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as SuperPositional;
  return 'SuperPositional(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SuperPositionalCopyWith<$Res>  {
  factory $SuperPositionalCopyWith(SuperPositional value, $Res Function(SuperPositional) _then) = _$SuperPositionalCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$SuperPositionalCopyWithImpl<$Res>
    implements $SuperPositionalCopyWith<$Res> {
  _$SuperPositionalCopyWithImpl(this._self, this._then);

  final SuperPositional _self;
  final $Res Function(SuperPositional) _then;

/// Create a copy of SuperPositional
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(SuperPositional(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SuperPositional].
extension SuperPositionalPatterns on SuperPositional {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuperPositional value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuperPositional() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuperPositional value)  $default,){
final _that = this;
switch (_that) {
case _SuperPositional():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuperPositional value)?  $default,){
final _that = this;
switch (_that) {
case _SuperPositional() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuperPositional() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _SuperPositional():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _SuperPositional() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _SuperPositional extends SuperPositional {
  const _SuperPositional( int id, this.name): super._(id);
  

@override final  String name;

/// Create a copy of SuperPositional
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuperPositionalCopyWith<_SuperPositional> get copyWith => __$SuperPositionalCopyWithImpl<_SuperPositional>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuperPositional&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'SuperPositional(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SuperPositionalCopyWith<$Res> implements $SuperPositionalCopyWith<$Res> {
  factory _$SuperPositionalCopyWith(_SuperPositional value, $Res Function(_SuperPositional) _then) = __$SuperPositionalCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$SuperPositionalCopyWithImpl<$Res>
    implements _$SuperPositionalCopyWith<$Res> {
  __$SuperPositionalCopyWithImpl(this._self, this._then);

  final _SuperPositional _self;
  final $Res Function(_SuperPositional) _then;

/// Create a copy of SuperPositional
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_SuperPositional(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Ejected {

 int get x;
/// Create a copy of Ejected
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjectedCopyWith<Ejected> get copyWith => _$EjectedCopyWithImpl<Ejected>(this as Ejected, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Ejected;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ejected&&(identical(other.x, _this.x) || other.x == _this.x));
}


@override
int get hashCode {
  final _this = this as Ejected;
  return Object.hash(runtimeType,_this.x);
}

@override
String toString() {
  final _this = this as Ejected;
  return 'Ejected(x: ${_this.x})';
}


}

/// @nodoc
abstract mixin class $EjectedCopyWith<$Res>  {
  factory $EjectedCopyWith(Ejected value, $Res Function(Ejected) _then) = _$EjectedCopyWithImpl;
@useResult
$Res call({
 int x
});




}
/// @nodoc
class _$EjectedCopyWithImpl<$Res>
    implements $EjectedCopyWith<$Res> {
  _$EjectedCopyWithImpl(this._self, this._then);

  final Ejected _self;
  final $Res Function(Ejected) _then;

/// Create a copy of Ejected
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,}) {
  return _then(_self.copyWith(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Ejected].
extension EjectedPatterns on Ejected {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EjectedA value)?  a,TResult Function( EjectedB value)?  b,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EjectedA() when a != null:
return a(_that);case EjectedB() when b != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EjectedA value)  a,required TResult Function( EjectedB value)  b,}){
final _that = this;
switch (_that) {
case EjectedA():
return a(_that);case EjectedB():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EjectedA value)?  a,TResult? Function( EjectedB value)?  b,}){
final _that = this;
switch (_that) {
case EjectedA() when a != null:
return a(_that);case EjectedB() when b != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int x)?  a,TResult Function( int x,  String y)?  b,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EjectedA() when a != null:
return a(_that.x);case EjectedB() when b != null:
return b(_that.x,_that.y);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int x)  a,required TResult Function( int x,  String y)  b,}) {final _that = this;
switch (_that) {
case EjectedA():
return a(_that.x);case EjectedB():
return b(_that.x,_that.y);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int x)?  a,TResult? Function( int x,  String y)?  b,}) {final _that = this;
switch (_that) {
case EjectedA() when a != null:
return a(_that.x);case EjectedB() when b != null:
return b(_that.x,_that.y);case _:
  return null;

}
}

}

/// @nodoc


class EjectedA implements Ejected {
  const EjectedA(this.x);
  

@override final  int x;

/// Create a copy of Ejected
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjectedACopyWith<EjectedA> get copyWith => _$EjectedACopyWithImpl<EjectedA>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EjectedA&&(identical(other.x, x) || other.x == x));
}


@override
int get hashCode {
    return Object.hash(runtimeType,x);
}

@override
String toString() {
    return 'Ejected.a(x: $x)';
}


}

/// @nodoc
abstract mixin class $EjectedACopyWith<$Res> implements $EjectedCopyWith<$Res> {
  factory $EjectedACopyWith(EjectedA value, $Res Function(EjectedA) _then) = _$EjectedACopyWithImpl;
@override @useResult
$Res call({
 int x
});




}
/// @nodoc
class _$EjectedACopyWithImpl<$Res>
    implements $EjectedACopyWith<$Res> {
  _$EjectedACopyWithImpl(this._self, this._then);

  final EjectedA _self;
  final $Res Function(EjectedA) _then;

/// Create a copy of Ejected
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,}) {
  return _then(EjectedA(
null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EjectedB {


/// Create a copy of EjectedB
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjectedBCopyWith<EjectedB> get copyWith => _$EjectedBCopyWithImpl<EjectedB>(this as EjectedB, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EjectedB;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EjectedB&&(identical(other.x, _this.x) || other.x == _this.x)&&(identical(other.y, _this.y) || other.y == _this.y));
}


@override
int get hashCode {
  final _this = this as EjectedB;
  return Object.hash(runtimeType,_this.x,_this.y);
}

@override
String toString() {
  final _this = this as EjectedB;
  return 'EjectedB(x: ${_this.x}, y: ${_this.y})';
}


}

/// @nodoc
abstract mixin class $EjectedBCopyWith<$Res> implements $EjectedCopyWith<$Res> {
  factory $EjectedBCopyWith(EjectedB value, $Res Function(EjectedB) _then) = _$EjectedBCopyWithImpl;
@useResult
$Res call({
 int x, String y
});




}
/// @nodoc
class _$EjectedBCopyWithImpl<$Res>
    implements $EjectedBCopyWith<$Res> {
  _$EjectedBCopyWithImpl(this._self, this._then);

  final EjectedB _self;
  final $Res Function(EjectedB) _then;

/// Create a copy of EjectedB
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,Object? y = null,}) {
  return _then(EjectedB(
null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EjectedB].
extension EjectedBPatterns on EjectedB {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

/// @nodoc
mixin _$Base<T> {

 T get value; Plain get plain;
/// Create a copy of Base
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseCopyWith<T, Base<T>> get copyWith => _$BaseCopyWithImpl<T, Base<T>>(this as Base<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Base<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Base<T>&&const DeepCollectionEquality().equals(other.value, _this.value)&&(identical(other.plain, _this.plain) || other.plain == _this.plain));
}


@override
int get hashCode {
  final _this = this as Base<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.value),_this.plain);
}

@override
String toString() {
  final _this = this as Base<T>;
  return 'Base<$T>(value: ${_this.value}, plain: ${_this.plain})';
}


}

/// @nodoc
abstract mixin class $BaseCopyWith<T,$Res>  {
  factory $BaseCopyWith(Base<T> value, $Res Function(Base<T>) _then) = _$BaseCopyWithImpl;
@useResult
$Res call({
 T value, Plain plain
});


$PlainCopyWith<$Res> get plain;

}
/// @nodoc
class _$BaseCopyWithImpl<T,$Res>
    implements $BaseCopyWith<T, $Res> {
  _$BaseCopyWithImpl(this._self, this._then);

  final Base<T> _self;
  final $Res Function(Base<T>) _then;

/// Create a copy of Base
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? plain = null,}) {
  return _then(Base(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,null == plain ? _self.plain : plain // ignore: cast_nullable_to_non_nullable
as Plain,
  ));
}
/// Create a copy of Base
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlainCopyWith<$Res> get plain {
  
  return $PlainCopyWith<$Res>(_self.plain, (value) {
    return _then(_self.copyWith(plain: value));
  });
}
}


/// Adds pattern-matching-related methods to [Base].
extension BasePatterns<T> on Base<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Base<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Base() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Base<T> value)  $default,){
final _that = this;
switch (_that) {
case _Base():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Base<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Base() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T value,  Plain plain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Base() when $default != null:
return $default(_that.value,_that.plain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T value,  Plain plain)  $default,) {final _that = this;
switch (_that) {
case _Base():
return $default(_that.value,_that.plain);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T value,  Plain plain)?  $default,) {final _that = this;
switch (_that) {
case _Base() when $default != null:
return $default(_that.value,_that.plain);case _:
  return null;

}
}

}

/// @nodoc


class _Base<T> extends Base<T> {
  const _Base(this.value, this.plain): super._();
  

@override final  T value;
@override final  Plain plain;

/// Create a copy of Base
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BaseCopyWith<T, _Base<T>> get copyWith => __$BaseCopyWithImpl<T, _Base<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Base<T>&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.plain, plain) || other.plain == plain));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value),plain);
}

@override
String toString() {
    return 'Base<$T>(value: $value, plain: $plain)';
}


}

/// @nodoc
abstract mixin class _$BaseCopyWith<T,$Res> implements $BaseCopyWith<T, $Res> {
  factory _$BaseCopyWith(_Base<T> value, $Res Function(_Base<T>) _then) = __$BaseCopyWithImpl;
@override @useResult
$Res call({
 T value, Plain plain
});


@override $PlainCopyWith<$Res> get plain;

}
/// @nodoc
class __$BaseCopyWithImpl<T,$Res>
    implements _$BaseCopyWith<T, $Res> {
  __$BaseCopyWithImpl(this._self, this._then);

  final _Base<T> _self;
  final $Res Function(_Base<T>) _then;

/// Create a copy of Base
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? plain = null,}) {
  return _then(_Base<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,null == plain ? _self.plain : plain // ignore: cast_nullable_to_non_nullable
as Plain,
  ));
}

/// Create a copy of Base
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlainCopyWith<$Res> get plain {
  
  return $PlainCopyWith<$Res>(_self.plain, (value) {
    return _then(_self.copyWith(plain: value));
  });
}
}

/// @nodoc
mixin _$Child {


/// Create a copy of Child
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildCopyWith<Child> get copyWith => _$ChildCopyWithImpl<Child>(this as Child, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Child;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Child&&(identical(other.plain, _this.plain) || other.plain == _this.plain)&&(identical(other.other, _this.other) || other.other == _this.other));
}


@override
int get hashCode {
  final _this = this as Child;
  return Object.hash(runtimeType,_this.plain,_this.other);
}

@override
String toString() {
  final _this = this as Child;
  return 'Child(plain: ${_this.plain}, other: ${_this.other})';
}


}

/// @nodoc
abstract mixin class $ChildCopyWith<$Res>  {
  factory $ChildCopyWith(Child value, $Res Function(Child) _then) = _$ChildCopyWithImpl;
@useResult
$Res call({
 Plain plain, Mixed? other
});


$PlainCopyWith<$Res> get plain;$MixedCopyWith<$Res>? get other;

}
/// @nodoc
class _$ChildCopyWithImpl<$Res>
    implements $ChildCopyWith<$Res> {
  _$ChildCopyWithImpl(this._self, this._then);

  final Child _self;
  final $Res Function(Child) _then;

/// Create a copy of Child
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plain = null,Object? other = freezed,}) {
  return _then(Child(
plain: null == plain ? _self.plain : plain // ignore: cast_nullable_to_non_nullable
as Plain,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as Mixed?,
  ));
}
/// Create a copy of Child
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlainCopyWith<$Res> get plain {
  
  return $PlainCopyWith<$Res>(_self.plain, (value) {
    return _then(_self.copyWith(plain: value));
  });
}/// Create a copy of Child
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MixedCopyWith<$Res>? get other {
    if (_self.other == null) {
    return null;
  }

  return $MixedCopyWith<$Res>(_self.other!, (value) {
    return _then(_self.copyWith(other: value));
  });
}
}


/// Adds pattern-matching-related methods to [Child].
extension ChildPatterns on Child {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

/// @nodoc
mixin _$Dog {


/// Create a copy of Dog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DogCopyWith<Dog> get copyWith => _$DogCopyWithImpl<Dog>(this as Dog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Dog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Dog&&super == other&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as Dog;
  return Object.hash(runtimeType,super.hashCode,_this.name);
}

@override
String toString() {
  final _this = this as Dog;
  return 'Dog(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $DogCopyWith<$Res>  {
  factory $DogCopyWith(Dog value, $Res Function(Dog) _then) = _$DogCopyWithImpl;
@useResult
$Res call({
 String? name
});




}
/// @nodoc
class _$DogCopyWithImpl<$Res>
    implements $DogCopyWith<$Res> {
  _$DogCopyWithImpl(this._self, this._then);

  final Dog _self;
  final $Res Function(Dog) _then;

/// Create a copy of Dog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,}) {
  return _then(Dog(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Dog].
extension DogPatterns on Dog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

/// @nodoc
mixin _$Cat {

 String? get name; int? get legs;
/// Create a copy of Cat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatCopyWith<Cat> get copyWith => _$CatCopyWithImpl<Cat>(this as Cat, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Cat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cat&&super == other&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.legs, _this.legs) || other.legs == _this.legs));
}


@override
int get hashCode {
  final _this = this as Cat;
  return Object.hash(runtimeType,super.hashCode,_this.name,_this.legs);
}

@override
String toString() {
  final _this = this as Cat;
  return 'Cat(name: ${_this.name}, legs: ${_this.legs})';
}


}

/// @nodoc
abstract mixin class $CatCopyWith<$Res>  {
  factory $CatCopyWith(Cat value, $Res Function(Cat) _then) = _$CatCopyWithImpl;
@useResult
$Res call({
 String? name, int legs
});




}
/// @nodoc
class _$CatCopyWithImpl<$Res>
    implements $CatCopyWith<$Res> {
  _$CatCopyWithImpl(this._self, this._then);

  final Cat _self;
  final $Res Function(Cat) _then;

/// Create a copy of Cat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? legs = null,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,legs: null == legs ? _self.legs! : legs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Cat].
extension CatPatterns on Cat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HouseCat value)?  house,TResult Function( WildCat value)?  wild,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HouseCat() when house != null:
return house(_that);case WildCat() when wild != null:
return wild(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HouseCat value)  house,required TResult Function( WildCat value)  wild,}){
final _that = this;
switch (_that) {
case HouseCat():
return house(_that);case WildCat():
return wild(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HouseCat value)?  house,TResult? Function( WildCat value)?  wild,}){
final _that = this;
switch (_that) {
case HouseCat() when house != null:
return house(_that);case WildCat() when wild != null:
return wild(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? name,  int legs)?  house,TResult Function( int? legs,  String? name)?  wild,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HouseCat() when house != null:
return house(_that.name,_that.legs);case WildCat() when wild != null:
return wild(_that.legs,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? name,  int legs)  house,required TResult Function( int? legs,  String? name)  wild,}) {final _that = this;
switch (_that) {
case HouseCat():
return house(_that.name,_that.legs);case WildCat():
return wild(_that.legs,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? name,  int legs)?  house,TResult? Function( int? legs,  String? name)?  wild,}) {final _that = this;
switch (_that) {
case HouseCat() when house != null:
return house(_that.name,_that.legs);case WildCat() when wild != null:
return wild(_that.legs,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class HouseCat extends Cat {
  const HouseCat({this.name, this.legs = 4}): super._(legs: legs);
  

@override final  String? name;
@override@JsonKey() final  int legs;

/// Create a copy of Cat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HouseCatCopyWith<HouseCat> get copyWith => _$HouseCatCopyWithImpl<HouseCat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HouseCat&&super == other&&(identical(other.name, name) || other.name == name)&&(identical(other.legs, legs) || other.legs == legs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,super.hashCode,name,legs);
}

@override
String toString() {
    return 'Cat.house(name: $name, legs: $legs)';
}


}

/// @nodoc
abstract mixin class $HouseCatCopyWith<$Res> implements $CatCopyWith<$Res> {
  factory $HouseCatCopyWith(HouseCat value, $Res Function(HouseCat) _then) = _$HouseCatCopyWithImpl;
@override @useResult
$Res call({
 String? name, int legs
});




}
/// @nodoc
class _$HouseCatCopyWithImpl<$Res>
    implements $HouseCatCopyWith<$Res> {
  _$HouseCatCopyWithImpl(this._self, this._then);

  final HouseCat _self;
  final $Res Function(HouseCat) _then;

/// Create a copy of Cat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? legs = null,}) {
  return _then(HouseCat(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,legs: null == legs ? _self.legs : legs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WildCat extends Cat {
  const WildCat({this.legs, this.name}): super._(legs: legs);
  

@override final  int? legs;
@override final  String? name;

/// Create a copy of Cat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WildCatCopyWith<WildCat> get copyWith => _$WildCatCopyWithImpl<WildCat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WildCat&&super == other&&(identical(other.legs, legs) || other.legs == legs)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,super.hashCode,legs,name);
}

@override
String toString() {
    return 'Cat.wild(legs: $legs, name: $name)';
}


}

/// @nodoc
abstract mixin class $WildCatCopyWith<$Res> implements $CatCopyWith<$Res> {
  factory $WildCatCopyWith(WildCat value, $Res Function(WildCat) _then) = _$WildCatCopyWithImpl;
@override @useResult
$Res call({
 int? legs, String? name
});




}
/// @nodoc
class _$WildCatCopyWithImpl<$Res>
    implements $WildCatCopyWith<$Res> {
  _$WildCatCopyWithImpl(this._self, this._then);

  final WildCat _self;
  final $Res Function(WildCat) _then;

/// Create a copy of Cat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? legs = freezed,Object? name = freezed,}) {
  return _then(WildCat(
legs: freezed == legs ? _self.legs : legs // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$Untyped {


/// Create a copy of Untyped
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UntypedCopyWith<Untyped> get copyWith => _$UntypedCopyWithImpl<Untyped>(this as Untyped, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Untyped;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Untyped&&const DeepCollectionEquality().equals(other.a, _this.a)&&(identical(other.b, _this.b) || other.b == _this.b)&&(identical(other.f, _this.f) || other.f == _this.f)&&(identical(other.g, _this.g) || other.g == _this.g));
}


@override
int get hashCode {
  final _this = this as Untyped;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.a),_this.b,_this.f,_this.g);
}

@override
String toString() {
  final _this = this as Untyped;
  return 'Untyped(a: ${_this.a}, b: ${_this.b}, f: ${_this.f}, g: ${_this.g})';
}


}

/// @nodoc
abstract mixin class $UntypedCopyWith<$Res>  {
  factory $UntypedCopyWith(Untyped value, $Res Function(Untyped) _then) = _$UntypedCopyWithImpl;
@useResult
$Res call({
 dynamic a, int b, void Function(int, {String? s}) f, (int, {String s,})? g
});




}
/// @nodoc
class _$UntypedCopyWithImpl<$Res>
    implements $UntypedCopyWith<$Res> {
  _$UntypedCopyWithImpl(this._self, this._then);

  final Untyped _self;
  final $Res Function(Untyped) _then;

/// Create a copy of Untyped
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = freezed,Object? b = null,Object? f = null,Object? g = freezed,}) {
  return _then(Untyped(
a: freezed == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as dynamic,b: null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,f: null == f ? _self.f : f // ignore: cast_nullable_to_non_nullable
as void Function(int, {String? s}),g: freezed == g ? _self.g : g // ignore: cast_nullable_to_non_nullable
as (int, {String s,})?,
  ));
}

}


/// Adds pattern-matching-related methods to [Untyped].
extension UntypedPatterns on Untyped {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

// dart format on
