// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'common_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Common {

 num get number; Pet get pet; List<Pet> get pets; String? get text; Names get names; exported.Shape get shape; Ids get ids;
/// Create a copy of Common
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommonCopyWith<Common> get copyWith => _$CommonCopyWithImpl<Common>(this as Common, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Common;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Common&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.pet, _this.pet) || other.pet == _this.pet)&&const DeepCollectionEquality().equals(other.pets, _this.pets)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.names, _this.names)&&(identical(other.shape, _this.shape) || other.shape == _this.shape)&&const DeepCollectionEquality().equals(other.ids, _this.ids));
}


@override
int get hashCode {
  final _this = this as Common;
  return Object.hash(runtimeType,_this.number,_this.pet,const DeepCollectionEquality().hash(_this.pets),_this.text,const DeepCollectionEquality().hash(_this.names),_this.shape,const DeepCollectionEquality().hash(_this.ids));
}

@override
String toString() {
  final _this = this as Common;
  return 'Common(number: ${_this.number}, pet: ${_this.pet}, pets: ${_this.pets}, text: ${_this.text}, names: ${_this.names}, shape: ${_this.shape}, ids: ${_this.ids})';
}


}

/// @nodoc
abstract mixin class $CommonCopyWith<$Res>  {
  factory $CommonCopyWith(Common value, $Res Function(Common) _then) = _$CommonCopyWithImpl;
@useResult
$Res call({
 String text, Names names, exported.Shape shape, Ids ids
});




}
/// @nodoc
class _$CommonCopyWithImpl<$Res>
    implements $CommonCopyWith<$Res> {
  _$CommonCopyWithImpl(this._self, this._then);

  final Common _self;
  final $Res Function(Common) _then;

/// Create a copy of Common
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? names = null,Object? shape = null,Object? ids = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text! : text // ignore: cast_nullable_to_non_nullable
as String,names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as Names,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as exported.Shape,ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as Ids,
  ));
}

}


/// Adds pattern-matching-related methods to [Common].
extension CommonPatterns on Common {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CommonA value)?  a,TResult Function( CommonB value)?  b,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CommonA() when a != null:
return a(_that);case CommonB() when b != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CommonA value)  a,required TResult Function( CommonB value)  b,}){
final _that = this;
switch (_that) {
case CommonA():
return a(_that);case CommonB():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CommonA value)?  a,TResult? Function( CommonB value)?  b,}){
final _that = this;
switch (_that) {
case CommonA() when a != null:
return a(_that);case CommonB() when b != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int number,  Dog pet,  List<Dog> pets,  String? text,  Names names,  exported.Shape shape,  int onlyA,  Ids ids)?  a,TResult Function( double number,  Cat pet,  List<Cat> pets,  String text,  Names names,  exported.Shape shape,  Ids ids)?  b,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CommonA() when a != null:
return a(_that.number,_that.pet,_that.pets,_that.text,_that.names,_that.shape,_that.onlyA,_that.ids);case CommonB() when b != null:
return b(_that.number,_that.pet,_that.pets,_that.text,_that.names,_that.shape,_that.ids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int number,  Dog pet,  List<Dog> pets,  String? text,  Names names,  exported.Shape shape,  int onlyA,  Ids ids)  a,required TResult Function( double number,  Cat pet,  List<Cat> pets,  String text,  Names names,  exported.Shape shape,  Ids ids)  b,}) {final _that = this;
switch (_that) {
case CommonA():
return a(_that.number,_that.pet,_that.pets,_that.text,_that.names,_that.shape,_that.onlyA,_that.ids);case CommonB():
return b(_that.number,_that.pet,_that.pets,_that.text,_that.names,_that.shape,_that.ids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int number,  Dog pet,  List<Dog> pets,  String? text,  Names names,  exported.Shape shape,  int onlyA,  Ids ids)?  a,TResult? Function( double number,  Cat pet,  List<Cat> pets,  String text,  Names names,  exported.Shape shape,  Ids ids)?  b,}) {final _that = this;
switch (_that) {
case CommonA() when a != null:
return a(_that.number,_that.pet,_that.pets,_that.text,_that.names,_that.shape,_that.onlyA,_that.ids);case CommonB() when b != null:
return b(_that.number,_that.pet,_that.pets,_that.text,_that.names,_that.shape,_that.ids);case _:
  return null;

}
}

}

/// @nodoc


class CommonA implements Common {
  const CommonA({required this.number, required this.pet, required  List<Dog> pets, required this.text, required  Names names, required this.shape, required this.onlyA, required this.ids}): _pets = pets,_names = names;
  

@override final  int number;
@override final  Dog pet;
 final  List<Dog> _pets;
@override List<Dog> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}

