// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'annotation_constants.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Same {

 int get a;





@override
String toString() {
  final _this = this as Same;
  return 'Same(a: ${_this.a})';
}


}




/// Adds pattern-matching-related methods to [Same].
extension SamePatterns on Same {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Same value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Same() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Same value)  $default,){
final _that = this;
switch (_that) {
case _Same():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Same value)?  $default,){
final _that = this;
switch (_that) {
case _Same() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int a)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Same() when $default != null:
return $default(_that.a);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int a)  $default,) {final _that = this;
switch (_that) {
case _Same():
return $default(_that.a);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int a)?  $default,) {final _that = this;
switch (_that) {
case _Same() when $default != null:
return $default(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class _Same implements Same {
  const _Same(this.a);
  

@override final  int a;






@override
String toString() {
    return 'Same(a: $a)';
}


}




/// @nodoc
mixin _$Static {

 int get a;
/// Create a copy of Static
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaticCopyWith<Static> get copyWith => _$StaticCopyWithImpl<Static>(this as Static, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Static;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Static&&(identical(other.a, _this.a) || other.a == _this.a));
}


@override
int get hashCode {
  final _this = this as Static;
  return Object.hash(runtimeType,_this.a);
}

@override
String toString() {
  final _this = this as Static;
  return 'Static(a: ${_this.a})';
}


}

/// @nodoc
abstract mixin class $StaticCopyWith<$Res>  {
  factory $StaticCopyWith(Static value, $Res Function(Static) _then) = _$StaticCopyWithImpl;
@useResult
$Res call({
 int a
});




}
/// @nodoc
class _$StaticCopyWithImpl<$Res>
    implements $StaticCopyWith<$Res> {
  _$StaticCopyWithImpl(this._self, this._then);

  final Static _self;
  final $Res Function(Static) _then;

/// Create a copy of Static
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,}) {
  return _then(_self.copyWith(
a: null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Static].
extension StaticPatterns on Static {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StaticA value)?  a,TResult Function( StaticB value)?  b,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StaticA() when a != null:
return a(_that);case StaticB() when b != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StaticA value)  a,required TResult Function( StaticB value)  b,}){
final _that = this;
switch (_that) {
case StaticA():
return a(_that);case StaticB():
return b(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StaticA value)?  a,TResult? Function( StaticB value)?  b,}){
final _that = this;
switch (_that) {
case StaticA() when a != null:
return a(_that);case StaticB() when b != null:
return b(_that);case _:
  return null;

}
}

}

/// @nodoc


class StaticA implements Static {
  const StaticA(this.a);
  

@override final  int a;

/// Create a copy of Static
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaticACopyWith<StaticA> get copyWith => _$StaticACopyWithImpl<StaticA>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StaticA&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'Static.a(a: $a)';
}


}

