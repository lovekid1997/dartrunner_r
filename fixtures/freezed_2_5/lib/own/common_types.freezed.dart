// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'common_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Common {
  num get number => throw _privateConstructorUsedError;
  Pet get pet => throw _privateConstructorUsedError;
  List<Pet> get pets => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  List<String> get names => throw _privateConstructorUsedError;
  exported.Shape get shape => throw _privateConstructorUsedError;
  Ids get ids => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)
        a,
    required TResult Function(double number, Cat pet, List<Cat> pets,
            String text, List<String> names, exported.Shape shape, Ids ids)
        b,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)?
        a,
    TResult? Function(double number, Cat pet, List<Cat> pets, String text,
            List<String> names, exported.Shape shape, Ids ids)?
        b,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)?
        a,
    TResult Function(double number, Cat pet, List<Cat> pets, String text,
            List<String> names, exported.Shape shape, Ids ids)?
        b,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CommonA value) a,
    required TResult Function(CommonB value) b,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CommonA value)? a,
    TResult? Function(CommonB value)? b,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CommonA value)? a,
    TResult Function(CommonB value)? b,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CommonCopyWith<Common> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommonCopyWith<$Res> {
  factory $CommonCopyWith(Common value, $Res Function(Common) then) =
      _$CommonCopyWithImpl<$Res, Common>;
  @useResult
  $Res call({String text, List<String> names, exported.Shape shape, Ids ids});
}

/// @nodoc
class _$CommonCopyWithImpl<$Res, $Val extends Common>
    implements $CommonCopyWith<$Res> {
  _$CommonCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? names = null,
    Object? shape = null,
    Object? ids = null,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text!
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      names: null == names
          ? _value.names
          : names // ignore: cast_nullable_to_non_nullable
              as List<String>,
      shape: null == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as exported.Shape,
      ids: null == ids
          ? _value.ids
          : ids // ignore: cast_nullable_to_non_nullable
              as Ids,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommonAImplCopyWith<$Res> implements $CommonCopyWith<$Res> {
  factory _$$CommonAImplCopyWith(
          _$CommonAImpl value, $Res Function(_$CommonAImpl) then) =
      __$$CommonAImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int number,
      Dog pet,
      List<Dog> pets,
      String? text,
      List<String> names,
      exported.Shape shape,
      int onlyA,
      Ids ids});
}

/// @nodoc
class __$$CommonAImplCopyWithImpl<$Res>
    extends _$CommonCopyWithImpl<$Res, _$CommonAImpl>
    implements _$$CommonAImplCopyWith<$Res> {
  __$$CommonAImplCopyWithImpl(
      _$CommonAImpl _value, $Res Function(_$CommonAImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? pet = null,
    Object? pets = null,
    Object? text = freezed,
    Object? names = null,
    Object? shape = null,
    Object? onlyA = null,
    Object? ids = null,
  }) {
    return _then(_$CommonAImpl(
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as int,
      pet: null == pet
          ? _value.pet
          : pet // ignore: cast_nullable_to_non_nullable
              as Dog,
      pets: null == pets
          ? _value._pets
          : pets // ignore: cast_nullable_to_non_nullable
              as List<Dog>,
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      names: null == names
          ? _value._names
          : names // ignore: cast_nullable_to_non_nullable
              as List<String>,
      shape: null == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as exported.Shape,
      onlyA: null == onlyA
          ? _value.onlyA
          : onlyA // ignore: cast_nullable_to_non_nullable
              as int,
      ids: null == ids
          ? _value.ids
          : ids // ignore: cast_nullable_to_non_nullable
              as Ids,
    ));
  }
}

/// @nodoc

class _$CommonAImpl implements CommonA {
  const _$CommonAImpl(
      {required this.number,
      required this.pet,
      required final List<Dog> pets,
      required this.text,
      required final List<String> names,
      required this.shape,
      required this.onlyA,
      required this.ids})
      : _pets = pets,
        _names = names;

