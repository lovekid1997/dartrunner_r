// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_leaf.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Leaf {

 int get a;
/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeafCopyWith<Leaf> get copyWith => _$LeafCopyWithImpl<Leaf>(this as Leaf, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Leaf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Leaf&&(identical(other.a, _this.a) || other.a == _this.a));
}


@override
int get hashCode {
  final _this = this as Leaf;
  return Object.hash(runtimeType,_this.a);
}

@override
String toString() {
  final _this = this as Leaf;
  return 'Leaf(a: ${_this.a})';
}


}

/// @nodoc
abstract mixin class $LeafCopyWith<$Res>  {
  factory $LeafCopyWith(Leaf value, $Res Function(Leaf) _then) = _$LeafCopyWithImpl;
@useResult
$Res call({
 int a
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
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,}) {
  return _then(Leaf(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int a)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Leaf() when $default != null:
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
case _Leaf():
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
case _Leaf() when $default != null:
return $default(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class _Leaf implements Leaf {
  const _Leaf(this.a);
  

@override final  int a;

/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeafCopyWith<_Leaf> get copyWith => __$LeafCopyWithImpl<_Leaf>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Leaf&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'Leaf(a: $a)';
}


}

/// @nodoc
abstract mixin class _$LeafCopyWith<$Res> implements $LeafCopyWith<$Res> {
  factory _$LeafCopyWith(_Leaf value, $Res Function(_Leaf) _then) = __$LeafCopyWithImpl;
@override @useResult
$Res call({
 int a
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
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,}) {
  return _then(_Leaf(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Box<T> {

 T get value;
/// Create a copy of Box
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoxCopyWith<T, Box<T>> get copyWith => _$BoxCopyWithImpl<T, Box<T>>(this as Box<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Box<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Box<T>&&const DeepCollectionEquality().equals(other.value, _this.value));
}


@override
int get hashCode {
  final _this = this as Box<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as Box<T>;
  return 'Box<$T>(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $BoxCopyWith<T,$Res>  {
  factory $BoxCopyWith(Box<T> value, $Res Function(Box<T>) _then) = _$BoxCopyWithImpl;
@useResult
$Res call({
 T value
});




}
/// @nodoc
class _$BoxCopyWithImpl<T,$Res>
    implements $BoxCopyWith<T, $Res> {
  _$BoxCopyWithImpl(this._self, this._then);

  final Box<T> _self;
  final $Res Function(Box<T>) _then;

/// Create a copy of Box
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,}) {
  return _then(Box(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}

}


/// Adds pattern-matching-related methods to [Box].
extension BoxPatterns<T> on Box<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Box<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Box() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Box<T> value)  $default,){
final _that = this;
switch (_that) {
case _Box():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Box<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Box() when $default != null:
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
case _Box() when $default != null:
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
case _Box():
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
case _Box() when $default != null:
return $default(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _Box<T> implements Box<T> {
  const _Box(this.value);
  

@override final  T value;

/// Create a copy of Box
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoxCopyWith<T, _Box<T>> get copyWith => __$BoxCopyWithImpl<T, _Box<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Box<T>&&const DeepCollectionEquality().equals(other.value, value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'Box<$T>(value: $value)';
}


}

/// @nodoc
abstract mixin class _$BoxCopyWith<T,$Res> implements $BoxCopyWith<T, $Res> {
  factory _$BoxCopyWith(_Box<T> value, $Res Function(_Box<T>) _then) = __$BoxCopyWithImpl;
@override @useResult
$Res call({
 T value
});




}
/// @nodoc
class __$BoxCopyWithImpl<T,$Res>
    implements _$BoxCopyWith<T, $Res> {
  __$BoxCopyWithImpl(this._self, this._then);

  final _Box<T> _self;
  final $Res Function(_Box<T>) _then;

/// Create a copy of Box
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(_Box<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc
mixin _$NoCopy {

 int get a;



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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoCopy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoCopy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoCopy value)  $default,){
final _that = this;
switch (_that) {
case _NoCopy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoCopy value)?  $default,){
final _that = this;
switch (_that) {
case _NoCopy() when $default != null:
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
case _NoCopy() when $default != null:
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
case _NoCopy():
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
case _NoCopy() when $default != null:
return $default(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class _NoCopy implements NoCopy {
  const _NoCopy(this.a);
  

@override final  int a;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoCopy&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'NoCopy(a: $a)';
}


}




/// @nodoc
mixin _$Both {

 Leaf get leaf;
/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BothCopyWith<Both> get copyWith => _$BothCopyWithImpl<Both>(this as Both, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Both;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Both&&(identical(other.leaf, _this.leaf) || other.leaf == _this.leaf));
}


@override
int get hashCode {
  final _this = this as Both;
  return Object.hash(runtimeType,_this.leaf);
}

@override
String toString() {
  final _this = this as Both;
  return 'Both(leaf: ${_this.leaf})';
}


}

/// @nodoc
abstract mixin class $BothCopyWith<$Res>  {
  factory $BothCopyWith(Both value, $Res Function(Both) _then) = _$BothCopyWithImpl;
@useResult
$Res call({
 Leaf leaf
});


$LeafCopyWith<$Res> get leaf;

}
/// @nodoc
class _$BothCopyWithImpl<$Res>
    implements $BothCopyWith<$Res> {
  _$BothCopyWithImpl(this._self, this._then);

  final Both _self;
  final $Res Function(Both) _then;

/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaf = null,}) {
  return _then(_self.copyWith(
leaf: null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf,
  ));
}
/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}
}


/// Adds pattern-matching-related methods to [Both].
extension BothPatterns on Both {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Left value)?  left,TResult Function( Right value)?  right,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Left() when left != null:
return left(_that);case Right() when right != null:
return right(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Left value)  left,required TResult Function( Right value)  right,}){
final _that = this;
switch (_that) {
case Left():
return left(_that);case Right():
return right(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Left value)?  left,TResult? Function( Right value)?  right,}){
final _that = this;
switch (_that) {
case Left() when left != null:
return left(_that);case Right() when right != null:
return right(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Leaf leaf)?  left,TResult Function( Leaf leaf,  Box<int>? box)?  right,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Left() when left != null:
return left(_that.leaf);case Right() when right != null:
return right(_that.leaf,_that.box);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Leaf leaf)  left,required TResult Function( Leaf leaf,  Box<int>? box)  right,}) {final _that = this;
switch (_that) {
case Left():
return left(_that.leaf);case Right():
return right(_that.leaf,_that.box);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Leaf leaf)?  left,TResult? Function( Leaf leaf,  Box<int>? box)?  right,}) {final _that = this;
switch (_that) {
case Left() when left != null:
return left(_that.leaf);case Right() when right != null:
return right(_that.leaf,_that.box);case _:
  return null;

}
}

}

/// @nodoc


class Left implements Both {
  const Left(this.leaf);
  

@override final  Leaf leaf;

/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeftCopyWith<Left> get copyWith => _$LeftCopyWithImpl<Left>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Left&&(identical(other.leaf, leaf) || other.leaf == leaf));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leaf);
}