@override final  String? text;
 final  Names _names;
@override Names get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}

@override final  exported.Shape shape;
 final  int onlyA;
@override final  Ids ids;

/// Create a copy of Common
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommonACopyWith<CommonA> get copyWith => _$CommonACopyWithImpl<CommonA>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommonA&&(identical(other.number, number) || other.number == number)&&(identical(other.pet, pet) || other.pet == pet)&&const DeepCollectionEquality().equals(other.pets, _pets)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.names, _names)&&(identical(other.shape, shape) || other.shape == shape)&&(identical(other.onlyA, onlyA) || other.onlyA == onlyA)&&const DeepCollectionEquality().equals(other.ids, ids));
}


@override
int get hashCode {
    return Object.hash(runtimeType,number,pet,const DeepCollectionEquality().hash(_pets),text,const DeepCollectionEquality().hash(_names),shape,onlyA,const DeepCollectionEquality().hash(ids));
}

@override
String toString() {
    return 'Common.a(number: $number, pet: $pet, pets: $pets, text: $text, names: $names, shape: $shape, onlyA: $onlyA, ids: $ids)';
}


}

/// @nodoc
abstract mixin class $CommonACopyWith<$Res> implements $CommonCopyWith<$Res> {
  factory $CommonACopyWith(CommonA value, $Res Function(CommonA) _then) = _$CommonACopyWithImpl;
@override @useResult
$Res call({
 int number, Dog pet, List<Dog> pets, String? text, Names names, exported.Shape shape, int onlyA, Ids ids
});




}
/// @nodoc
class _$CommonACopyWithImpl<$Res>
    implements $CommonACopyWith<$Res> {
  _$CommonACopyWithImpl(this._self, this._then);

  final CommonA _self;
  final $Res Function(CommonA) _then;

/// Create a copy of Common
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? number = null,Object? pet = null,Object? pets = null,Object? text = freezed,Object? names = null,Object? shape = null,Object? onlyA = null,Object? ids = null,}) {
  return _then(CommonA(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as Dog,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<Dog>,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as Names,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as exported.Shape,onlyA: null == onlyA ? _self.onlyA : onlyA // ignore: cast_nullable_to_non_nullable
as int,ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as Ids,
  ));
}


}

/// @nodoc


class CommonB implements Common {
  const CommonB({required this.number, required this.pet, required  List<Cat> pets, required this.text, required  Names names, required this.shape, required this.ids}): _pets = pets,_names = names;
  

@override final  double number;
@override final  Cat pet;
 final  List<Cat> _pets;
@override List<Cat> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}

@override final  String text;
 final  Names _names;
@override Names get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}

@override final  exported.Shape shape;
@override final  Ids ids;

/// Create a copy of Common
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommonBCopyWith<CommonB> get copyWith => _$CommonBCopyWithImpl<CommonB>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommonB&&(identical(other.number, number) || other.number == number)&&(identical(other.pet, pet) || other.pet == pet)&&const DeepCollectionEquality().equals(other.pets, _pets)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.names, _names)&&(identical(other.shape, shape) || other.shape == shape)&&const DeepCollectionEquality().equals(other.ids, ids));
}


@override
int get hashCode {
    return Object.hash(runtimeType,number,pet,const DeepCollectionEquality().hash(_pets),text,const DeepCollectionEquality().hash(_names),shape,const DeepCollectionEquality().hash(ids));
}

@override
String toString() {
    return 'Common.b(number: $number, pet: $pet, pets: $pets, text: $text, names: $names, shape: $shape, ids: $ids)';
}


}

/// @nodoc
abstract mixin class $CommonBCopyWith<$Res> implements $CommonCopyWith<$Res> {
  factory $CommonBCopyWith(CommonB value, $Res Function(CommonB) _then) = _$CommonBCopyWithImpl;
@override @useResult
$Res call({
 double number, Cat pet, List<Cat> pets, String text, Names names, exported.Shape shape, Ids ids
});




}
/// @nodoc
class _$CommonBCopyWithImpl<$Res>
    implements $CommonBCopyWith<$Res> {
  _$CommonBCopyWithImpl(this._self, this._then);

  final CommonB _self;
  final $Res Function(CommonB) _then;

/// Create a copy of Common
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? number = null,Object? pet = null,Object? pets = null,Object? text = null,Object? names = null,Object? shape = null,Object? ids = null,}) {
  return _then(CommonB(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as double,pet: null == pet ? _self.pet : pet // ignore: cast_nullable_to_non_nullable
as Cat,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<Cat>,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as Names,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as exported.Shape,ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as Ids,
  ));
}


}

