// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diagnostics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Diagnosed implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Diagnosed'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Diagnosed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Diagnosed()';
}


}

/// @nodoc
class $DiagnosedCopyWith<$Res>  {
$DiagnosedCopyWith(Diagnosed _, $Res Function(Diagnosed) __);
}


/// Adds pattern-matching-related methods to [Diagnosed].
extension DiagnosedPatterns on Diagnosed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _One value)?  one,TResult Function( _None value)?  none,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _One() when one != null:
return one(_that);case _None() when none != null:
return none(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _One value)  one,required TResult Function( _None value)  none,}){
final _that = this;
switch (_that) {
case _One():
return one(_that);case _None():
return none(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _One value)?  one,TResult? Function( _None value)?  none,}){
final _that = this;
switch (_that) {
case _One() when one != null:
return one(_that);case _None() when none != null:
return none(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int a,  String? b)?  one,TResult Function()?  none,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _One() when one != null:
return one(_that.a,_that.b);case _None() when none != null:
return none();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int a,  String? b)  one,required TResult Function()  none,}) {final _that = this;
switch (_that) {
case _One():
return one(_that.a,_that.b);case _None():
return none();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int a,  String? b)?  one,TResult? Function()?  none,}) {final _that = this;
switch (_that) {
case _One() when one != null:
return one(_that.a,_that.b);case _None() when none != null:
return none();case _:
  return null;

}
}

}

/// @nodoc


class _One with DiagnosticableTreeMixin implements Diagnosed {
  const _One(this.a, {this.b});
  

 final  int a;
 final  String? b;

/// Create a copy of Diagnosed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OneCopyWith<_One> get copyWith => __$OneCopyWithImpl<_One>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Diagnosed.one'))
    ..add(DiagnosticsProperty('a', a))..add(DiagnosticsProperty('b', b));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _One&&(identical(other.a, a) || other.a == a)&&(identical(other.b, b) || other.b == b));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a,b);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Diagnosed.one(a: $a, b: $b)';
}


}

/// @nodoc
abstract mixin class _$OneCopyWith<$Res> implements $DiagnosedCopyWith<$Res> {
  factory _$OneCopyWith(_One value, $Res Function(_One) _then) = __$OneCopyWithImpl;
@useResult
$Res call({
 int a, String? b
});




}
/// @nodoc
class __$OneCopyWithImpl<$Res>
    implements _$OneCopyWith<$Res> {
  __$OneCopyWithImpl(this._self, this._then);

  final _One _self;
  final $Res Function(_One) _then;

/// Create a copy of Diagnosed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? a = null,Object? b = freezed,}) {
  return _then(_One(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _None with DiagnosticableTreeMixin implements Diagnosed {
  const _None();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'Diagnosed.none'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _None);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'Diagnosed.none()';
}


}




// dart format on
