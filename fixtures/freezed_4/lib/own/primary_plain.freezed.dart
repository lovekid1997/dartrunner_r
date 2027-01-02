// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'primary_plain.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Inner {


/// Create a copy of Inner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InnerCopyWith<Inner> get copyWith => _$InnerCopyWithImpl<Inner>(this as Inner, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Inner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Inner&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.b, _this.b) || other.b == _this.b));
}


@override
int get hashCode {
  final _this = this as Inner;
  return Object.hash(runtimeType,_this.a,_this.b);
}

@override
String toString() {
  final _this = this as Inner;
  return 'Inner(a: ${_this.a}, b: ${_this.b})';
}


}

/// @nodoc
abstract mixin class $InnerCopyWith<$Res>  {
  factory $InnerCopyWith(Inner value, $Res Function(Inner) _then) = _$InnerCopyWithImpl;
@useResult
$Res call({
 int a, String? b
});




}
/// @nodoc
class _$InnerCopyWithImpl<$Res>
    implements $InnerCopyWith<$Res> {
  _$InnerCopyWithImpl(this._self, this._then);

  final Inner _self;
  final $Res Function(Inner) _then;

/// Create a copy of Inner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = freezed,}) {
  return _then(Inner(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
mixin _$Leaf {


/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeafCopyWith<Leaf> get copyWith => _$LeafCopyWithImpl<Leaf>(this as Leaf, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Leaf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Leaf&&(identical(other.value, _this.value) || other.value == _this.value)&&const DeepCollectionEquality().equals(other.all, _this.all));
}


@override
int get hashCode {
  final _this = this as Leaf;
  return Object.hash(runtimeType,_this.value,const DeepCollectionEquality().hash(_this.all));
}

@override
String toString() {
  final _this = this as Leaf;
  return 'Leaf(value: ${_this.value}, all: ${_this.all})';
}


}

/// @nodoc
abstract mixin class $LeafCopyWith<$Res>  {
  factory $LeafCopyWith(Leaf value, $Res Function(Leaf) _then) = _$LeafCopyWithImpl;
@useResult
$Res call({
 int value, List<int> all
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
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? all = null,}) {
  return _then(Leaf(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}



/// @nodoc
mixin _$Holder {


/// Create a copy of Holder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolderCopyWith<Holder> get copyWith => _$HolderCopyWithImpl<Holder>(this as Holder, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Holder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Holder&&(identical(other.inner, _this.inner) || other.inner == _this.inner)&&(identical(other.maybe, _this.maybe) || other.maybe == _this.maybe)&&(identical(other.leaf, _this.leaf) || other.leaf == _this.leaf)&&(identical(other.point, _this.point) || other.point == _this.point));
}


@override
int get hashCode {
  final _this = this as Holder;
  return Object.hash(runtimeType,_this.inner,_this.maybe,_this.leaf,_this.point);
}

@override
String toString() {
  final _this = this as Holder;
  return 'Holder(inner: ${_this.inner}, maybe: ${_this.maybe}, leaf: ${_this.leaf}, point: ${_this.point})';
}


}

/// @nodoc
abstract mixin class $HolderCopyWith<$Res>  {
  factory $HolderCopyWith(Holder value, $Res Function(Holder) _then) = _$HolderCopyWithImpl;
@useResult
$Res call({
 Inner inner, Inner? maybe, Leaf leaf, Point? point
});


$InnerCopyWith<$Res> get inner;$InnerCopyWith<$Res>? get maybe;$LeafCopyWith<$Res> get leaf;

}
/// @nodoc
class _$HolderCopyWithImpl<$Res>
    implements $HolderCopyWith<$Res> {
  _$HolderCopyWithImpl(this._self, this._then);

  final Holder _self;
  final $Res Function(Holder) _then;

/// Create a copy of Holder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inner = null,Object? maybe = freezed,Object? leaf = null,Object? point = freezed,}) {
  return _then(Holder(
null == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner,maybe: freezed == maybe ? _self.maybe : maybe // ignore: cast_nullable_to_non_nullable
as Inner?,leaf: null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf,point: freezed == point ? _self.point : point // ignore: cast_nullable_to_non_nullable
as Point?,
  ));
}
/// Create a copy of Holder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res> get inner {
  
  return $InnerCopyWith<$Res>(_self.inner, (value) {
    return _then(_self.copyWith(inner: value));
  });
}/// Create a copy of Holder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res>? get maybe {
    if (_self.maybe == null) {
    return null;
  }

  return $InnerCopyWith<$Res>(_self.maybe!, (value) {
    return _then(_self.copyWith(maybe: value));
  });
}/// Create a copy of Holder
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
mixin _$Docs {


/// Create a copy of Docs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocsCopyWith<Docs> get copyWith => _$DocsCopyWithImpl<Docs>(this as Docs, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Docs;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Docs&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.b, _this.b) || other.b == _this.b)&&(identical(other.c, _this.c) || other.c == _this.c));
}


@override
int get hashCode {
  final _this = this as Docs;
  return Object.hash(runtimeType,_this.a,_this.b,_this.c);
}

@override
String toString() {
  final _this = this as Docs;
  return 'Docs(a: ${_this.a}, b: ${_this.b}, c: ${_this.c})';
}


}

/// @nodoc
abstract mixin class $DocsCopyWith<$Res>  {
  factory $DocsCopyWith(Docs value, $Res Function(Docs) _then) = _$DocsCopyWithImpl;
@useResult
$Res call({
 int a,@Deprecated('old') int? b, String c
});




}
/// @nodoc
class _$DocsCopyWithImpl<$Res>
    implements $DocsCopyWith<$Res> {
  _$DocsCopyWithImpl(this._self, this._then);

  final Docs _self;
  final $Res Function(Docs) _then;

/// Create a copy of Docs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = freezed,Object? c = null,}) {
  return _then(Docs(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,b: freezed == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as int?,c: null == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
mixin _$Generic<T,S extends num> {


/// Create a copy of Generic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenericCopyWith<T, S, Generic<T, S>> get copyWith => _$GenericCopyWithImpl<T, S, Generic<T, S>>(this as Generic<T, S>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Generic<T, S>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Generic<T, S>&&const DeepCollectionEquality().equals(other.value, _this.value)&&const DeepCollectionEquality().equals(other.size, _this.size)&&const DeepCollectionEquality().equals(other.all, _this.all));
}


@override
int get hashCode {
  final _this = this as Generic<T, S>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.value),const DeepCollectionEquality().hash(_this.size),const DeepCollectionEquality().hash(_this.all));
}

@override
String toString() {
  final _this = this as Generic<T, S>;
  return 'Generic<$T, $S>(value: ${_this.value}, size: ${_this.size}, all: ${_this.all})';
}


}

/// @nodoc
abstract mixin class $GenericCopyWith<T,S extends num,$Res>  {
  factory $GenericCopyWith(Generic<T, S> value, $Res Function(Generic<T, S>) _then) = _$GenericCopyWithImpl;
@useResult
$Res call({
 T value, S? size, Map<String, T>? all
});




}
/// @nodoc
class _$GenericCopyWithImpl<T,S extends num,$Res>
    implements $GenericCopyWith<T, S, $Res> {
  _$GenericCopyWithImpl(this._self, this._then);

  final Generic<T, S> _self;
  final $Res Function(Generic<T, S>) _then;

/// Create a copy of Generic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? size = freezed,Object? all = freezed,}) {
  return _then(Generic(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as S?,all: freezed == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as Map<String, T>?,
  ));
}

}