/// @nodoc
mixin _$Plain {

 int get a;
/// Create a copy of Plain
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlainCopyWith<Plain> get copyWith => _$PlainCopyWithImpl<Plain>(this as Plain, _$identity);







}

/// @nodoc
abstract mixin class $PlainCopyWith<$Res>  {
  factory $PlainCopyWith(Plain value, $Res Function(Plain) _then) = _$PlainCopyWithImpl;
@useResult
$Res call({
 int a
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
@pragma('vm:prefer-inline') @override $Res call({Object? a = null,}) {
  return _then(Plain(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Plain value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Plain() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Plain value)  $default,){
final _that = this;
switch (_that) {
case _Plain():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Plain value)?  $default,){
final _that = this;
switch (_that) {
case _Plain() when $default != null:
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
case _Plain() when $default != null:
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
case _Plain():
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
case _Plain() when $default != null:
return $default(_that.a);case _:
  return null;

}
}

}

/// @nodoc


class _Plain implements Plain {
  const _Plain(this.a);
  

@override final  int a;

/// Create a copy of Plain
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlainCopyWith<_Plain> get copyWith => __$PlainCopyWithImpl<_Plain>(this, _$identity);







}

/// @nodoc
abstract mixin class _$PlainCopyWith<$Res> implements $PlainCopyWith<$Res> {
  factory _$PlainCopyWith(_Plain value, $Res Function(_Plain) _then) = __$PlainCopyWithImpl;
@override @useResult
$Res call({
 int a
});




}
/// @nodoc
class __$PlainCopyWithImpl<$Res>
    implements _$PlainCopyWith<$Res> {
  __$PlainCopyWithImpl(this._self, this._then);

  final _Plain _self;
  final $Res Function(_Plain) _then;

/// Create a copy of Plain
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? a = null,}) {
  return _then(_Plain(
null == a ? _self.a : a // ignore: cast_nullable_to_non_nullable
as int,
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _One value)?  one,TResult Function( _Two value)?  two,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _One() when one != null:
return one(_that);case _Two() when two != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _One value)  one,required TResult Function( _Two value)  two,}){
final _that = this;
switch (_that) {
case _One():
return one(_that);case _Two():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _One value)?  one,TResult? Function( _Two value)?  two,}){
final _that = this;
switch (_that) {
case _One() when one != null:
return one(_that);case _Two() when two != null:
return two(_that);case _:
  return null;

}
}

}

/// @nodoc


class _One implements NoCopy {
  const _One(this.a);
  

@override final  int a;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _One&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'NoCopy.one(a: $a)';
}


}




/// @nodoc


class _Two implements NoCopy {
  const _Two(this.a);
  

@override final  int a;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Two&&(identical(other.a, a) || other.a == a));
}


@override
int get hashCode {
    return Object.hash(runtimeType,a);
}

@override
String toString() {
    return 'NoCopy.two(a: $a)';
}


}




/// @nodoc
mixin _$Mutable {

 String get name; set name(String value); int get id; set id(int value); List<int>? get l; set l(List<int>? value);
/// Create a copy of Mutable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MutableCopyWith<Mutable> get copyWith => _$MutableCopyWithImpl<Mutable>(this as Mutable, _$identity);





@override
String toString() {
  final _this = this as Mutable;
  return 'Mutable(name: ${_this.name}, id: ${_this.id}, l: ${_this.l})';
}


}

/// @nodoc
abstract mixin class $MutableCopyWith<$Res>  {
  factory $MutableCopyWith(Mutable value, $Res Function(Mutable) _then) = _$MutableCopyWithImpl;
@useResult
$Res call({
 String name, int id, List<int>? l
});




}
/// @nodoc
class _$MutableCopyWithImpl<$Res>
    implements $MutableCopyWith<$Res> {
  _$MutableCopyWithImpl(this._self, this._then);

  final Mutable _self;
  final $Res Function(Mutable) _then;

/// Create a copy of Mutable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? id = null,Object? l = freezed,}) {
  return _then(Mutable(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,l: freezed == l ? _self.l : l // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Mutable].
extension MutablePatterns on Mutable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Mutable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Mutable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Mutable value)  $default,){
final _that = this;
switch (_that) {
case _Mutable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Mutable value)?  $default,){
final _that = this;
switch (_that) {
case _Mutable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int id,  List<int>? l)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Mutable() when $default != null:
return $default(_that.name,_that.id,_that.l);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int id,  List<int>? l)  $default,) {final _that = this;
switch (_that) {
case _Mutable():
return $default(_that.name,_that.id,_that.l);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int id,  List<int>? l)?  $default,) {final _that = this;
switch (_that) {
case _Mutable() when $default != null:
return $default(_that.name,_that.id,_that.l);case _:
  return null;

}
}

}

