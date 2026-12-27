// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'releases.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Widening {

 Object? get a; num get b; int? get c; num get d; List<int>? get e;
/// Create a copy of Widening
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WideningCopyWith<Widening> get copyWith => _$WideningCopyWithImpl<Widening>(this as Widening, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Widening;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Widening&&const DeepCollectionEquality().equals(other.a, _this.a)&&(identical(other.b, _this.b) || other.b == _this.b)&&(identical(other.c, _this.c) || other.c == _this.c)&&(identical(other.d, _this.d) || other.d == _this.d)&&const DeepCollectionEquality().equals(other.e, _this.e));
}


@override
int get hashCode {
  final _this = this as Widening;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.a),_this.b,_this.c,_this.d,const DeepCollectionEquality().hash(_this.e));
}

@override
String toString() {
  final _this = this as Widening;
  return 'Widening(a: ${_this.a}, b: ${_this.b}, c: ${_this.c}, d: ${_this.d}, e: ${_this.e})';
}


}

/// @nodoc
abstract mixin class $WideningCopyWith<$Res>  {
  factory $WideningCopyWith(Widening value, $Res Function(Widening) _then) = _$WideningCopyWithImpl;
@useResult
$Res call({
 int c, List<int> e
});




}
/// @nodoc
class _$WideningCopyWithImpl<$Res>
    implements $WideningCopyWith<$Res> {
  _$WideningCopyWithImpl(this._self, this._then);

  final Widening _self;
  final $Res Function(Widening) _then;

/// Create a copy of Widening
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? c = null,Object? e = null,}) {
  return _then(_self.copyWith(
c: null == c ? _self.c! : c // ignore: cast_nullable_to_non_nullable
as int,e: null == e ? _self.e! : e // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [Widening].
extension WideningPatterns on Widening {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WideningFirst value)?  first,TResult Function( WideningSecond value)?  second,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WideningFirst() when first != null:
return first(_that);case WideningSecond() when second != null:
return second(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WideningFirst value)  first,required TResult Function( WideningSecond value)  second,}){
final _that = this;
switch (_that) {
case WideningFirst():
return first(_that);case WideningSecond():
return second(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WideningFirst value)?  first,TResult? Function( WideningSecond value)?  second,}){
final _that = this;
switch (_that) {
case WideningFirst() when first != null:
return first(_that);case WideningSecond() when second != null:
return second(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Object? a,  int b,  int c,  int d,  List<int> e)?  first,TResult Function( int a,  num b,  int? c,  double d,  List<int>? e)?  second,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WideningFirst() when first != null:
return first(_that.a,_that.b,_that.c,_that.d,_that.e);case WideningSecond() when second != null:
return second(_that.a,_that.b,_that.c,_that.d,_that.e);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Object? a,  int b,  int c,  int d,  List<int> e)  first,required TResult Function( int a,  num b,  int? c,  double d,  List<int>? e)  second,}) {final _that = this;
switch (_that) {
case WideningFirst():
return first(_that.a,_that.b,_that.c,_that.d,_that.e);case WideningSecond():
return second(_that.a,_that.b,_that.c,_that.d,_that.e);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Object? a,  int b,  int c,  int d,  List<int> e)?  first,TResult? Function( int a,  num b,  int? c,  double d,  List<int>? e)?  second,}) {final _that = this;
switch (_that) {
case WideningFirst() when first != null:
return first(_that.a,_that.b,_that.c,_that.d,_that.e);case WideningSecond() when second != null:
return second(_that.a,_that.b,_that.c,_that.d,_that.e);case _:
  return null;

}
}

}

/// @nodoc


class WideningFirst implements Widening {
  const WideningFirst(this.a, this.b, this.c, this.d,  List<int> e): _e = e;
  

@override final  Object? a;
@override final  int b;
@override final  int c;
@override final  int d;
 final  List<int> _e;
@override List<int> get e {
  if (_e is EqualUnmodifiableListView) return _e;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_e);
}


/// Create a copy of Widening
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WideningFirstCopyWith<WideningFirst> get copyWith => _$WideningFirstCopyWithImpl<WideningFirst>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WideningFirst&&const DeepCollectionEquality().equals(other.a, a)&&(identical(other.b, b) || other.b == b)&&(identical(other.c, c) || other.c == c)&&(identical(other.d, d) || other.d == d)&&const DeepCollectionEquality().equals(other.e, _e));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(a),b,c,d,const DeepCollectionEquality().hash(_e));
}

@override
String toString() {
    return 'Widening.first(a: $a, b: $b, c: $c, d: $d, e: $e)';
}


}

/// @nodoc
abstract mixin class $WideningFirstCopyWith<$Res> implements $WideningCopyWith<$Res> {
  factory $WideningFirstCopyWith(WideningFirst value, $Res Function(WideningFirst) _then) = _$WideningFirstCopyWithImpl;
@override @useResult
$Res call({
 Object? a, int b, int c, int d, List<int> e
});




}
/// @nodoc
class _$WideningFirstCopyWithImpl<$Res>
    implements $WideningFirstCopyWith<$Res> {
  _$WideningFirstCopyWithImpl(this._self, this._then);

  final WideningFirst _self;
  final $Res Function(WideningFirst) _then;

/// Create a copy of Widening
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = freezed,Object? b = null,Object? c = null,Object? d = null,Object? e = null,}) {
  return _then(WideningFirst(
freezed == a ? _self.a : a ,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,null == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as int,null == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as int,null == e ? _self._e : e // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

/// @nodoc


class WideningSecond implements Widening {
  const WideningSecond(this.a, this.b, this.c, this.d,  List<int>? e): _e = e;
  

@override final  int a;
@override final  num b;
@override final  int? c;
@override final  double d;
 final  List<int>? _e;
@override List<int>? get e {
  final value = _e;
  if (value == null) return null;
  if (_e is EqualUnmodifiableListView) return _e;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Widening
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WideningSecondCopyWith<WideningSecond> get copyWith => _$WideningSecondCopyWithImpl<WideningSecond>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WideningSecond&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b)&&(identical(other.c, c) || other.c == c)&&(identical(other.d, d) || other.d == d)&&const DeepCollectionEquality().equals(other.e, _e));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b,c,d,const DeepCollectionEquality().hash(_e));
}

@override
String toString() {
    return 'Widening.second(a: $a, b: $b, c: $c, d: $d, e: $e)';
}


}

