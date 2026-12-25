// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'decorator_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Raw {}

/// @nodoc
abstract class $RawCopyWith<$Res> {
  factory $RawCopyWith(Raw value, $Res Function(Raw) then) =
      _$RawCopyWithImpl<$Res, Raw>;
}

/// @nodoc
class _$RawCopyWithImpl<$Res, $Val extends Raw> implements $RawCopyWith<$Res> {
  _$RawCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$RawImplCopyWith<$Res> {
  factory _$$RawImplCopyWith(_$RawImpl value, $Res Function(_$RawImpl) then) =
      __$$RawImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RawImplCopyWithImpl<$Res> extends _$RawCopyWithImpl<$Res, _$RawImpl>
    implements _$$RawImplCopyWith<$Res> {
  __$$RawImplCopyWithImpl(_$RawImpl _value, $Res Function(_$RawImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$RawImpl
    with Plain<dynamic>, Bounded<num>, Two<int, String>
    implements _Raw {
  const _$RawImpl();

  @override
  String toString() {
    return 'Raw()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RawImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;
}

abstract class _Raw
    implements
        Raw,
        Face<int>,
        Face<List<int>>,
        Comparable<Point<num>>,
        Plain<dynamic>,
        Bounded<num>,
        Two<int, String> {
  const factory _Raw() = _$RawImpl;
}

/// @nodoc
mixin _$Prefixed {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() one,
    required TResult Function() two,
    required TResult Function() three,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? one,
    TResult? Function()? two,
    TResult? Function()? three,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? one,
    TResult Function()? two,
    TResult Function()? three,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(One value) one,
    required TResult Function(Two2 value) two,
    required TResult Function(Three value) three,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(One value)? one,
    TResult? Function(Two2 value)? two,
    TResult? Function(Three value)? three,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(One value)? one,
    TResult Function(Two2 value)? two,
    TResult Function(Three value)? three,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrefixedCopyWith<$Res> {
  factory $PrefixedCopyWith(Prefixed value, $Res Function(Prefixed) then) =
      _$PrefixedCopyWithImpl<$Res, Prefixed>;
}

/// @nodoc
class _$PrefixedCopyWithImpl<$Res, $Val extends Prefixed>
    implements $PrefixedCopyWith<$Res> {
  _$PrefixedCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$OneImplCopyWith<$Res> {
  factory _$$OneImplCopyWith(_$OneImpl value, $Res Function(_$OneImpl) then) =
      __$$OneImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OneImplCopyWithImpl<$Res>
    extends _$PrefixedCopyWithImpl<$Res, _$OneImpl>
    implements _$$OneImplCopyWith<$Res> {
  __$$OneImplCopyWithImpl(_$OneImpl _value, $Res Function(_$OneImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$OneImpl with p.Far<dynamic> implements One {
  const _$OneImpl();

  @override
  String toString() {
    return 'Prefixed.one()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OneImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() one,
    required TResult Function() two,
    required TResult Function() three,
  }) {
    return one();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? one,
    TResult? Function()? two,
    TResult? Function()? three,
  }) {
    return one?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? one,
    TResult Function()? two,
    TResult Function()? three,
    required TResult orElse(),
  }) {
    if (one != null) {
      return one();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(One value) one,
    required TResult Function(Two2 value) two,
    required TResult Function(Three value) three,
  }) {
    return one(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(One value)? one,
    TResult? Function(Two2 value)? two,
    TResult? Function(Three value)? three,
  }) {
    return one?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(One value)? one,
    TResult Function(Two2 value)? two,
    TResult Function(Three value)? three,
    required TResult orElse(),
  }) {
    if (one != null) {
      return one(this);
    }
    return orElse();
  }
}

abstract class One implements Prefixed, p.Interface<int>, p.Far<dynamic> {
  const factory One() = _$OneImpl;
}

/// @nodoc
abstract class _$$Two2ImplCopyWith<$Res> {
  factory _$$Two2ImplCopyWith(
          _$Two2Impl value, $Res Function(_$Two2Impl) then) =
      __$$Two2ImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$Two2ImplCopyWithImpl<$Res>
    extends _$PrefixedCopyWithImpl<$Res, _$Two2Impl>
    implements _$$Two2ImplCopyWith<$Res> {
  __$$Two2ImplCopyWithImpl(_$Two2Impl _value, $Res Function(_$Two2Impl) _then)
      : super(_value, _then);
}

/// @nodoc

@withPlain
class _$Two2Impl with Plain<int> implements Two2 {
  const _$Two2Impl();

  @override
  String toString() {
    return 'Prefixed.two()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$Two2Impl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() one,
    required TResult Function() two,
    required TResult Function() three,
  }) {
    return two();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? one,
    TResult? Function()? two,
    TResult? Function()? three,
  }) {
    return two?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? one,
    TResult Function()? two,
    TResult Function()? three,
    required TResult orElse(),
  }) {
    if (two != null) {
      return two();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(One value) one,
    required TResult Function(Two2 value) two,
    required TResult Function(Three value) three,
  }) {
    return two(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(One value)? one,
    TResult? Function(Two2 value)? two,
    TResult? Function(Three value)? three,
  }) {
    return two?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(One value)? one,
    TResult Function(Two2 value)? two,
    TResult Function(Three value)? three,
    required TResult orElse(),
  }) {
    if (two != null) {
      return two(this);
    }
    return orElse();
  }
}

abstract class Two2 implements Prefixed, p.Interface<String>, Plain<int> {
  const factory Two2() = _$Two2Impl;
}

/// @nodoc
abstract class _$$ThreeImplCopyWith<$Res> {
  factory _$$ThreeImplCopyWith(
          _$ThreeImpl value, $Res Function(_$ThreeImpl) then) =
      __$$ThreeImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ThreeImplCopyWithImpl<$Res>
    extends _$PrefixedCopyWithImpl<$Res, _$ThreeImpl>
    implements _$$ThreeImplCopyWith<$Res> {
  __$$ThreeImplCopyWithImpl(
      _$ThreeImpl _value, $Res Function(_$ThreeImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ThreeImpl with Plain<String>, Bounded<int> implements Three {
  const _$ThreeImpl();

  @override
  String toString() {
    return 'Prefixed.three()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ThreeImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() one,
    required TResult Function() two,
    required TResult Function() three,
  }) {
    return three();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? one,
    TResult? Function()? two,
    TResult? Function()? three,
  }) {
    return three?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? one,
    TResult Function()? two,
    TResult Function()? three,
    required TResult orElse(),
  }) {
    if (three != null) {
      return three();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(One value) one,
    required TResult Function(Two2 value) two,
    required TResult Function(Three value) three,
  }) {
    return three(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(One value)? one,
    TResult? Function(Two2 value)? two,
    TResult? Function(Three value)? three,
  }) {
    return three?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(One value)? one,
    TResult Function(Two2 value)? two,
    TResult Function(Three value)? three,
    required TResult orElse(),
  }) {
    if (three != null) {
      return three(this);
    }
    return orElse();
  }
}

abstract class Three implements Prefixed, Plain<String>, Bounded<int> {
  const factory Three() = _$ThreeImpl;
}

/// @nodoc
mixin _$Parameter<T> {
  T get a => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ParameterCopyWith<T, Parameter<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParameterCopyWith<T, $Res> {
  factory $ParameterCopyWith(
          Parameter<T> value, $Res Function(Parameter<T>) then) =
      _$ParameterCopyWithImpl<T, $Res, Parameter<T>>;
  @useResult
  $Res call({T a});
}

/// @nodoc
class _$ParameterCopyWithImpl<T, $Res, $Val extends Parameter<T>>
    implements $ParameterCopyWith<T, $Res> {
  _$ParameterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
  }) {
    return _then(_value.copyWith(
      a: freezed == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as T,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ParameterImplCopyWith<T, $Res>
    implements $ParameterCopyWith<T, $Res> {
  factory _$$ParameterImplCopyWith(
          _$ParameterImpl<T> value, $Res Function(_$ParameterImpl<T>) then) =
      __$$ParameterImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({T a});
}

/// @nodoc
class __$$ParameterImplCopyWithImpl<T, $Res>
    extends _$ParameterCopyWithImpl<T, $Res, _$ParameterImpl<T>>
    implements _$$ParameterImplCopyWith<T, $Res> {
  __$$ParameterImplCopyWithImpl(
      _$ParameterImpl<T> _value, $Res Function(_$ParameterImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
  }) {
    return _then(_$ParameterImpl<T>(
      freezed == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$ParameterImpl<T> implements _Parameter<T> {
  const _$ParameterImpl(this.a);

  @override
  final T a;

  @override
  String toString() {
    return 'Parameter<$T>(a: $a)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParameterImpl<T> &&
            const DeepCollectionEquality().equals(other.a, a));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(a));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ParameterImplCopyWith<T, _$ParameterImpl<T>> get copyWith =>
      __$$ParameterImplCopyWithImpl<T, _$ParameterImpl<T>>(this, _$identity);
}

abstract class _Parameter<T> implements Parameter<T>, Face<T> {
  const factory _Parameter(final T a) = _$ParameterImpl<T>;

  @override
  T get a;
  @override
  @JsonKey(ignore: true)
  _$$ParameterImplCopyWith<T, _$ParameterImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