  @override
  final int number;
  @override
  final Dog pet;
  final List<Dog> _pets;
  @override
  List<Dog> get pets {
    if (_pets is EqualUnmodifiableListView) return _pets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pets);
  }

  @override
  final String? text;
  final List<String> _names;
  @override
  List<String> get names {
    if (_names is EqualUnmodifiableListView) return _names;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_names);
  }

  @override
  final exported.Shape shape;
  @override
  final int onlyA;
  @override
  final Ids ids;

  @override
  String toString() {
    return 'Common.a(number: $number, pet: $pet, pets: $pets, text: $text, names: $names, shape: $shape, onlyA: $onlyA, ids: $ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommonAImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.pet, pet) || other.pet == pet) &&
            const DeepCollectionEquality().equals(other._pets, _pets) &&
            (identical(other.text, text) || other.text == text) &&
            const DeepCollectionEquality().equals(other._names, _names) &&
            (identical(other.shape, shape) || other.shape == shape) &&
            (identical(other.onlyA, onlyA) || other.onlyA == onlyA) &&
            const DeepCollectionEquality().equals(other.ids, ids));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      number,
      pet,
      const DeepCollectionEquality().hash(_pets),
      text,
      const DeepCollectionEquality().hash(_names),
      shape,
      onlyA,
      const DeepCollectionEquality().hash(ids));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommonAImplCopyWith<_$CommonAImpl> get copyWith =>
      __$$CommonAImplCopyWithImpl<_$CommonAImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)
        a,
    required TResult Function(double number, Cat pet, List<Cat> pets,
            String text, List<String> names, exported.Shape shape, Ids ids)
        b,
  }) {
    return a(number, pet, pets, text, names, shape, onlyA, ids);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)?
        a,
    TResult? Function(double number, Cat pet, List<Cat> pets, String text,
            List<String> names, exported.Shape shape, Ids ids)?
        b,
  }) {
    return a?.call(number, pet, pets, text, names, shape, onlyA, ids);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)?
        a,
    TResult Function(double number, Cat pet, List<Cat> pets, String text,
            List<String> names, exported.Shape shape, Ids ids)?
        b,
    required TResult orElse(),
  }) {
    if (a != null) {
      return a(number, pet, pets, text, names, shape, onlyA, ids);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CommonA value) a,
    required TResult Function(CommonB value) b,
  }) {
    return a(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CommonA value)? a,
    TResult? Function(CommonB value)? b,
  }) {
    return a?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CommonA value)? a,
    TResult Function(CommonB value)? b,
    required TResult orElse(),
  }) {
    if (a != null) {
      return a(this);
    }
    return orElse();
  }
}

abstract class CommonA implements Common {
  const factory CommonA(
      {required final int number,
      required final Dog pet,
      required final List<Dog> pets,
      required final String? text,
      required final List<String> names,
      required final exported.Shape shape,
      required final int onlyA,
      required final Ids ids}) = _$CommonAImpl;

  @override
  int get number;
  @override
  Dog get pet;
  @override
  List<Dog> get pets;
  @override
  String? get text;
  @override
  List<String> get names;
  @override
  exported.Shape get shape;
  int get onlyA;
  @override
  Ids get ids;
  @override
  @JsonKey(ignore: true)
  _$$CommonAImplCopyWith<_$CommonAImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CommonBImplCopyWith<$Res> implements $CommonCopyWith<$Res> {
  factory _$$CommonBImplCopyWith(
          _$CommonBImpl value, $Res Function(_$CommonBImpl) then) =
      __$$CommonBImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double number,
      Cat pet,
      List<Cat> pets,
      String text,
      List<String> names,
      exported.Shape shape,
      Ids ids});
}

/// @nodoc
class __$$CommonBImplCopyWithImpl<$Res>
    extends _$CommonCopyWithImpl<$Res, _$CommonBImpl>
    implements _$$CommonBImplCopyWith<$Res> {
  __$$CommonBImplCopyWithImpl(
      _$CommonBImpl _value, $Res Function(_$CommonBImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? pet = null,
    Object? pets = null,
    Object? text = null,
    Object? names = null,
    Object? shape = null,
    Object? ids = null,
  }) {
    return _then(_$CommonBImpl(
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as double,
      pet: null == pet
          ? _value.pet
          : pet // ignore: cast_nullable_to_non_nullable
              as Cat,
      pets: null == pets
          ? _value._pets
          : pets // ignore: cast_nullable_to_non_nullable
              as List<Cat>,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      names: null == names
          ? _value._names
          : names // ignore: cast_nullable_to_non_nullable
              as List<String>,
      shape: null == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as exported.Shape,
      ids: null == ids
          ? _value.ids
          : ids // ignore: cast_nullable_to_non_nullable
              as Ids,
    ));
  }
}