/// @nodoc
mixin _$NoCopy {





@override
bool operator ==(Object other) {
  final _this = this as NoCopy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoCopy&&(identical(other.a, _this.a) || other.a == _this.a)&&const DeepCollectionEquality().equals(other.b, _this.b));
}


@override
int get hashCode {
  final _this = this as NoCopy;
  return Object.hash(runtimeType,_this.a,const DeepCollectionEquality().hash(_this.b));
}

@override
String toString() {
  final _this = this as NoCopy;
  return 'NoCopy(a: ${_this.a}, b: ${_this.b})';
}


}





/// @nodoc
mixin _$OnlyCopy {


/// Create a copy of OnlyCopy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlyCopyCopyWith<OnlyCopy> get copyWith => _$OnlyCopyCopyWithImpl<OnlyCopy>(this as OnlyCopy, _$identity);







}

/// @nodoc
abstract mixin class $OnlyCopyCopyWith<$Res>  {
  factory $OnlyCopyCopyWith(OnlyCopy value, $Res Function(OnlyCopy) _then) = _$OnlyCopyCopyWithImpl;
@useResult
$Res call({
 int a, double b
});




}
/// @nodoc
class _$OnlyCopyCopyWithImpl<$Res>
    implements $OnlyCopyCopyWith<$Res> {
  _$OnlyCopyCopyWithImpl(this._self, this._then);

  final OnlyCopy _self;
  final $Res Function(OnlyCopy) _then;

/// Create a copy of OnlyCopy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? b = null,}) {
  return _then(OnlyCopy(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,null == b ? _self.b : b // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}



/// @nodoc
mixin _$Functions {


/// Create a copy of Functions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FunctionsCopyWith<Functions> get copyWith => _$FunctionsCopyWithImpl<Functions>(this as Functions, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Functions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Functions&&(identical(other.f, _this.f) || other.f == _this.f)&&(identical(other.g, _this.g) || other.g == _this.g)&&const DeepCollectionEquality().equals(other.d, _this.d)&&const DeepCollectionEquality().equals(other.o, _this.o));
}


@override
int get hashCode {
  final _this = this as Functions;
  return Object.hash(runtimeType,_this.f,_this.g,const DeepCollectionEquality().hash(_this.d),const DeepCollectionEquality().hash(_this.o));
}

@override
String toString() {
  final _this = this as Functions;
  return 'Functions(f: ${_this.f}, g: ${_this.g}, d: ${_this.d}, o: ${_this.o})';
}


}

/// @nodoc
abstract mixin class $FunctionsCopyWith<$Res>  {
  factory $FunctionsCopyWith(Functions value, $Res Function(Functions) _then) = _$FunctionsCopyWithImpl;
@useResult
$Res call({
 int Function(String a)? f, void Function() g, dynamic d, Object o
});




}
/// @nodoc
class _$FunctionsCopyWithImpl<$Res>
    implements $FunctionsCopyWith<$Res> {
  _$FunctionsCopyWithImpl(this._self, this._then);

  final Functions _self;
  final $Res Function(Functions) _then;

/// Create a copy of Functions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? f = freezed,Object? g = null,Object? d = freezed,Object? o = null,}) {
  return _then(Functions(
freezed == f ? _self.f : f // ignore: cast_nullable_to_non_nullable
as int Function(String a)?,null == g ? _self.g : g // ignore: cast_nullable_to_non_nullable
as void Function(),freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as dynamic,null == o ? _self.o : o ,
  ));
}

}



/// @nodoc
mixin _$Uses {

 Inner get inner; Leaf? get leaf; Holder get holder; Point get p;
/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsesCopyWith<Uses> get copyWith => _$UsesCopyWithImpl<Uses>(this as Uses, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Uses;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Uses&&(identical(other.inner, _this.inner) || other.inner == _this.inner)&&(identical(other.leaf, _this.leaf) || other.leaf == _this.leaf)&&(identical(other.holder, _this.holder) || other.holder == _this.holder)&&(identical(other.p, _this.p) || other.p == _this.p));
}


@override
int get hashCode {
  final _this = this as Uses;
  return Object.hash(runtimeType,_this.inner,_this.leaf,_this.holder,_this.p);
}

@override
String toString() {
  final _this = this as Uses;
  return 'Uses(inner: ${_this.inner}, leaf: ${_this.leaf}, holder: ${_this.holder}, p: ${_this.p})';
}


}