/// @nodoc
abstract mixin class $WideningSecondCopyWith<$Res> implements $WideningCopyWith<$Res> {
  factory $WideningSecondCopyWith(WideningSecond value, $Res Function(WideningSecond) _then) = _$WideningSecondCopyWithImpl;
@override @useResult
$Res call({
 int a, num b, int? c, double d, List<int>? e
});




}
/// @nodoc
class _$WideningSecondCopyWithImpl<$Res>
    implements $WideningSecondCopyWith<$Res> {
  _$WideningSecondCopyWithImpl(this._self, this._then);

  final WideningSecond _self;
  final $Res Function(WideningSecond) _then;

/// Create a copy of Widening
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = null,Object? c = freezed,Object? d = null,Object? e = freezed,}) {
  return _then(WideningSecond(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as num,freezed == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as int?,null == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as double,freezed == e ? _self._e : e // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}


}

/// @nodoc
mixin _$Narrowing {

 Object? get a; int? get b; num get c; Leaf? get d; Leaf? get e;
/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NarrowingCopyWith<Narrowing> get copyWith => _$NarrowingCopyWithImpl<Narrowing>(this as Narrowing, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Narrowing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Narrowing&&const DeepCollectionEquality().equals(other.a, _this.a)&&(identical(other.b, _this.b) || other.b == _this.b)&&(identical(other.c, _this.c) || other.c == _this.c)&&(identical(other.d, _this.d) || other.d == _this.d)&&(identical(other.e, _this.e) || other.e == _this.e));
}


@override
int get hashCode {
  final _this = this as Narrowing;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.a),_this.b,_this.c,_this.d,_this.e);
}

@override
String toString() {
  final _this = this as Narrowing;
  return 'Narrowing(a: ${_this.a}, b: ${_this.b}, c: ${_this.c}, d: ${_this.d}, e: ${_this.e})';
}


}

/// @nodoc
abstract mixin class $NarrowingCopyWith<$Res>  {
  factory $NarrowingCopyWith(Narrowing value, $Res Function(Narrowing) _then) = _$NarrowingCopyWithImpl;
@useResult
$Res call({
 int b, Leaf d, Leaf e
});


$LeafCopyWith<$Res>? get d;$LeafCopyWith<$Res>? get e;

}
/// @nodoc
class _$NarrowingCopyWithImpl<$Res>
    implements $NarrowingCopyWith<$Res> {
  _$NarrowingCopyWithImpl(this._self, this._then);

  final Narrowing _self;
  final $Res Function(Narrowing) _then;

/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? b = null,Object? d = null,Object? e = null,}) {
  return _then(_self.copyWith(
b: null == b ? _self.b! : b // ignore: cast_nullable_to_non_nullable
as int,d: null == d ? _self.d! : d // ignore: cast_nullable_to_non_nullable
as Leaf,e: null == e ? _self.e! : e // ignore: cast_nullable_to_non_nullable
as Leaf,
  ));
}
/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get d {
    if (_self.d == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.d!, (value) {
    return _then(_self.copyWith(d: value));
  });
}/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get e {
    if (_self.e == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.e!, (value) {
    return _then(_self.copyWith(e: value));
  });
}
}


/// Adds pattern-matching-related methods to [Narrowing].
extension NarrowingPatterns on Narrowing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NarrowingFirst value)?  first,TResult Function( NarrowingSecond value)?  second,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NarrowingFirst() when first != null:
return first(_that);case NarrowingSecond() when second != null:
return second(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NarrowingFirst value)  first,required TResult Function( NarrowingSecond value)  second,}){
final _that = this;
switch (_that) {
case NarrowingFirst():
return first(_that);case NarrowingSecond():
return second(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NarrowingFirst value)?  first,TResult? Function( NarrowingSecond value)?  second,}){
final _that = this;
switch (_that) {
case NarrowingFirst() when first != null:
return first(_that);case NarrowingSecond() when second != null:
return second(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int a,  int? b,  num c,  Leaf? d,  Leaf e)?  first,TResult Function( Object? a,  int b,  int c,  Leaf d,  Leaf? e)?  second,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NarrowingFirst() when first != null:
return first(_that.a,_that.b,_that.c,_that.d,_that.e);case NarrowingSecond() when second != null:
return second(_that.a,_that.b,_that.c,_that.d,_that.e);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int a,  int? b,  num c,  Leaf? d,  Leaf e)  first,required TResult Function( Object? a,  int b,  int c,  Leaf d,  Leaf? e)  second,}) {final _that = this;
switch (_that) {
case NarrowingFirst():
return first(_that.a,_that.b,_that.c,_that.d,_that.e);case NarrowingSecond():
return second(_that.a,_that.b,_that.c,_that.d,_that.e);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int a,  int? b,  num c,  Leaf? d,  Leaf e)?  first,TResult? Function( Object? a,  int b,  int c,  Leaf d,  Leaf? e)?  second,}) {final _that = this;
switch (_that) {
case NarrowingFirst() when first != null:
return first(_that.a,_that.b,_that.c,_that.d,_that.e);case NarrowingSecond() when second != null:
return second(_that.a,_that.b,_that.c,_that.d,_that.e);case _:
  return null;

}
}

}