/// @nodoc

class _$CommonBImpl implements CommonB {
  const _$CommonBImpl(
      {required this.number,
      required this.pet,
      required final List<Cat> pets,
      required this.text,
      required final List<String> names,
      required this.shape,
      required this.ids})
      : _pets = pets,
        _names = names;

  @override
  final double number;
  @override
  final Cat pet;
  final List<Cat> _pets;
  @override
  List<Cat> get pets {
    if (_pets is EqualUnmodifiableListView) return _pets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pets);
  }

  @override
  final String text;
  final List<String> _names;
  @override
  List<String> get names {
    if (_names is EqualUnmodifiableListView) return _names;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_names);
  }

  @override
  final exported.Shape shape;
  @override
  final Ids ids;

  @override
  String toString() {
    return 'Common.b(number: $number, pet: $pet, pets: $pets, text: $text, names: $names, shape: $shape, ids: $ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommonBImpl &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.pet, pet) || other.pet == pet) &&
            const DeepCollectionEquality().equals(other._pets, _pets) &&
            (identical(other.text, text) || other.text == text) &&
            const DeepCollectionEquality().equals(other._names, _names) &&
            (identical(other.shape, shape) || other.shape == shape) &&
            const DeepCollectionEquality().equals(other.ids, ids));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      number,
      pet,
      const DeepCollectionEquality().hash(_pets),
      text,
      const DeepCollectionEquality().hash(_names),
      shape,
      const DeepCollectionEquality().hash(ids));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommonBImplCopyWith<_$CommonBImpl> get copyWith =>
      __$$CommonBImplCopyWithImpl<_$CommonBImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)
        a,
    required TResult Function(double number, Cat pet, List<Cat> pets,
            String text, List<String> names, exported.Shape shape, Ids ids)
        b,
  }) {
    return b(number, pet, pets, text, names, shape, ids);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)?
        a,
    TResult? Function(double number, Cat pet, List<Cat> pets, String text,
            List<String> names, exported.Shape shape, Ids ids)?
        b,
  }) {
    return b?.call(number, pet, pets, text, names, shape, ids);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int number, Dog pet, List<Dog> pets, String? text,
            List<String> names, exported.Shape shape, int onlyA, Ids ids)?
        a,
    TResult Function(double number, Cat pet, List<Cat> pets, String text,
            List<String> names, exported.Shape shape, Ids ids)?
        b,
    required TResult orElse(),
  }) {
    if (b != null) {
      return b(number, pet, pets, text, names, shape, ids);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CommonA value) a,
    required TResult Function(CommonB value) b,
  }) {
    return b(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CommonA value)? a,
    TResult? Function(CommonB value)? b,
  }) {
    return b?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CommonA value)? a,
    TResult Function(CommonB value)? b,
    required TResult orElse(),
  }) {
    if (b != null) {
      return b(this);
    }
    return orElse();
  }
}

abstract class CommonB implements Common {
  const factory CommonB(
      {required final double number,
      required final Cat pet,
      required final List<Cat> pets,
      required final String text,
      required final List<String> names,
      required final exported.Shape shape,
      required final Ids ids}) = _$CommonBImpl;