/// @nodoc
abstract mixin class $UsesCopyWith<$Res>  {
  factory $UsesCopyWith(Uses value, $Res Function(Uses) _then) = _$UsesCopyWithImpl;
@useResult
$Res call({
 Inner inner, Leaf? leaf, Holder holder, Point p
});


$InnerCopyWith<$Res> get inner;$LeafCopyWith<$Res>? get leaf;$HolderCopyWith<$Res> get holder;

}
/// @nodoc
class _$UsesCopyWithImpl<$Res>
    implements $UsesCopyWith<$Res> {
  _$UsesCopyWithImpl(this._self, this._then);

  final Uses _self;
  final $Res Function(Uses) _then;

/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inner = null,Object? leaf = freezed,Object? holder = null,Object? p = null,}) {
  return _then(Uses(
null == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner,freezed == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf?,null == holder ? _self.holder : holder // ignore: cast_nullable_to_non_nullable
as Holder,p: null == p ? _self.p : p // ignore: cast_nullable_to_non_nullable
as Point,
  ));
}
/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res> get inner {
  
  return $InnerCopyWith<$Res>(_self.inner, (value) {
    return _then(_self.copyWith(inner: value));
  });
}/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get leaf {
    if (_self.leaf == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.leaf!, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HolderCopyWith<$Res> get holder {
  
  return $HolderCopyWith<$Res>(_self.holder, (value) {
    return _then(_self.copyWith(holder: value));
  });
}
}


/// Adds pattern-matching-related methods to [Uses].
extension UsesPatterns on Uses {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Uses value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Uses() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Uses value)  $default,){
final _that = this;
switch (_that) {
case _Uses():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Uses value)?  $default,){
final _that = this;
switch (_that) {
case _Uses() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Inner inner,  Leaf? leaf,  Holder holder,  Point p)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Uses() when $default != null:
return $default(_that.inner,_that.leaf,_that.holder,_that.p);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Inner inner,  Leaf? leaf,  Holder holder,  Point p)  $default,) {final _that = this;
switch (_that) {
case _Uses():
return $default(_that.inner,_that.leaf,_that.holder,_that.p);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Inner inner,  Leaf? leaf,  Holder holder,  Point p)?  $default,) {final _that = this;
switch (_that) {
case _Uses() when $default != null:
return $default(_that.inner,_that.leaf,_that.holder,_that.p);case _:
  return null;

}
}

}

