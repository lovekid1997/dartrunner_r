// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'v4_classes.dart';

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Inner&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as Inner;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as Inner;
  return 'Inner(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $InnerCopyWith<$Res>  {
  factory $InnerCopyWith(Inner value, $Res Function(Inner) _then) = _$InnerCopyWithImpl;
@useResult
$Res call({
 int value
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
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(Inner(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Inner].
extension InnerPatterns on Inner {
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
mixin _$Holder {


/// Create a copy of Holder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolderCopyWith<Holder> get copyWith => _$HolderCopyWithImpl<Holder>(this as Holder, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Holder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Holder&&(identical(other.inner, _this.inner) || other.inner == _this.inner)&&(identical(other.maybe, _this.maybe) || other.maybe == _this.maybe)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.other, _this.other) || other.other == _this.other));
}


@override
int get hashCode {
  final _this = this as Holder;
  return Object.hash(runtimeType,_this.inner,_this.maybe,const DeepCollectionEquality().hash(_this.items),_this.other);
}

@override
String toString() {
  final _this = this as Holder;
  return 'Holder(inner: ${_this.inner}, maybe: ${_this.maybe}, items: ${_this.items}, other: ${_this.other})';
}


}

/// @nodoc
abstract mixin class $HolderCopyWith<$Res>  {
  factory $HolderCopyWith(Holder value, $Res Function(Holder) _then) = _$HolderCopyWithImpl;
@useResult
$Res call({
 Inner inner, Inner? maybe, List<int> items, int other
});


$InnerCopyWith<$Res> get inner;$InnerCopyWith<$Res>? get maybe;

}
/// @nodoc
class _$HolderCopyWithImpl<$Res>
    implements $HolderCopyWith<$Res> {
  _$HolderCopyWithImpl(this._self, this._then);

  final Holder _self;
  final $Res Function(Holder) _then;

/// Create a copy of Holder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inner = null,Object? maybe = freezed,Object? items = null,Object? other = null,}) {
  return _then(Holder(
null == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner,maybe: freezed == maybe ? _self.maybe : maybe // ignore: cast_nullable_to_non_nullable
as Inner?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<int>,other: null == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as int,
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
}
}


/// Adds pattern-matching-related methods to [Holder].
extension HolderPatterns on Holder {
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
mixin _$Gaps {


/// Create a copy of Gaps
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GapsCopyWith<Gaps> get copyWith => _$GapsCopyWithImpl<Gaps>(this as Gaps, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Gaps;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Gaps&&(identical(other.second, _this.second) || other.second == _this.second)&&(identical(other.sixth, _this.sixth) || other.sixth == _this.sixth));
}


@override
int get hashCode {
  final _this = this as Gaps;
  return Object.hash(runtimeType,_this.second,_this.sixth);
}

@override
String toString() {
  final _this = this as Gaps;
  return 'Gaps(second: ${_this.second}, sixth: ${_this.sixth})';
}


}

/// @nodoc
abstract mixin class $GapsCopyWith<$Res>  {
  factory $GapsCopyWith(Gaps value, $Res Function(Gaps) _then) = _$GapsCopyWithImpl;
@useResult
$Res call({
 int second, double sixth
});




}
/// @nodoc
class _$GapsCopyWithImpl<$Res>
    implements $GapsCopyWith<$Res> {
  _$GapsCopyWithImpl(this._self, this._then);

  final Gaps _self;
  final $Res Function(Gaps) _then;

/// Create a copy of Gaps
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? second = null,Object? sixth = null,}) {
  return _then(Gaps(
3,null == second ? _self.second : second // ignore: cast_nullable_to_non_nullable
as int,true,'x',null,null == sixth ? _self.sixth : sixth // ignore: cast_nullable_to_non_nullable
as double,2.0,null,
  ));
}

}


/// Adds pattern-matching-related methods to [Gaps].
extension GapsPatterns on Gaps {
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