/// @nodoc


class _Mutable implements Mutable {
   _Mutable({required this.name, required this.id, this.l});
  

@override  String name;
@override  int id;
@override  List<int>? l;

/// Create a copy of Mutable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MutableCopyWith<_Mutable> get copyWith => __$MutableCopyWithImpl<_Mutable>(this, _$identity);





@override
String toString() {
    return 'Mutable(name: $name, id: $id, l: $l)';
}


}

/// @nodoc
abstract mixin class _$MutableCopyWith<$Res> implements $MutableCopyWith<$Res> {
  factory _$MutableCopyWith(_Mutable value, $Res Function(_Mutable) _then) = __$MutableCopyWithImpl;
@override @useResult
$Res call({
 String name, int id, List<int>? l
});




}
/// @nodoc
class __$MutableCopyWithImpl<$Res>
    implements _$MutableCopyWith<$Res> {
  __$MutableCopyWithImpl(this._self, this._then);

  final _Mutable _self;
  final $Res Function(_Mutable) _then;

/// Create a copy of Mutable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? id = null,Object? l = freezed,}) {
  return _then(_Mutable(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,l: freezed == l ? _self.l : l // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}


}

/// @nodoc
mixin _$Generic<T extends Object,K> {

 List<T> get items; K? get key;
/// Create a copy of Generic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenericCopyWith<T, K, Generic<T, K>> get copyWith => _$GenericCopyWithImpl<T, K, Generic<T, K>>(this as Generic<T, K>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Generic<T, K>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Generic<T, K>&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.key, _this.key));
}


@override
int get hashCode {
  final _this = this as Generic<T, K>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.key));
}

@override
String toString() {
  final _this = this as Generic<T, K>;
  return 'Generic<$T, $K>(items: ${_this.items}, key: ${_this.key})';
}


}

/// @nodoc
abstract mixin class $GenericCopyWith<T extends Object,K,$Res>  {
  factory $GenericCopyWith(Generic<T, K> value, $Res Function(Generic<T, K>) _then) = _$GenericCopyWithImpl;
@useResult
$Res call({
 List<T> items, K? key
});




}
/// @nodoc
class _$GenericCopyWithImpl<T extends Object,K,$Res>
    implements $GenericCopyWith<T, K, $Res> {
  _$GenericCopyWithImpl(this._self, this._then);

  final Generic<T, K> _self;
  final $Res Function(Generic<T, K>) _then;

/// Create a copy of Generic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? key = freezed,}) {
  return _then(Generic(
null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as K?,
  ));
}

}


/// Adds pattern-matching-related methods to [Generic].
extension GenericPatterns<T extends Object,K> on Generic<T, K> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Generic<T, K> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Generic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Generic<T, K> value)  $default,){
final _that = this;
switch (_that) {
case _Generic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Generic<T, K> value)?  $default,){
final _that = this;
switch (_that) {
case _Generic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  K? key)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Generic() when $default != null:
return $default(_that.items,_that.key);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  K? key)  $default,) {final _that = this;
switch (_that) {
case _Generic():
return $default(_that.items,_that.key);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  K? key)?  $default,) {final _that = this;
switch (_that) {
case _Generic() when $default != null:
return $default(_that.items,_that.key);case _:
  return null;

}
}

}

/// @nodoc


class _Generic<T extends Object,K> implements Generic<T, K>, Animal {
  const _Generic( List<T> items, {this.key}): assert(items.isNotEmpty, 'no items'),_items = items;
  

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  K? key;

/// Create a copy of Generic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenericCopyWith<T, K, _Generic<T, K>> get copyWith => __$GenericCopyWithImpl<T, K, _Generic<T, K>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Generic<T, K>&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.key, key));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(key));
}

@override
String toString() {
    return 'Generic<$T, $K>(items: $items, key: $key)';
}


}

/// @nodoc
abstract mixin class _$GenericCopyWith<T extends Object,K,$Res> implements $GenericCopyWith<T, K, $Res> {
  factory _$GenericCopyWith(_Generic<T, K> value, $Res Function(_Generic<T, K>) _then) = __$GenericCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, K? key
});




}
/// @nodoc
class __$GenericCopyWithImpl<T extends Object,K,$Res>
    implements _$GenericCopyWith<T, K, $Res> {
  __$GenericCopyWithImpl(this._self, this._then);

  final _Generic<T, K> _self;
  final $Res Function(_Generic<T, K>) _then;

/// Create a copy of Generic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? key = freezed,}) {
  return _then(_Generic<T, K>(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as K?,
  ));
}


}

// dart format on