/// @nodoc


class _Uses implements Uses {
  const _Uses(this.inner, this.leaf, this.holder, {this.p = const Point(1, 2)});
  

@override final  Inner inner;
@override final  Leaf? leaf;
@override final  Holder holder;
@override@JsonKey() final  Point p;

/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsesCopyWith<_Uses> get copyWith => __$UsesCopyWithImpl<_Uses>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Uses&&(identical(other.inner, inner) || other.inner == inner)&&(identical(other.leaf, leaf) || other.leaf == leaf)&&(identical(other.holder, holder) || other.holder == holder)&&(identical(other.p, p) || other.p == p));
}


@override
int get hashCode {
    return Object.hash(runtimeType,inner,leaf,holder,p);
}

@override
String toString() {
    return 'Uses(inner: $inner, leaf: $leaf, holder: $holder, p: $p)';
}


}

/// @nodoc
abstract mixin class _$UsesCopyWith<$Res> implements $UsesCopyWith<$Res> {
  factory _$UsesCopyWith(_Uses value, $Res Function(_Uses) _then) = __$UsesCopyWithImpl;
@override @useResult
$Res call({
 Inner inner, Leaf? leaf, Holder holder, Point p
});


@override $InnerCopyWith<$Res> get inner;@override $LeafCopyWith<$Res>? get leaf;@override $HolderCopyWith<$Res> get holder;

}
/// @nodoc
class __$UsesCopyWithImpl<$Res>
    implements _$UsesCopyWith<$Res> {
  __$UsesCopyWithImpl(this._self, this._then);

  final _Uses _self;
  final $Res Function(_Uses) _then;

/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inner = null,Object? leaf = freezed,Object? holder = null,Object? p = null,}) {
  return _then(_Uses(
null == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner,freezed == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf?,null == holder ? _self.holder : holder // ignore: cast_nullable_to_non_nullable
as Holder,p: null == p ? _self.p : p // ignore: cast_nullable_to_non_nullable
as Point,
  ));
}