/// @nodoc
abstract mixin class $StaticACopyWith<$Res> implements $StaticCopyWith<$Res> {
  factory $StaticACopyWith(StaticA value, $Res Function(StaticA) _then) = _$StaticACopyWithImpl;
@override @useResult
$Res call({
 int a
});




}
/// @nodoc
class _$StaticACopyWithImpl<$Res>
    implements $StaticACopyWith<$Res> {
  _$StaticACopyWithImpl(this._self, this._then);

  final StaticA _self;
  final $Res Function(StaticA) _then;

/// Create a copy of Static
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,}) {
  return _then(StaticA(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class StaticB implements Static {
  const StaticB(this.a);
  

@override final  int a;

/// Create a copy of Static
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaticBCopyWith<StaticB> get copyWith => _$StaticBCopyWithImpl<StaticB>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StaticB&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'Static.b(a: $a)';
}


}

/// @nodoc
abstract mixin class $StaticBCopyWith<$Res> implements $StaticCopyWith<$Res> {
  factory $StaticBCopyWith(StaticB value, $Res Function(StaticB) _then) = _$StaticBCopyWithImpl;
@override @useResult
$Res call({
 int a
});




}
/// @nodoc
class _$StaticBCopyWithImpl<$Res>
    implements $StaticBCopyWith<$Res> {
  _$StaticBCopyWithImpl(this._self, this._then);

  final StaticB _self;
  final $Res Function(StaticB) _then;

/// Create a copy of Static
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,}) {
  return _then(StaticB(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Hidden {

 int get a;



@override
bool operator ==(Object other) {
  final _this = this as Hidden;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Hidden&&(identical(other.a, _this.a) || other.a == _this.a));
}


@override
int get hashCode {
  final _this = this as Hidden;
  return Object.hash(runtimeType,_this.a);
}

@override
String toString() {
  final _this = this as Hidden;
  return 'Hidden(a: ${_this.a})';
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int a)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Hidden() when $default != null:
return $default(_that.a);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int a)  $default,) {final _that = this;
switch (_that) {
case _Hidden():
return $default(_that.a);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int a)?  $default,) {final _that = this;
switch (_that) {
case _Hidden() when $default != null:
return $default(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class _Hidden implements Hidden {
  const _Hidden(this.a);
  

@override final  int a;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hidden&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'Hidden(a: $a)';
}


}




/// @nodoc
mixin _$Computed {

 int get a;



@override
bool operator ==(Object other) {
  final _this = this as Computed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Computed&&(identical(other.a, _this.a) || other.a == _this.a));
}


@override
int get hashCode {
  final _this = this as Computed;
  return Object.hash(runtimeType,_this.a);
}

@override
String toString() {
  final _this = this as Computed;
  return 'Computed(a: ${_this.a})';
}


}




/// Adds pattern-matching-related methods to [Computed].
extension ComputedPatterns on Computed {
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ComputedA value)  a,required TResult Function( ComputedB value)  b,}){
final _that = this;
switch (_that) {
case ComputedA():
return a(_that);case ComputedB():
return b(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ComputedA value)?  a,TResult? Function( ComputedB value)?  b,}){
final _that = this;
switch (_that) {
case ComputedA() when a != null:
return a(_that);case ComputedB() when b != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int a)?  a,TResult Function( int a)?  b,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ComputedA() when a != null:
return a(_that.a);case ComputedB() when b != null:
return b(_that.a);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int a)  a,required TResult Function( int a)  b,}) {final _that = this;
switch (_that) {
case ComputedA():
return a(_that.a);case ComputedB():
return b(_that.a);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int a)?  a,TResult? Function( int a)?  b,}) {final _that = this;
switch (_that) {
case ComputedA() when a != null:
return a(_that.a);case ComputedB() when b != null:
return b(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class ComputedA implements Computed {
  const ComputedA(this.a);
  

@override final  int a;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComputedA&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'Computed.a(a: $a)';
}


}




/// @nodoc


class ComputedB implements Computed {
  const ComputedB(this.a);
  

@override final  int a;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComputedB&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'Computed.b(a: $a)';
}


}




/// @nodoc
mixin _$Asserts {

 int get a;
/// Create a copy of Asserts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssertsCopyWith<Asserts> get copyWith => _$AssertsCopyWithImpl<Asserts>(this as Asserts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Asserts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Asserts&&(identical(other.a, _this.a) || other.a == _this.a));
}


@override
int get hashCode {
  final _this = this as Asserts;
  return Object.hash(runtimeType,_this.a);
}

@override
String toString() {
  final _this = this as Asserts;
  return 'Asserts(a: ${_this.a})';
}


}

/// @nodoc
abstract mixin class $AssertsCopyWith<$Res>  {
  factory $AssertsCopyWith(Asserts value, $Res Function(Asserts) _then) = _$AssertsCopyWithImpl;
@useResult
$Res call({
 int a
});




}
/// @nodoc
class _$AssertsCopyWithImpl<$Res>
    implements $AssertsCopyWith<$Res> {
  _$AssertsCopyWithImpl(this._self, this._then);

  final Asserts _self;
  final $Res Function(Asserts) _then;

/// Create a copy of Asserts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,}) {
  return _then(Asserts(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Asserts].
extension AssertsPatterns on Asserts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Asserts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Asserts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Asserts value)  $default,){
final _that = this;
switch (_that) {
case _Asserts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Asserts value)?  $default,){
final _that = this;
switch (_that) {
case _Asserts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int a)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Asserts() when $default != null:
return $default(_that.a);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int a)  $default,) {final _that = this;
switch (_that) {
case _Asserts():
return $default(_that.a);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int a)?  $default,) {final _that = this;
switch (_that) {
case _Asserts() when $default != null:
return $default(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class _Asserts implements Asserts {
  const _Asserts(this.a): assert(a > 0),assert(a > 1),assert(a < 10, 'less than'),assert(a != 5, 'a > 0');
  

@override final  int a;

/// Create a copy of Asserts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssertsCopyWith<_Asserts> get copyWith => __$AssertsCopyWithImpl<_Asserts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Asserts&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'Asserts(a: $a)';
}


}

/// @nodoc
abstract mixin class _$AssertsCopyWith<$Res> implements $AssertsCopyWith<$Res> {
  factory _$AssertsCopyWith(_Asserts value, $Res Function(_Asserts) _then) = __$AssertsCopyWithImpl;
@override @useResult
$Res call({
 int a
});




}
/// @nodoc
class __$AssertsCopyWithImpl<$Res>
    implements _$AssertsCopyWith<$Res> {
  __$AssertsCopyWithImpl(this._self, this._then);

  final _Asserts _self;
  final $Res Function(_Asserts) _then;

/// Create a copy of Asserts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,}) {
  return _then(_Asserts(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