  @override
  double get number;
  @override
  Cat get pet;
  @override
  List<Cat> get pets;
  @override
  String get text;
  @override
  List<String> get names;
  @override
  exported.Shape get shape;
  @override
  Ids get ids;
  @override
  @JsonKey(ignore: true)
  _$$CommonBImplCopyWith<_$CommonBImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Plain {
  int get a => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PlainCopyWith<Plain> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlainCopyWith<$Res> {
  factory $PlainCopyWith(Plain value, $Res Function(Plain) then) =
      _$PlainCopyWithImpl<$Res, Plain>;
  @useResult
  $Res call({int a});
}

/// @nodoc
class _$PlainCopyWithImpl<$Res, $Val extends Plain>
    implements $PlainCopyWith<$Res> {
  _$PlainCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
  }) {
    return _then(_value.copyWith(
      a: null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlainImplCopyWith<$Res> implements $PlainCopyWith<$Res> {
  factory _$$PlainImplCopyWith(
          _$PlainImpl value, $Res Function(_$PlainImpl) then) =
      __$$PlainImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int a});
}

/// @nodoc
class __$$PlainImplCopyWithImpl<$Res>
    extends _$PlainCopyWithImpl<$Res, _$PlainImpl>
    implements _$$PlainImplCopyWith<$Res> {
  __$$PlainImplCopyWithImpl(
      _$PlainImpl _value, $Res Function(_$PlainImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
  }) {
    return _then(_$PlainImpl(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$PlainImpl implements _Plain {
  const _$PlainImpl(this.a);

  @override
  final int a;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlainImplCopyWith<_$PlainImpl> get copyWith =>
      __$$PlainImplCopyWithImpl<_$PlainImpl>(this, _$identity);
}

abstract class _Plain implements Plain {
  const factory _Plain(final int a) = _$PlainImpl;

  @override
  int get a;
  @override
  @JsonKey(ignore: true)
  _$$PlainImplCopyWith<_$PlainImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$NoCopy {
  int get a => throw _privateConstructorUsedError;

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_One value) one,
    required TResult Function(_Two value) two,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_One value)? one,
    TResult? Function(_Two value)? two,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_One value)? one,
    TResult Function(_Two value)? two,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc

class _$OneImpl implements _One {
  const _$OneImpl(this.a);

  @override
  final int a;

  @override
  String toString() {
    return 'NoCopy.one(a: $a)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OneImpl &&
            (identical(other.a, a) || other.a == a));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a);

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_One value) one,
    required TResult Function(_Two value) two,
  }) {
    return one(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_One value)? one,
    TResult? Function(_Two value)? two,
  }) {
    return one?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_One value)? one,
    TResult Function(_Two value)? two,
    required TResult orElse(),
  }) {
    if (one != null) {
      return one(this);
    }
    return orElse();
  }
}

abstract class _One implements NoCopy {
  const factory _One(final int a) = _$OneImpl;

  @override
  int get a;
}

/// @nodoc

class _$TwoImpl implements _Two {
  const _$TwoImpl(this.a);

  @override
  final int a;

  @override
  String toString() {
    return 'NoCopy.two(a: $a)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TwoImpl &&
            (identical(other.a, a) || other.a == a));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a);

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_One value) one,
    required TResult Function(_Two value) two,
  }) {
    return two(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_One value)? one,
    TResult? Function(_Two value)? two,
  }) {
    return two?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_One value)? one,
    TResult Function(_Two value)? two,
    required TResult orElse(),
  }) {
    if (two != null) {
      return two(this);
    }
    return orElse();
  }
}

abstract class _Two implements NoCopy {
  const factory _Two(final int a) = _$TwoImpl;

  @override
  int get a;
}

/// @nodoc
mixin _$Mutable {
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  List<int>? get l => throw _privateConstructorUsedError;
  set l(List<int>? value) => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $MutableCopyWith<Mutable> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MutableCopyWith<$Res> {
  factory $MutableCopyWith(Mutable value, $Res Function(Mutable) then) =
      _$MutableCopyWithImpl<$Res, Mutable>;
  @useResult
  $Res call({String name, int id, List<int>? l});
}

/// @nodoc
class _$MutableCopyWithImpl<$Res, $Val extends Mutable>
    implements $MutableCopyWith<$Res> {
  _$MutableCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? id = null,
    Object? l = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      l: freezed == l
          ? _value.l
          : l // ignore: cast_nullable_to_non_nullable
              as List<int>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MutableImplCopyWith<$Res> implements $MutableCopyWith<$Res> {
  factory _$$MutableImplCopyWith(
          _$MutableImpl value, $Res Function(_$MutableImpl) then) =
      __$$MutableImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int id, List<int>? l});
}

