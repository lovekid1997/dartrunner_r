// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'decorator_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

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
abstract class _$$_RawCopyWith<$Res> {
  factory _$$_RawCopyWith(_$_Raw value, $Res Function(_$_Raw) then) =
      __$$_RawCopyWithImpl<$Res>;
}

/// @nodoc
class __$$_RawCopyWithImpl<$Res> extends _$RawCopyWithImpl<$Res, _$_Raw>
    implements _$$_RawCopyWith<$Res> {
  __$$_RawCopyWithImpl(_$_Raw _value, $Res Function(_$_Raw) _then)
      : super(_value, _then);
}

/// @nodoc

class _$_Raw
    with Plain<dynamic>, Bounded<num>, Two<int, String>
    implements _Raw {
  const _$_Raw();

  @override
  String toString() {
    return 'Raw()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$_Raw);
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
  const factory _Raw() = _$_Raw;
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
abstract class _$$OneCopyWith<$Res> {
  factory _$$OneCopyWith(_$One value, $Res Function(_$One) then) =
      __$$OneCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OneCopyWithImpl<$Res> extends _$PrefixedCopyWithImpl<$Res, _$One>
    implements _$$OneCopyWith<$Res> {
  __$$OneCopyWithImpl(_$One _value, $Res Function(_$One) _then)
      : super(_value, _then);
}

/// @nodoc

class _$One with p.Far<dynamic> implements One {
  const _$One();

  @override
  String toString() {
    return 'Prefixed.one()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$One);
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
  const factory One() = _$One;
}

/// @nodoc
abstract class _$$Two2CopyWith<$Res> {
  factory _$$Two2CopyWith(_$Two2 value, $Res Function(_$Two2) then) =
      __$$Two2CopyWithImpl<$Res>;
}

/// @nodoc
class __$$Two2CopyWithImpl<$Res> extends _$PrefixedCopyWithImpl<$Res, _$Two2>
    implements _$$Two2CopyWith<$Res> {
  __$$Two2CopyWithImpl(_$Two2 _value, $Res Function(_$Two2) _then)
      : super(_value, _then);
}

/// @nodoc

@withPlain
class _$Two2 with Plain<int> implements Two2 {
  const _$Two2();

  @override
  String toString() {
    return 'Prefixed.two()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$Two2);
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
  const factory Two2() = _$Two2;
}

/// @nodoc
abstract class _$$ThreeCopyWith<$Res> {
  factory _$$ThreeCopyWith(_$Three value, $Res Function(_$Three) then) =
      __$$ThreeCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ThreeCopyWithImpl<$Res> extends _$PrefixedCopyWithImpl<$Res, _$Three>
    implements _$$ThreeCopyWith<$Res> {
  __$$ThreeCopyWithImpl(_$Three _value, $Res Function(_$Three) _then)
      : super(_value, _then);
}

/// @nodoc

class _$Three with Plain<String>, Bounded<int> implements Three {
  const _$Three();

  @override
  String toString() {
    return 'Prefixed.three()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$Three);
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
  const factory Three() = _$Three;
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
    Object? a = null,
  }) {
    return _then(_value.copyWith(
      a: null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as T,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_ParameterCopyWith<T, $Res>
    implements $ParameterCopyWith<T, $Res> {
  factory _$$_ParameterCopyWith(
          _$_Parameter<T> value, $Res Function(_$_Parameter<T>) then) =
      __$$_ParameterCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({T a});
}

/// @nodoc
class __$$_ParameterCopyWithImpl<T, $Res>
    extends _$ParameterCopyWithImpl<T, $Res, _$_Parameter<T>>
    implements _$$_ParameterCopyWith<T, $Res> {
  __$$_ParameterCopyWithImpl(
      _$_Parameter<T> _value, $Res Function(_$_Parameter<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
  }) {
    return _then(_$_Parameter<T>(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$_Parameter<T> implements _Parameter<T> {
  const _$_Parameter(this.a);

  @override
  final T a;

  @override
  String toString() {
    return 'Parameter<$T>(a: $a)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Parameter<T> &&
            const DeepCollectionEquality().equals(other.a, a));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(a));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ParameterCopyWith<T, _$_Parameter<T>> get copyWith =>
      __$$_ParameterCopyWithImpl<T, _$_Parameter<T>>(this, _$identity);
}

abstract class _Parameter<T> implements Parameter<T>, Face<T> {
  const factory _Parameter(final T a) = _$_Parameter<T>;

  @override
  T get a;
  @override
  @JsonKey(ignore: true)
  _$$_ParameterCopyWith<T, _$_Parameter<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