/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res> get inner {
  
  return $InnerCopyWith<$Res>(_self.inner, (value) {
    return _then(_self.copyWith(inner: value));
  });
}/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get leaf {
    if (_self.leaf == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.leaf!, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of Uses
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HolderCopyWith<$Res> get holder {
  
  return $HolderCopyWith<$Res>(_self.holder, (value) {
    return _then(_self.copyWith(holder: value));
  });
}
}

/// @nodoc
mixin _$Many {


/// Create a copy of Many
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManyCopyWith<Many> get copyWith => _$ManyCopyWithImpl<Many>(this as Many, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Many;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Many&&(identical(other.a1, _this.a1) || other.a1 == _this.a1)&&(identical(other.a2, _this.a2) || other.a2 == _this.a2)&&(identical(other.a3, _this.a3) || other.a3 == _this.a3)&&(identical(other.a4, _this.a4) || other.a4 == _this.a4)&&(identical(other.a5, _this.a5) || other.a5 == _this.a5)&&(identical(other.a6, _this.a6) || other.a6 == _this.a6)&&(identical(other.a7, _this.a7) || other.a7 == _this.a7)&&(identical(other.a8, _this.a8) || other.a8 == _this.a8)&&(identical(other.a9, _this.a9) || other.a9 == _this.a9)&&(identical(other.a10, _this.a10) || other.a10 == _this.a10)&&(identical(other.a11, _this.a11) || other.a11 == _this.a11)&&(identical(other.a12, _this.a12) || other.a12 == _this.a12)&&(identical(other.a13, _this.a13) || other.a13 == _this.a13)&&(identical(other.a14, _this.a14) || other.a14 == _this.a14)&&(identical(other.a15, _this.a15) || other.a15 == _this.a15)&&(identical(other.a16, _this.a16) || other.a16 == _this.a16)&&(identical(other.a17, _this.a17) || other.a17 == _this.a17)&&(identical(other.a18, _this.a18) || other.a18 == _this.a18)&&(identical(other.a19, _this.a19) || other.a19 == _this.a19)&&(identical(other.a20, _this.a20) || other.a20 == _this.a20)&&(identical(other.a21, _this.a21) || other.a21 == _this.a21));
}


@override
int get hashCode {
  final _this = this as Many;
  return Object.hashAll([runtimeType,_this.a1,_this.a2,_this.a3,_this.a4,_this.a5,_this.a6,_this.a7,_this.a8,_this.a9,_this.a10,_this.a11,_this.a12,_this.a13,_this.a14,_this.a15,_this.a16,_this.a17,_this.a18,_this.a19,_this.a20,_this.a21]);
}

@override
String toString() {
  final _this = this as Many;
  return 'Many(a1: ${_this.a1}, a2: ${_this.a2}, a3: ${_this.a3}, a4: ${_this.a4}, a5: ${_this.a5}, a6: ${_this.a6}, a7: ${_this.a7}, a8: ${_this.a8}, a9: ${_this.a9}, a10: ${_this.a10}, a11: ${_this.a11}, a12: ${_this.a12}, a13: ${_this.a13}, a14: ${_this.a14}, a15: ${_this.a15}, a16: ${_this.a16}, a17: ${_this.a17}, a18: ${_this.a18}, a19: ${_this.a19}, a20: ${_this.a20}, a21: ${_this.a21})';
}


}

