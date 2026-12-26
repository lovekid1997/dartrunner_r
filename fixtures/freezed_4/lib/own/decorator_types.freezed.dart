// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'decorator_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Raw {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Raw);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Raw()';
}


}

/// @nodoc
class $RawCopyWith<$Res>  {
$RawCopyWith(Raw _, $Res Function(Raw) __);
}


/// Adds pattern-matching-related methods to [Raw].
extension RawPatterns on Raw {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Raw value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Raw() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Raw value)  $default,){
final _that = this;
switch (_that) {
case _Raw():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Raw value)?  $default,){
final _that = this;
switch (_that) {
case _Raw() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function()?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Raw() when $default != null:
return $default();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function()  $default,) {final _that = this;
switch (_that) {
case _Raw():
return $default();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function()?  $default,) {final _that = this;
switch (_that) {
case _Raw() when $default != null:
return $default();case _:
  return null;

}
}

}

/// @nodoc


class _Raw with Plain<dynamic>, Bounded<num>, Two<int, String?> implements Raw, Alias, Generic<int>, Comparable<math.Point<num>> {
  const _Raw();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Raw);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Raw()';
}


}




/// @nodoc
mixin _$Prefixed {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Prefixed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Prefixed()';
}


}

/// @nodoc
class $PrefixedCopyWith<$Res>  {
$PrefixedCopyWith(Prefixed _, $Res Function(Prefixed) __);
}


/// Adds pattern-matching-related methods to [Prefixed].
extension PrefixedPatterns on Prefixed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( One value)?  one,TResult Function( Two2 value)?  two,TResult Function( Three value)?  three,required TResult orElse(),}){
final _that = this;
switch (_that) {
case One() when one != null:
return one(_that);case Two2() when two != null:
return two(_that);case Three() when three != null:
return three(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( One value)  one,required TResult Function( Two2 value)  two,required TResult Function( Three value)  three,}){
final _that = this;
switch (_that) {
case One():
return one(_that);case Two2():
return two(_that);case Three():
return three(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( One value)?  one,TResult? Function( Two2 value)?  two,TResult? Function( Three value)?  three,}){
final _that = this;
switch (_that) {
case One() when one != null:
return one(_that);case Two2() when two != null:
return two(_that);case Three() when three != null:
return three(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  one,TResult Function()?  two,TResult Function()?  three,required TResult orElse(),}) {final _that = this;
switch (_that) {
case One() when one != null:
return one();case Two2() when two != null:
return two();case Three() when three != null:
return three();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  one,required TResult Function()  two,required TResult Function()  three,}) {final _that = this;
switch (_that) {
case One():
return one();case Two2():
return two();case Three():
return three();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  one,TResult? Function()?  two,TResult? Function()?  three,}) {final _that = this;
switch (_that) {
case One() when one != null:
return one();case Two2() when two != null:
return two();case Three() when three != null:
return three();case _:
  return null;

}
}

}

/// @nodoc


class One with p.Far<dynamic> implements Prefixed, p.Interface<int> {
  const One();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is One);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Prefixed.one()';
}


}




/// @nodoc

@withPlain
class Two2 with Plain<int?> implements Prefixed, p.Interface<String> {
  const Two2();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Two2);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Prefixed.two()';
}


}




/// @nodoc


class Three with Plain<String>, Bounded<int> implements Prefixed {
  const Three();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Three);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Prefixed.three()';
}


}




/// @nodoc
mixin _$Parameter<T> {

 T get a;
/// Create a copy of Parameter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParameterCopyWith<T, Parameter<T>> get copyWith => _$ParameterCopyWithImpl<T, Parameter<T>>(this as Parameter<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Parameter<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Parameter<T>&&const DeepCollectionEquality().equals(other.a, _this.a));
}


@override
int get hashCode {
  final _this = this as Parameter<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.a));
}

@override
String toString() {
  final _this = this as Parameter<T>;
  return 'Parameter<$T>(a: ${_this.a})';
}


}

/// @nodoc
abstract mixin class $ParameterCopyWith<T,$Res>  {
  factory $ParameterCopyWith(Parameter<T> value, $Res Function(Parameter<T>) _then) = _$ParameterCopyWithImpl;
@useResult
$Res call({
 T a
});




}
/// @nodoc
class _$ParameterCopyWithImpl<T,$Res>
    implements $ParameterCopyWith<T, $Res> {
  _$ParameterCopyWithImpl(this._self, this._then);

  final Parameter<T> _self;
  final $Res Function(Parameter<T>) _then;

/// Create a copy of Parameter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = freezed,}) {
  return _then(Parameter(
freezed == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as T,
  ));
}

}


/// Adds pattern-matching-related methods to [Parameter].
extension ParameterPatterns<T> on Parameter<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Parameter<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Parameter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Parameter<T> value)  $default,){
final _that = this;
switch (_that) {
case _Parameter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Parameter<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Parameter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T a)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Parameter() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T a)  $default,) {final _that = this;
switch (_that) {
case _Parameter():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T a)?  $default,) {final _that = this;
switch (_that) {
case _Parameter() when $default != null:
return $default(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class _Parameter<T> implements Parameter<T>, Face<T> {
  const _Parameter(this.a);
  

@override final  T a;

/// Create a copy of Parameter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParameterCopyWith<T, _Parameter<T>> get copyWith => __$ParameterCopyWithImpl<T, _Parameter<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Parameter<T>&&const DeepCollectionEquality().equals(other.a, a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(a));
}

@override
String toString() {
    return 'Parameter<$T>(a: $a)';
}


}

/// @nodoc
abstract mixin class _$ParameterCopyWith<T,$Res> implements $ParameterCopyWith<T, $Res> {
  factory _$ParameterCopyWith(_Parameter<T> value, $Res Function(_Parameter<T>) _then) = __$ParameterCopyWithImpl;
@override @useResult
$Res call({
 T a
});




}
/// @nodoc
class __$ParameterCopyWithImpl<T,$Res>
    implements _$ParameterCopyWith<T, $Res> {
  __$ParameterCopyWithImpl(this._self, this._then);

  final _Parameter<T> _self;
  final $Res Function(_Parameter<T>) _then;

/// Create a copy of Parameter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = freezed,}) {
  return _then(_Parameter<T>(
freezed == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

// dart format on