/// @nodoc


class NarrowingFirst implements Narrowing {
  const NarrowingFirst(this.a, this.b, this.c, {this.d, required this.e});
  

@override final  int a;
@override final  int? b;
@override final  num c;
@override final  Leaf? d;
@override final  Leaf e;

/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NarrowingFirstCopyWith<NarrowingFirst> get copyWith => _$NarrowingFirstCopyWithImpl<NarrowingFirst>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NarrowingFirst&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b)&&(identical(other.c, c) || other.c == c)&&(identical(other.d, d) || other.d == d)&&(identical(other.e, e) || other.e == e));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b,c,d,e);
}

@override
String toString() {
    return 'Narrowing.first(a: $a, b: $b, c: $c, d: $d, e: $e)';
}


}

/// @nodoc
abstract mixin class $NarrowingFirstCopyWith<$Res> implements $NarrowingCopyWith<$Res> {
  factory $NarrowingFirstCopyWith(NarrowingFirst value, $Res Function(NarrowingFirst) _then) = _$NarrowingFirstCopyWithImpl;
@override @useResult
$Res call({
 int a, int? b, num c, Leaf? d, Leaf e
});


@override $LeafCopyWith<$Res>? get d;@override $LeafCopyWith<$Res> get e;

}
/// @nodoc
class _$NarrowingFirstCopyWithImpl<$Res>
    implements $NarrowingFirstCopyWith<$Res> {
  _$NarrowingFirstCopyWithImpl(this._self, this._then);

  final NarrowingFirst _self;
  final $Res Function(NarrowingFirst) _then;

/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = freezed,Object? c = null,Object? d = freezed,Object? e = null,}) {
  return _then(NarrowingFirst(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int?,null == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as num,d: freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as Leaf?,e: null == e ? _self.e : e // ignore: cast_nullable_to_non_nullable
as Leaf,
  ));
}

/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get d {
    if (_self.d == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.d!, (value) {
    return _then(_self.copyWith(d: value));
  });
}/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get e {
  
  return $LeafCopyWith<$Res>(_self.e, (value) {
    return _then(_self.copyWith(e: value));
  });
}
}

/// @nodoc


class NarrowingSecond implements Narrowing {
  const NarrowingSecond(this.a, this.b, this.c, {required this.d, this.e});
  

@override final  Object? a;
@override final  int b;
@override final  int c;
@override final  Leaf d;
@override final  Leaf? e;

/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NarrowingSecondCopyWith<NarrowingSecond> get copyWith => _$NarrowingSecondCopyWithImpl<NarrowingSecond>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NarrowingSecond&&const DeepCollectionEquality().equals(other.a, a)&&(identical(other.b, b) || other.b == b)&&(identical(other.c, c) || other.c == c)&&(identical(other.d, d) || other.d == d)&&(identical(other.e, e) || other.e == e));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(a),b,c,d,e);
}

@override
String toString() {
    return 'Narrowing.second(a: $a, b: $b, c: $c, d: $d, e: $e)';
}


}

/// @nodoc
abstract mixin class $NarrowingSecondCopyWith<$Res> implements $NarrowingCopyWith<$Res> {
  factory $NarrowingSecondCopyWith(NarrowingSecond value, $Res Function(NarrowingSecond) _then) = _$NarrowingSecondCopyWithImpl;
@override @useResult
$Res call({
 Object? a, int b, int c, Leaf d, Leaf? e
});


@override $LeafCopyWith<$Res> get d;@override $LeafCopyWith<$Res>? get e;

}
/// @nodoc
class _$NarrowingSecondCopyWithImpl<$Res>
    implements $NarrowingSecondCopyWith<$Res> {
  _$NarrowingSecondCopyWithImpl(this._self, this._then);

  final NarrowingSecond _self;
  final $Res Function(NarrowingSecond) _then;

/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = freezed,Object? b = null,Object? c = null,Object? d = null,Object? e = freezed,}) {
  return _then(NarrowingSecond(
freezed == a ? _self.a : a ,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,null == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as int,d: null == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as Leaf,e: freezed == e ? _self.e : e // ignore: cast_nullable_to_non_nullable
as Leaf?,
  ));
}

/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get d {
  
  return $LeafCopyWith<$Res>(_self.d, (value) {
    return _then(_self.copyWith(d: value));
  });
}/// Create a copy of Narrowing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get e {
    if (_self.e == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.e!, (value) {
    return _then(_self.copyWith(e: value));
  });
}
}

/// @nodoc
mixin _$Returning {

 num get a; int? get b;
/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturningCopyWith<Returning> get copyWith => _$ReturningCopyWithImpl<Returning>(this as Returning, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Returning;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Returning&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.b, _this.b) || other.b == _this.b));
}


@override
int get hashCode {
  final _this = this as Returning;
  return Object.hash(runtimeType,_this.a,_this.b);
}

@override
String toString() {
  final _this = this as Returning;
  return 'Returning(a: ${_this.a}, b: ${_this.b})';
}


}