@override
String toString() {
    return 'Both.left(leaf: $leaf)';
}


}

/// @nodoc
abstract mixin class $LeftCopyWith<$Res> implements $BothCopyWith<$Res> {
  factory $LeftCopyWith(Left value, $Res Function(Left) _then) = _$LeftCopyWithImpl;
@override @useResult
$Res call({
 Leaf leaf
});


@override $LeafCopyWith<$Res> get leaf;

}
/// @nodoc
class _$LeftCopyWithImpl<$Res>
    implements $LeftCopyWith<$Res> {
  _$LeftCopyWithImpl(this._self, this._then);

  final Left _self;
  final $Res Function(Left) _then;

/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaf = null,}) {
  return _then(Left(
null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf,
  ));
}

/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}
}

/// @nodoc


class Right implements Both {
  const Right(this.leaf, this.box);
  

@override final  Leaf leaf;
 final  Box<int>? box;

/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RightCopyWith<Right> get copyWith => _$RightCopyWithImpl<Right>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Right&&(identical(other.leaf, leaf) || other.leaf == leaf)&&(identical(other.box, box) || other.box == box));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leaf,box);
}

@override
String toString() {
    return 'Both.right(leaf: $leaf, box: $box)';
}


}

/// @nodoc
abstract mixin class $RightCopyWith<$Res> implements $BothCopyWith<$Res> {
  factory $RightCopyWith(Right value, $Res Function(Right) _then) = _$RightCopyWithImpl;
@override @useResult
$Res call({
 Leaf leaf, Box<int>? box
});


@override $LeafCopyWith<$Res> get leaf;$BoxCopyWith<int, $Res>? get box;

}
/// @nodoc
class _$RightCopyWithImpl<$Res>
    implements $RightCopyWith<$Res> {
  _$RightCopyWithImpl(this._self, this._then);

  final Right _self;
  final $Res Function(Right) _then;

/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaf = null,Object? box = freezed,}) {
  return _then(Right(
null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf,freezed == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as Box<int>?,
  ));
}

/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of Both
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<int, $Res>? get box {
    if (_self.box == null) {
    return null;
  }

  return $BoxCopyWith<int, $Res>(_self.box!, (value) {
    return _then(_self.copyWith(box: value));
  });
}
}

// dart format on