/// @nodoc
class __$$MutableImplCopyWithImpl<$Res>
    extends _$MutableCopyWithImpl<$Res, _$MutableImpl>
    implements _$$MutableImplCopyWith<$Res> {
  __$$MutableImplCopyWithImpl(
      _$MutableImpl _value, $Res Function(_$MutableImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? id = null,
    Object? l = freezed,
  }) {
    return _then(_$MutableImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      l: freezed == l
          ? _value.l
          : l // ignore: cast_nullable_to_non_nullable
              as List<int>?,
    ));
  }
}

/// @nodoc

class _$MutableImpl implements _Mutable {
  _$MutableImpl({required this.name, required this.id, this.l});

  @override
  String name;
  @override
  final int id;
  @override
  List<int>? l;

  @override
  String toString() {
    return 'Mutable(name: $name, id: $id, l: $l)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MutableImplCopyWith<_$MutableImpl> get copyWith =>
      __$$MutableImplCopyWithImpl<_$MutableImpl>(this, _$identity);
}

abstract class _Mutable implements Mutable {
  factory _Mutable(
      {required String name,
      required final int id,
      List<int>? l}) = _$MutableImpl;

  @override
  String get name;
  set name(String value);
  @override
  int get id;
  @override
  List<int>? get l;
  set l(List<int>? value);
  @override
  @JsonKey(ignore: true)
  _$$MutableImplCopyWith<_$MutableImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Generic<T extends Object, K> {
  List<T> get items => throw _privateConstructorUsedError;
  K? get key => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GenericCopyWith<T, K, Generic<T, K>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenericCopyWith<T extends Object, K, $Res> {
  factory $GenericCopyWith(
          Generic<T, K> value, $Res Function(Generic<T, K>) then) =
      _$GenericCopyWithImpl<T, K, $Res, Generic<T, K>>;
  @useResult
  $Res call({List<T> items, K? key});
}

/// @nodoc
class _$GenericCopyWithImpl<T extends Object, K, $Res,
    $Val extends Generic<T, K>> implements $GenericCopyWith<T, K, $Res> {
  _$GenericCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? key = freezed,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<T>,
      key: freezed == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as K?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GenericImplCopyWith<T extends Object, K, $Res>
    implements $GenericCopyWith<T, K, $Res> {
  factory _$$GenericImplCopyWith(
          _$GenericImpl<T, K> value, $Res Function(_$GenericImpl<T, K>) then) =
      __$$GenericImplCopyWithImpl<T, K, $Res>;
  @override
  @useResult
  $Res call({List<T> items, K? key});
}

/// @nodoc
class __$$GenericImplCopyWithImpl<T extends Object, K, $Res>
    extends _$GenericCopyWithImpl<T, K, $Res, _$GenericImpl<T, K>>
    implements _$$GenericImplCopyWith<T, K, $Res> {
  __$$GenericImplCopyWithImpl(
      _$GenericImpl<T, K> _value, $Res Function(_$GenericImpl<T, K>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? key = freezed,
  }) {
    return _then(_$GenericImpl<T, K>(
      null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<T>,
      key: freezed == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as K?,
    ));
  }
}

/// @nodoc

class _$GenericImpl<T extends Object, K> implements _Generic<T, K> {
  const _$GenericImpl(final List<T> items, {this.key})
      : assert(items.isNotEmpty, 'no items'),
        _items = items;

  final List<T> _items;
  @override
  List<T> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final K? key;

  @override
  String toString() {
    return 'Generic<$T, $K>(items: $items, key: $key)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenericImpl<T, K> &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality().equals(other.key, key));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      const DeepCollectionEquality().hash(key));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GenericImplCopyWith<T, K, _$GenericImpl<T, K>> get copyWith =>
      __$$GenericImplCopyWithImpl<T, K, _$GenericImpl<T, K>>(this, _$identity);
}

abstract class _Generic<T extends Object, K> implements Generic<T, K>, Animal {
  const factory _Generic(final List<T> items, {final K? key}) =
      _$GenericImpl<T, K>;

  @override
  List<T> get items;
  @override
  K? get key;
  @override
  @JsonKey(ignore: true)
  _$$GenericImplCopyWith<T, K, _$GenericImpl<T, K>> get copyWith =>
      throw _privateConstructorUsedError;
}