/// @nodoc
abstract mixin class $ReturningCopyWith<$Res>  {
  factory $ReturningCopyWith(Returning value, $Res Function(Returning) _then) = _$ReturningCopyWithImpl;
@useResult
$Res call({
 int b
});




}
/// @nodoc
class _$ReturningCopyWithImpl<$Res>
    implements $ReturningCopyWith<$Res> {
  _$ReturningCopyWithImpl(this._self, this._then);

  final Returning _self;
  final $Res Function(Returning) _then;

/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? b = null,}) {
  return _then(_self.copyWith(
b: null == b ? _self.b! : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Returning].
extension ReturningPatterns on Returning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReturningFirst value)?  first,TResult Function( ReturningSecond value)?  second,TResult Function( ReturningThird value)?  third,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReturningFirst() when first != null:
return first(_that);case ReturningSecond() when second != null:
return second(_that);case ReturningThird() when third != null:
return third(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReturningFirst value)  first,required TResult Function( ReturningSecond value)  second,required TResult Function( ReturningThird value)  third,}){
final _that = this;
switch (_that) {
case ReturningFirst():
return first(_that);case ReturningSecond():
return second(_that);case ReturningThird():
return third(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReturningFirst value)?  first,TResult? Function( ReturningSecond value)?  second,TResult? Function( ReturningThird value)?  third,}){
final _that = this;
switch (_that) {
case ReturningFirst() when first != null:
return first(_that);case ReturningSecond() when second != null:
return second(_that);case ReturningThird() when third != null:
return third(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int a,  int? b)?  first,TResult Function( num a,  int b)?  second,TResult Function( int a,  int? b)?  third,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReturningFirst() when first != null:
return first(_that.a,_that.b);case ReturningSecond() when second != null:
return second(_that.a,_that.b);case ReturningThird() when third != null:
return third(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int a,  int? b)  first,required TResult Function( num a,  int b)  second,required TResult Function( int a,  int? b)  third,}) {final _that = this;
switch (_that) {
case ReturningFirst():
return first(_that.a,_that.b);case ReturningSecond():
return second(_that.a,_that.b);case ReturningThird():
return third(_that.a,_that.b);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int a,  int? b)?  first,TResult? Function( num a,  int b)?  second,TResult? Function( int a,  int? b)?  third,}) {final _that = this;
switch (_that) {
case ReturningFirst() when first != null:
return first(_that.a,_that.b);case ReturningSecond() when second != null:
return second(_that.a,_that.b);case ReturningThird() when third != null:
return third(_that.a,_that.b);case _:
  return null;

}
}

}

/// @nodoc


class ReturningFirst implements Returning {
  const ReturningFirst(this.a, this.b);
  

@override final  int a;
@override final  int? b;

/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturningFirstCopyWith<ReturningFirst> get copyWith => _$ReturningFirstCopyWithImpl<ReturningFirst>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturningFirst&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b);
}