/// @nodoc
abstract mixin class $ManyCopyWith<$Res>  {
  factory $ManyCopyWith(Many value, $Res Function(Many) _then) = _$ManyCopyWithImpl;
@useResult
$Res call({
 int a1, int a2, int a3, int a4, int a5, int a6, int a7, int a8, int a9, int a10, int a11, int a12, int a13, int a14, int a15, int a16, int a17, int a18, int a19, int a20, int a21
});




}
/// @nodoc
class _$ManyCopyWithImpl<$Res>
    implements $ManyCopyWith<$Res> {
  _$ManyCopyWithImpl(this._self, this._then);

  final Many _self;
  final $Res Function(Many) _then;

/// Create a copy of Many
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a1 = null,Object? a2 = null,Object? a3 = null,Object? a4 = null,Object? a5 = null,Object? a6 = null,Object? a7 = null,Object? a8 = null,Object? a9 = null,Object? a10 = null,Object? a11 = null,Object? a12 = null,Object? a13 = null,Object? a14 = null,Object? a15 = null,Object? a16 = null,Object? a17 = null,Object? a18 = null,Object? a19 = null,Object? a20 = null,Object? a21 = null,}) {
  return _then(Many(
null == a1 ? _self.a1 : a1 // ignore: cast_nullable_to_non_nullable
as int,null == a2 ? _self.a2 : a2 // ignore: cast_nullable_to_non_nullable
as int,null == a3 ? _self.a3 : a3 // ignore: cast_nullable_to_non_nullable
as int,null == a4 ? _self.a4 : a4 // ignore: cast_nullable_to_non_nullable
as int,null == a5 ? _self.a5 : a5 // ignore: cast_nullable_to_non_nullable
as int,null == a6 ? _self.a6 : a6 // ignore: cast_nullable_to_non_nullable
as int,null == a7 ? _self.a7 : a7 // ignore: cast_nullable_to_non_nullable
as int,null == a8 ? _self.a8 : a8 // ignore: cast_nullable_to_non_nullable
as int,null == a9 ? _self.a9 : a9 // ignore: cast_nullable_to_non_nullable
as int,null == a10 ? _self.a10 : a10 // ignore: cast_nullable_to_non_nullable
as int,null == a11 ? _self.a11 : a11 // ignore: cast_nullable_to_non_nullable
as int,null == a12 ? _self.a12 : a12 // ignore: cast_nullable_to_non_nullable
as int,null == a13 ? _self.a13 : a13 // ignore: cast_nullable_to_non_nullable
as int,null == a14 ? _self.a14 : a14 // ignore: cast_nullable_to_non_nullable
as int,null == a15 ? _self.a15 : a15 // ignore: cast_nullable_to_non_nullable
as int,null == a16 ? _self.a16 : a16 // ignore: cast_nullable_to_non_nullable
as int,null == a17 ? _self.a17 : a17 // ignore: cast_nullable_to_non_nullable
as int,null == a18 ? _self.a18 : a18 // ignore: cast_nullable_to_non_nullable
as int,null == a19 ? _self.a19 : a19 // ignore: cast_nullable_to_non_nullable
as int,null == a20 ? _self.a20 : a20 // ignore: cast_nullable_to_non_nullable
as int,null == a21 ? _self.a21 : a21 // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc
mixin _$Defaults {


/// Create a copy of Defaults
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DefaultsCopyWith<Defaults> get copyWith => _$DefaultsCopyWithImpl<Defaults>(this as Defaults, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Defaults;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Defaults&&(identical(other.a, _this.a) || other.a == _this.a)&&(identical(other.choice, _this.choice) || other.choice == _this.choice)&&(identical(other.other, _this.other) || other.other == _this.other)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.ratio, _this.ratio) || other.ratio == _this.ratio)&&(identical(other.time, _this.time) || other.time == _this.time)&&const DeepCollectionEquality().equals(other.list, _this.list)&&const DeepCollectionEquality().equals(other.map, _this.map)&&const DeepCollectionEquality().equals(other.set, _this.set));
}


@override
int get hashCode {
  final _this = this as Defaults;
  return Object.hash(runtimeType,_this.a,_this.choice,_this.other,_this.text,_this.ratio,_this.time,const DeepCollectionEquality().hash(_this.list),const DeepCollectionEquality().hash(_this.map),const DeepCollectionEquality().hash(_this.set));
}

@override
String toString() {
  final _this = this as Defaults;
  return 'Defaults(a: ${_this.a}, choice: ${_this.choice}, other: ${_this.other}, text: ${_this.text}, ratio: ${_this.ratio}, time: ${_this.time}, list: ${_this.list}, map: ${_this.map}, set: ${_this.set})';
}


}

/// @nodoc
abstract mixin class $DefaultsCopyWith<$Res>  {
  factory $DefaultsCopyWith(Defaults value, $Res Function(Defaults) _then) = _$DefaultsCopyWithImpl;
@useResult
$Res call({
 int a, Choice choice, Choice other, String text, double ratio, Duration time, List<double> list, Map<String, List<int>> map, Set<bool> set
});




}
/// @nodoc
class _$DefaultsCopyWithImpl<$Res>
    implements $DefaultsCopyWith<$Res> {
  _$DefaultsCopyWithImpl(this._self, this._then);

  final Defaults _self;
  final $Res Function(Defaults) _then;

/// Create a copy of Defaults
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,Object? choice = null,Object? other = null,Object? text = null,Object? ratio = null,Object? time = null,Object? list = null,Object? map = null,Object? set = null,}) {
  return _then(Defaults(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,choice: null == choice ? _self.choice : choice // ignore: cast_nullable_to_non_nullable
as Choice,other: null == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as Choice,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,ratio: null == ratio ? _self.ratio : ratio // ignore: cast_nullable_to_non_nullable
as double,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Duration,list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<double>,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as Map<String, List<int>>,set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as Set<bool>,
  ));
}

}



// dart format on