@override
String toString() {
    return 'Returning.first(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class $ReturningFirstCopyWith<$Res> implements $ReturningCopyWith<$Res> {
  factory $ReturningFirstCopyWith(ReturningFirst value, $Res Function(ReturningFirst) _then) = _$ReturningFirstCopyWithImpl;
@override @useResult
$Res call({
 int a, int? b
});




}
/// @nodoc
class _$ReturningFirstCopyWithImpl<$Res>
    implements $ReturningFirstCopyWith<$Res> {
  _$ReturningFirstCopyWithImpl(this._self, this._then);

  final ReturningFirst _self;
  final $Res Function(ReturningFirst) _then;

/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = freezed,}) {
  return _then(ReturningFirst(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class ReturningSecond implements Returning {
  const ReturningSecond(this.a, this.b);
  

@override final  num a;
@override final  int b;

/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturningSecondCopyWith<ReturningSecond> get copyWith => _$ReturningSecondCopyWithImpl<ReturningSecond>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturningSecond&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b);
}

@override
String toString() {
    return 'Returning.second(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class $ReturningSecondCopyWith<$Res> implements $ReturningCopyWith<$Res> {
  factory $ReturningSecondCopyWith(ReturningSecond value, $Res Function(ReturningSecond) _then) = _$ReturningSecondCopyWithImpl;
@override @useResult
$Res call({
 num a, int b
});




}
/// @nodoc
class _$ReturningSecondCopyWithImpl<$Res>
    implements $ReturningSecondCopyWith<$Res> {
  _$ReturningSecondCopyWithImpl(this._self, this._then);

  final ReturningSecond _self;
  final $Res Function(ReturningSecond) _then;

/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = null,}) {
  return _then(ReturningSecond(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as num,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ReturningThird implements Returning {
  const ReturningThird(this.a, this.b);
  

@override final  int a;
@override final  int? b;

/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturningThirdCopyWith<ReturningThird> get copyWith => _$ReturningThirdCopyWithImpl<ReturningThird>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturningThird&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b);
}

@override
String toString() {
    return 'Returning.third(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class $ReturningThirdCopyWith<$Res> implements $ReturningCopyWith<$Res> {
  factory $ReturningThirdCopyWith(ReturningThird value, $Res Function(ReturningThird) _then) = _$ReturningThirdCopyWithImpl;
@override @useResult
$Res call({
 int a, int? b
});




}
/// @nodoc
class _$ReturningThirdCopyWithImpl<$Res>
    implements $ReturningThirdCopyWith<$Res> {
  _$ReturningThirdCopyWithImpl(this._self, this._then);

  final ReturningThird _self;
  final $Res Function(ReturningThird) _then;

/// Create a copy of Returning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = freezed,}) {
  return _then(ReturningThird(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$Leaf {

 int get id;
/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeafCopyWith<Leaf> get copyWith => _$LeafCopyWithImpl<Leaf>(this as Leaf, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Leaf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Leaf&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as Leaf;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as Leaf;
  return 'Leaf(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $LeafCopyWith<$Res>  {
  factory $LeafCopyWith(Leaf value, $Res Function(Leaf) _then) = _$LeafCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$LeafCopyWithImpl<$Res>
    implements $LeafCopyWith<$Res> {
  _$LeafCopyWithImpl(this._self, this._then);

  final Leaf _self;
  final $Res Function(Leaf) _then;

/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(Leaf(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Leaf].
extension LeafPatterns on Leaf {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Leaf value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Leaf() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Leaf value)  $default,){
final _that = this;
switch (_that) {
case _Leaf():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Leaf value)?  $default,){
final _that = this;
switch (_that) {
case _Leaf() when $default != null:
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
case _Leaf() when $default != null:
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
case _Leaf():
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
case _Leaf() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _Leaf implements Leaf {
  const _Leaf(this.id);
  

@override final  int id;

/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeafCopyWith<_Leaf> get copyWith => __$LeafCopyWithImpl<_Leaf>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Leaf&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'Leaf(id: $id)';
}


}

/// @nodoc
abstract mixin class _$LeafCopyWith<$Res> implements $LeafCopyWith<$Res> {
  factory _$LeafCopyWith(_Leaf value, $Res Function(_Leaf) _then) = __$LeafCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$LeafCopyWithImpl<$Res>
    implements _$LeafCopyWith<$Res> {
  __$LeafCopyWithImpl(this._self, this._then);

  final _Leaf _self;
  final $Res Function(_Leaf) _then;

/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Leaf(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Bound<T extends Object,U> {

 T? get a; T get b; U? get c; List<T?>? get d;
/// Create a copy of Bound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoundCopyWith<T, U, Bound<T, U>> get copyWith => _$BoundCopyWithImpl<T, U, Bound<T, U>>(this as Bound<T, U>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Bound<T, U>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bound<T, U>&&const DeepCollectionEquality().equals(other.a, _this.a)&&const DeepCollectionEquality().equals(other.b, _this.b)&&const DeepCollectionEquality().equals(other.c, _this.c)&&const DeepCollectionEquality().equals(other.d, _this.d));
}


@override
int get hashCode {
  final _this = this as Bound<T, U>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.a),const DeepCollectionEquality().hash(_this.b),const DeepCollectionEquality().hash(_this.c),const DeepCollectionEquality().hash(_this.d));
}

@override
String toString() {
  final _this = this as Bound<T, U>;
  return 'Bound<$T, $U>(a: ${_this.a}, b: ${_this.b}, c: ${_this.c}, d: ${_this.d})';
}


}

/// @nodoc
abstract mixin class $BoundCopyWith<T extends Object,U,$Res>  {
  factory $BoundCopyWith(Bound<T, U> value, $Res Function(Bound<T, U>) _then) = _$BoundCopyWithImpl;
@useResult
$Res call({
 T? a, T b, U? c, List<T?>? d
});




}
/// @nodoc
class _$BoundCopyWithImpl<T extends Object,U,$Res>
    implements $BoundCopyWith<T, U, $Res> {
  _$BoundCopyWithImpl(this._self, this._then);

  final Bound<T, U> _self;
  final $Res Function(Bound<T, U>) _then;

/// Create a copy of Bound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = freezed,Object? b = null,Object? c = freezed,Object? d = freezed,}) {
  return _then(Bound(
freezed == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as T?,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as T,freezed == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as U?,freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as List<T?>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Bound].
extension BoundPatterns<T extends Object,U> on Bound<T, U> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bound<T, U> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bound() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bound<T, U> value)  $default,){
final _that = this;
switch (_that) {
case _Bound():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bound<T, U> value)?  $default,){
final _that = this;
switch (_that) {
case _Bound() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T? a,  T b,  U? c,  List<T?>? d)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bound() when $default != null:
return $default(_that.a,_that.b,_that.c,_that.d);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T? a,  T b,  U? c,  List<T?>? d)  $default,) {final _that = this;
switch (_that) {
case _Bound():
return $default(_that.a,_that.b,_that.c,_that.d);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T? a,  T b,  U? c,  List<T?>? d)?  $default,) {final _that = this;
switch (_that) {
case _Bound() when $default != null:
return $default(_that.a,_that.b,_that.c,_that.d);case _:
  return null;

}
}

}

/// @nodoc


class _Bound<T extends Object,U> implements Bound<T, U> {
  const _Bound(this.a, this.b, this.c,  List<T?>? d): _d = d;
  

@override final  T? a;
@override final  T b;
@override final  U? c;
 final  List<T?>? _d;
@override List<T?>? get d {
  final value = _d;
  if (value == null) return null;
  if (_d is EqualUnmodifiableListView) return _d;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Bound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoundCopyWith<T, U, _Bound<T, U>> get copyWith => __$BoundCopyWithImpl<T, U, _Bound<T, U>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bound<T, U>&&const DeepCollectionEquality().equals(other.a, a)&&const DeepCollectionEquality().equals(other.b, b)&&const DeepCollectionEquality().equals(other.c, c)&&const DeepCollectionEquality().equals(other.d, _d));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(a),const DeepCollectionEquality().hash(b),const DeepCollectionEquality().hash(c),const DeepCollectionEquality().hash(_d));
}

@override
String toString() {
    return 'Bound<$T, $U>(a: $a, b: $b, c: $c, d: $d)';
}


}

/// @nodoc
abstract mixin class _$BoundCopyWith<T extends Object,U,$Res> implements $BoundCopyWith<T, U, $Res> {
  factory _$BoundCopyWith(_Bound<T, U> value, $Res Function(_Bound<T, U>) _then) = __$BoundCopyWithImpl;
@override @useResult
$Res call({
 T? a, T b, U? c, List<T?>? d
});




}
/// @nodoc
class __$BoundCopyWithImpl<T extends Object,U,$Res>
    implements _$BoundCopyWith<T, U, $Res> {
  __$BoundCopyWithImpl(this._self, this._then);

  final _Bound<T, U> _self;
  final $Res Function(_Bound<T, U>) _then;

/// Create a copy of Bound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = freezed,Object? b = null,Object? c = freezed,Object? d = freezed,}) {
  return _then(_Bound<T, U>(
freezed == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as T?,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as T,freezed == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as U?,freezed == d ? _self._d : d // ignore: cast_nullable_to_non_nullable
as List<T?>?,
  ));
}


}

/// @nodoc
mixin _$Decorated {

 int get id;
/// Create a copy of Decorated
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecoratedCopyWith<Decorated> get copyWith => _$DecoratedCopyWithImpl<Decorated>(this as Decorated, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Decorated;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Decorated&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as Decorated;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as Decorated;
  return 'Decorated(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $DecoratedCopyWith<$Res>  {
  factory $DecoratedCopyWith(Decorated value, $Res Function(Decorated) _then) = _$DecoratedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DecoratedCopyWithImpl<$Res>
    implements $DecoratedCopyWith<$Res> {
  _$DecoratedCopyWithImpl(this._self, this._then);

  final Decorated _self;
  final $Res Function(Decorated) _then;

/// Create a copy of Decorated
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(Decorated(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Decorated].
extension DecoratedPatterns on Decorated {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Decorated value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Decorated() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Decorated value)  $default,){
final _that = this;
switch (_that) {
case _Decorated():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Decorated value)?  $default,){
final _that = this;
switch (_that) {
case _Decorated() when $default != null:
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
case _Decorated() when $default != null:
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
case _Decorated():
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
case _Decorated() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _Decorated with Labelled<String?> implements Decorated, Tagged<int?> {
  const _Decorated(this.id);
  

@override final  int id;

/// Create a copy of Decorated
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DecoratedCopyWith<_Decorated> get copyWith => __$DecoratedCopyWithImpl<_Decorated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Decorated&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'Decorated(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DecoratedCopyWith<$Res> implements $DecoratedCopyWith<$Res> {
  factory _$DecoratedCopyWith(_Decorated value, $Res Function(_Decorated) _then) = __$DecoratedCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$DecoratedCopyWithImpl<$Res>
    implements _$DecoratedCopyWith<$Res> {
  __$DecoratedCopyWithImpl(this._self, this._then);

  final _Decorated _self;
  final $Res Function(_Decorated) _then;

/// Create a copy of Decorated
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Decorated(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Do$llar<T> {

 int get id;
/// Create a copy of Do$llar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Do$llarCopyWith<T, Do$llar<T>> get copyWith => _$Do$llarCopyWithImpl<T, Do$llar<T>>(this as Do$llar<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Do$llar<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Do$llar<T>&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as Do$llar<T>;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as Do$llar<T>;
  return 'Do\$llar<$T>(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $Do$llarCopyWith<T,$Res>  {
  factory $Do$llarCopyWith(Do$llar<T> value, $Res Function(Do$llar<T>) _then) = _$Do$llarCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$Do$llarCopyWithImpl<T,$Res>
    implements $Do$llarCopyWith<T, $Res> {
  _$Do$llarCopyWithImpl(this._self, this._then);

  final Do$llar<T> _self;
  final $Res Function(Do$llar<T>) _then;

/// Create a copy of Do$llar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Do$llar].
extension Do$llarPatterns<T> on Do$llar<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _One<T> value)?  one$x,TResult Function( _Two<T> value)?  two,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _One() when one$x != null:
return one$x(_that);case _Two() when two != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _One<T> value)  one$x,required TResult Function( _Two<T> value)  two,}){
final _that = this;
switch (_that) {
case _One():
return one$x(_that);case _Two():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _One<T> value)?  one$x,TResult? Function( _Two<T> value)?  two,}){
final _that = this;
switch (_that) {
case _One() when one$x != null:
return one$x(_that);case _Two() when two != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  one$x,TResult Function( int id)?  two,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _One() when one$x != null:
return one$x(_that.id);case _Two() when two != null:
return two(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  one$x,required TResult Function( int id)  two,}) {final _that = this;
switch (_that) {
case _One():
return one$x(_that.id);case _Two():
return two(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  one$x,TResult? Function( int id)?  two,}) {final _that = this;
switch (_that) {
case _One() when one$x != null:
return one$x(_that.id);case _Two() when two != null:
return two(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _One<T> implements Do$llar<T> {
  const _One(this.id);
  

@override final  int id;

/// Create a copy of Do$llar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OneCopyWith<T, _One<T>> get copyWith => __$OneCopyWithImpl<T, _One<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _One<T>&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'Do\$llar<$T>.one\$x(id: $id)';
}


}

/// @nodoc
abstract mixin class _$OneCopyWith<T,$Res> implements $Do$llarCopyWith<T, $Res> {
  factory _$OneCopyWith(_One<T> value, $Res Function(_One<T>) _then) = __$OneCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$OneCopyWithImpl<T,$Res>
    implements _$OneCopyWith<T, $Res> {
  __$OneCopyWithImpl(this._self, this._then);

  final _One<T> _self;
  final $Res Function(_One<T>) _then;

/// Create a copy of Do$llar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_One<T>(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Two<T> implements Do$llar<T> {
  const _Two(this.id);
  

@override final  int id;

/// Create a copy of Do$llar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TwoCopyWith<T, _Two<T>> get copyWith => __$TwoCopyWithImpl<T, _Two<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Two<T>&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'Do\$llar<$T>.two(id: $id)';
}


}

/// @nodoc
abstract mixin class _$TwoCopyWith<T,$Res> implements $Do$llarCopyWith<T, $Res> {
  factory _$TwoCopyWith(_Two<T> value, $Res Function(_Two<T>) _then) = __$TwoCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$TwoCopyWithImpl<T,$Res>
    implements _$TwoCopyWith<T, $Res> {
  __$TwoCopyWithImpl(this._self, this._then);

  final _Two<T> _self;
  final $Res Function(_Two<T>) _then;

/// Create a copy of Do$llar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Two<T>(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Unresolved {

 Item$<Missing> get item; List<Missing> get list; Map<String, dynamic> get map; Set<List<Missing>> get deep; Any$ get any;
/// Create a copy of Unresolved
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnresolvedCopyWith<Unresolved> get copyWith => _$UnresolvedCopyWithImpl<Unresolved>(this as Unresolved, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Unresolved;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Unresolved&&(identical(other.item, _this.item) || other.item == _this.item)&&const DeepCollectionEquality().equals(other.list, _this.list)&&const DeepCollectionEquality().equals(other.map, _this.map)&&const DeepCollectionEquality().equals(other.deep, _this.deep)&&const DeepCollectionEquality().equals(other.any, _this.any));
}


@override
int get hashCode {
  final _this = this as Unresolved;
  return Object.hash(runtimeType,_this.item,const DeepCollectionEquality().hash(_this.list),const DeepCollectionEquality().hash(_this.map),const DeepCollectionEquality().hash(_this.deep),const DeepCollectionEquality().hash(_this.any));
}

@override
String toString() {
  final _this = this as Unresolved;
  return 'Unresolved(item: ${_this.item}, list: ${_this.list}, map: ${_this.map}, deep: ${_this.deep}, any: ${_this.any})';
}


}

/// @nodoc
abstract mixin class $UnresolvedCopyWith<$Res>  {
  factory $UnresolvedCopyWith(Unresolved value, $Res Function(Unresolved) _then) = _$UnresolvedCopyWithImpl;
@useResult
$Res call({
 Item$<Missing> item, List<Missing> list, Map<String, dynamic> map, Set<List<Missing>> deep, Any$ any
});


$Item$CopyWith<InvalidType, $Res> get item;

}
/// @nodoc
class _$UnresolvedCopyWithImpl<$Res>
    implements $UnresolvedCopyWith<$Res> {
  _$UnresolvedCopyWithImpl(this._self, this._then);

  final Unresolved _self;
  final $Res Function(Unresolved) _then;

/// Create a copy of Unresolved
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? list = null,Object? map = null,Object? deep = null,Object? any = freezed,}) {
  return _then(Unresolved(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item$<Missing>,list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<Missing>,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,deep: null == deep ? _self.deep : deep // ignore: cast_nullable_to_non_nullable
as Set<List<Missing>>,any: freezed == any ? _self.any : any // ignore: cast_nullable_to_non_nullable
as Any$,
  ));
}
/// Create a copy of Unresolved
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$Item$CopyWith<InvalidType, $Res> get item {
  
  return $Item$CopyWith<InvalidType, $Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [Unresolved].
extension UnresolvedPatterns on Unresolved {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Unresolved value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unresolved() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Unresolved value)  $default,){
final _that = this;
switch (_that) {
case _Unresolved():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Unresolved value)?  $default,){
final _that = this;
switch (_that) {
case _Unresolved() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Item$<Missing> item,  List<Missing> list,  Map<String, dynamic> map,  Set<List<Missing>> deep,  Any$ any)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unresolved() when $default != null:
return $default(_that.item,_that.list,_that.map,_that.deep,_that.any);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Item$<Missing> item,  List<Missing> list,  Map<String, dynamic> map,  Set<List<Missing>> deep,  Any$ any)  $default,) {final _that = this;
switch (_that) {
case _Unresolved():
return $default(_that.item,_that.list,_that.map,_that.deep,_that.any);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Item$<Missing> item,  List<Missing> list,  Map<String, dynamic> map,  Set<List<Missing>> deep,  Any$ any)?  $default,) {final _that = this;
switch (_that) {
case _Unresolved() when $default != null:
return $default(_that.item,_that.list,_that.map,_that.deep,_that.any);case _:
  return null;

}
}

}

/// @nodoc


class _Unresolved implements Unresolved {
  const _Unresolved({required this.item, required  List<Missing> list, required  Map<String, dynamic> map, required  Set<List<Missing>> deep, required this.any}): _list = list,_map = map,_deep = deep;
  

@override final  Item$<Missing> item;
 final  List<Missing> _list;
@override List<Missing> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}

 final  Map<String, dynamic> _map;
@override Map<String, dynamic> get map {
  if (_map is EqualUnmodifiableMapView) return _map;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_map);
}

 final  Set<List<Missing>> _deep;
@override Set<List<Missing>> get deep {
  if (_deep is EqualUnmodifiableSetView) return _deep;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_deep);
}

@override final  Any$ any;

/// Create a copy of Unresolved
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnresolvedCopyWith<_Unresolved> get copyWith => __$UnresolvedCopyWithImpl<_Unresolved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unresolved&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other.list, _list)&&const DeepCollectionEquality().equals(other.map, _map)&&const DeepCollectionEquality().equals(other.deep, _deep)&&const DeepCollectionEquality().equals(other.any, any));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,const DeepCollectionEquality().hash(_list),const DeepCollectionEquality().hash(_map),const DeepCollectionEquality().hash(_deep),const DeepCollectionEquality().hash(any));
}

@override
String toString() {
    return 'Unresolved(item: $item, list: $list, map: $map, deep: $deep, any: $any)';
}


}

/// @nodoc
abstract mixin class _$UnresolvedCopyWith<$Res> implements $UnresolvedCopyWith<$Res> {
  factory _$UnresolvedCopyWith(_Unresolved value, $Res Function(_Unresolved) _then) = __$UnresolvedCopyWithImpl;
@override @useResult
$Res call({
 Item$<Missing> item, List<Missing> list, Map<String, dynamic> map, Set<List<Missing>> deep, Any$ any
});


@override $Item$CopyWith<InvalidType, $Res> get item;

}
/// @nodoc
class __$UnresolvedCopyWithImpl<$Res>
    implements _$UnresolvedCopyWith<$Res> {
  __$UnresolvedCopyWithImpl(this._self, this._then);

  final _Unresolved _self;
  final $Res Function(_Unresolved) _then;

/// Create a copy of Unresolved
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? list = null,Object? map = null,Object? deep = null,Object? any = freezed,}) {
  return _then(_Unresolved(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item$<Missing>,list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<Missing>,map: null == map ? _self._map : map // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,deep: null == deep ? _self._deep : deep // ignore: cast_nullable_to_non_nullable
as Set<List<Missing>>,any: freezed == any ? _self.any : any // ignore: cast_nullable_to_non_nullable
as Any$,
  ));
}

/// Create a copy of Unresolved
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$Item$CopyWith<InvalidType, $Res> get item {
  
  return $Item$CopyWith<InvalidType, $Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc
mixin _$Item$<T> {

 T get value;
/// Create a copy of Item$
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Item$CopyWith<T, Item$<T>> get copyWith => _$Item$CopyWithImpl<T, Item$<T>>(this as Item$<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Item$<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Item$<T>&&const DeepCollectionEquality().equals(other.value, _this.value));
}


@override
int get hashCode {
  final _this = this as Item$<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as Item$<T>;
  return 'Item\$<$T>(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $Item$CopyWith<T,$Res>  {
  factory $Item$CopyWith(Item$<T> value, $Res Function(Item$<T>) _then) = _$Item$CopyWithImpl;
@useResult
$Res call({
 T value
});




}
/// @nodoc
class _$Item$CopyWithImpl<T,$Res>
    implements $Item$CopyWith<T, $Res> {
  _$Item$CopyWithImpl(this._self, this._then);

  final Item$<T> _self;
  final $Res Function(Item$<T>) _then;

/// Create a copy of Item$
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,}) {
  return _then(Item$(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}

}


/// Adds pattern-matching-related methods to [Item$].
extension Item$Patterns<T> on Item$<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Item$<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Item$() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Item$<T> value)  $default,){
final _that = this;
switch (_that) {
case _Item$():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Item$<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Item$() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Item$() when $default != null:
return $default(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T value)  $default,) {final _that = this;
switch (_that) {
case _Item$():
return $default(_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T value)?  $default,) {final _that = this;
switch (_that) {
case _Item$() when $default != null:
return $default(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _Item$<T> implements Item$<T> {
  const _Item$(this.value);
  

@override final  T value;

/// Create a copy of Item$
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Item$CopyWith<T, _Item$<T>> get copyWith => __$Item$CopyWithImpl<T, _Item$<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Item$<T>&&const DeepCollectionEquality().equals(other.value, value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'Item\$<$T>(value: $value)';
}


}

/// @nodoc
abstract mixin class _$Item$CopyWith<T,$Res> implements $Item$CopyWith<T, $Res> {
  factory _$Item$CopyWith(_Item$<T> value, $Res Function(_Item$<T>) _then) = __$Item$CopyWithImpl;
@override @useResult
$Res call({
 T value
});




}
/// @nodoc
class __$Item$CopyWithImpl<T,$Res>
    implements _$Item$CopyWith<T, $Res> {
  __$Item$CopyWithImpl(this._self, this._then);

  final _Item$<T> _self;
  final $Res Function(_Item$<T>) _then;

/// Create a copy of Item$
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(_Item$<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc
mixin _$Forwarded {

 int get id;
/// Create a copy of Forwarded
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForwardedCopyWith<Forwarded> get copyWith => _$ForwardedCopyWithImpl<Forwarded>(this as Forwarded, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Forwarded;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Forwarded&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as Forwarded;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as Forwarded;
  return 'Forwarded(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $ForwardedCopyWith<$Res>  {
  factory $ForwardedCopyWith(Forwarded value, $Res Function(Forwarded) _then) = _$ForwardedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$ForwardedCopyWithImpl<$Res>
    implements $ForwardedCopyWith<$Res> {
  _$ForwardedCopyWithImpl(this._self, this._then);

  final Forwarded _self;
  final $Res Function(Forwarded) _then;

/// Create a copy of Forwarded
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(Forwarded(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Forwarded].
extension ForwardedPatterns on Forwarded {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Forwarded value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Forwarded() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Forwarded value)  $default,){
final _that = this;
switch (_that) {
case _Forwarded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Forwarded value)?  $default,){
final _that = this;
switch (_that) {
case _Forwarded() when $default != null:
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
case _Forwarded() when $default != null:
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
case _Forwarded():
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
case _Forwarded() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _Forwarded implements Forwarded {
  const _Forwarded(this.id);
  

@override final  int id;

/// Create a copy of Forwarded
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForwardedCopyWith<_Forwarded> get copyWith => __$ForwardedCopyWithImpl<_Forwarded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Forwarded&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'Forwarded(id: $id)';
}


}

/// @nodoc
abstract mixin class _$ForwardedCopyWith<$Res> implements $ForwardedCopyWith<$Res> {
  factory _$ForwardedCopyWith(_Forwarded value, $Res Function(_Forwarded) _then) = __$ForwardedCopyWithImpl;
@override @useResult
$Res call({
 int id
});




}
/// @nodoc
class __$ForwardedCopyWithImpl<$Res>
    implements _$ForwardedCopyWith<$Res> {
  __$ForwardedCopyWithImpl(this._self, this._then);

  final _Forwarded _self;
  final $Res Function(_Forwarded) _then;

/// Create a copy of Forwarded
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Forwarded(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
