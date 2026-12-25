// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'releases.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$Widening {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? a, int b, int c, int d, List<int> e)
        first,
    required TResult Function(int a, num b, int? c, double d, List<int>? e)
        second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? a, int b, int c, int d, List<int> e)? first,
    TResult? Function(int a, num b, int? c, double d, List<int>? e)? second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? a, int b, int c, int d, List<int> e)? first,
    TResult Function(int a, num b, int? c, double d, List<int>? e)? second,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WideningFirst value) first,
    required TResult Function(WideningSecond value) second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WideningFirst value)? first,
    TResult? Function(WideningSecond value)? second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WideningFirst value)? first,
    TResult Function(WideningSecond value)? second,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WideningCopyWith<$Res> {
  factory $WideningCopyWith(Widening value, $Res Function(Widening) then) =
      _$WideningCopyWithImpl<$Res, Widening>;
}

/// @nodoc
class _$WideningCopyWithImpl<$Res, $Val extends Widening>
    implements $WideningCopyWith<$Res> {
  _$WideningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$WideningFirstCopyWith<$Res> {
  factory _$$WideningFirstCopyWith(
          _$WideningFirst value, $Res Function(_$WideningFirst) then) =
      __$$WideningFirstCopyWithImpl<$Res>;
  @useResult
  $Res call({Object? a, int b, int c, int d, List<int> e});
}

/// @nodoc
class __$$WideningFirstCopyWithImpl<$Res>
    extends _$WideningCopyWithImpl<$Res, _$WideningFirst>
    implements _$$WideningFirstCopyWith<$Res> {
  __$$WideningFirstCopyWithImpl(
      _$WideningFirst _value, $Res Function(_$WideningFirst) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
    Object? b = null,
    Object? c = null,
    Object? d = null,
    Object? e = null,
  }) {
    return _then(_$WideningFirst(
      freezed == a ? _value.a : a,
      null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int,
      null == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as int,
      null == d
          ? _value.d
          : d // ignore: cast_nullable_to_non_nullable
              as int,
      null == e
          ? _value._e
          : e // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc

class _$WideningFirst implements WideningFirst {
  const _$WideningFirst(this.a, this.b, this.c, this.d, final List<int> e)
      : _e = e;

  @override
  final Object? a;
  @override
  final int b;
  @override
  final int c;
  @override
  final int d;
  final List<int> _e;
  @override
  List<int> get e {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_e);
  }

  @override
  String toString() {
    return 'Widening.first(a: $a, b: $b, c: $c, d: $d, e: $e)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WideningFirst &&
            const DeepCollectionEquality().equals(other.a, a) &&
            (identical(other.b, b) || other.b == b) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.d, d) || other.d == d) &&
            const DeepCollectionEquality().equals(other._e, _e));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(a),
      b,
      c,
      d,
      const DeepCollectionEquality().hash(_e));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WideningFirstCopyWith<_$WideningFirst> get copyWith =>
      __$$WideningFirstCopyWithImpl<_$WideningFirst>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? a, int b, int c, int d, List<int> e)
        first,
    required TResult Function(int a, num b, int? c, double d, List<int>? e)
        second,
  }) {
    return first(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? a, int b, int c, int d, List<int> e)? first,
    TResult? Function(int a, num b, int? c, double d, List<int>? e)? second,
  }) {
    return first?.call(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? a, int b, int c, int d, List<int> e)? first,
    TResult Function(int a, num b, int? c, double d, List<int>? e)? second,
    required TResult orElse(),
  }) {
    if (first != null) {
      return first(a, b, c, d, e);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WideningFirst value) first,
    required TResult Function(WideningSecond value) second,
  }) {
    return first(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WideningFirst value)? first,
    TResult? Function(WideningSecond value)? second,
  }) {
    return first?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WideningFirst value)? first,
    TResult Function(WideningSecond value)? second,
    required TResult orElse(),
  }) {
    if (first != null) {
      return first(this);
    }
    return orElse();
  }
}

abstract class WideningFirst implements Widening {
  const factory WideningFirst(final Object? a, final int b, final int c,
      final int d, final List<int> e) = _$WideningFirst;

  Object? get a;
  int get b;
  int get c;
  int get d;
  List<int> get e;
  @JsonKey(ignore: true)
  _$$WideningFirstCopyWith<_$WideningFirst> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WideningSecondCopyWith<$Res> {
  factory _$$WideningSecondCopyWith(
          _$WideningSecond value, $Res Function(_$WideningSecond) then) =
      __$$WideningSecondCopyWithImpl<$Res>;
  @useResult
  $Res call({int a, num b, int? c, double d, List<int>? e});
}

/// @nodoc
class __$$WideningSecondCopyWithImpl<$Res>
    extends _$WideningCopyWithImpl<$Res, _$WideningSecond>
    implements _$$WideningSecondCopyWith<$Res> {
  __$$WideningSecondCopyWithImpl(
      _$WideningSecond _value, $Res Function(_$WideningSecond) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = null,
    Object? c = freezed,
    Object? d = null,
    Object? e = freezed,
  }) {
    return _then(_$WideningSecond(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
      null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as num,
      freezed == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as int?,
      null == d
          ? _value.d
          : d // ignore: cast_nullable_to_non_nullable
              as double,
      freezed == e
          ? _value._e
          : e // ignore: cast_nullable_to_non_nullable
              as List<int>?,
    ));
  }
}

/// @nodoc

class _$WideningSecond implements WideningSecond {
  const _$WideningSecond(this.a, this.b, this.c, this.d, final List<int>? e)
      : _e = e;

  @override
  final int a;
  @override
  final num b;
  @override
  final int? c;
  @override
  final double d;
  final List<int>? _e;
  @override
  List<int>? get e {
    final value = _e;
    if (value == null) return null;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Widening.second(a: $a, b: $b, c: $c, d: $d, e: $e)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WideningSecond &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.d, d) || other.d == d) &&
            const DeepCollectionEquality().equals(other._e, _e));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, a, b, c, d, const DeepCollectionEquality().hash(_e));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WideningSecondCopyWith<_$WideningSecond> get copyWith =>
      __$$WideningSecondCopyWithImpl<_$WideningSecond>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Object? a, int b, int c, int d, List<int> e)
        first,
    required TResult Function(int a, num b, int? c, double d, List<int>? e)
        second,
  }) {
    return second(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Object? a, int b, int c, int d, List<int> e)? first,
    TResult? Function(int a, num b, int? c, double d, List<int>? e)? second,
  }) {
    return second?.call(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Object? a, int b, int c, int d, List<int> e)? first,
    TResult Function(int a, num b, int? c, double d, List<int>? e)? second,
    required TResult orElse(),
  }) {
    if (second != null) {
      return second(a, b, c, d, e);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WideningFirst value) first,
    required TResult Function(WideningSecond value) second,
  }) {
    return second(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WideningFirst value)? first,
    TResult? Function(WideningSecond value)? second,
  }) {
    return second?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WideningFirst value)? first,
    TResult Function(WideningSecond value)? second,
    required TResult orElse(),
  }) {
    if (second != null) {
      return second(this);
    }
    return orElse();
  }
}

abstract class WideningSecond implements Widening {
  const factory WideningSecond(final int a, final num b, final int? c,
      final double d, final List<int>? e) = _$WideningSecond;

  int get a;
  num get b;
  int? get c;
  double get d;
  List<int>? get e;
  @JsonKey(ignore: true)
  _$$WideningSecondCopyWith<_$WideningSecond> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Narrowing {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int a, int? b, num c, Leaf? d, Leaf e) first,
    required TResult Function(Object? a, int b, int c, Leaf d, Leaf? e) second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int a, int? b, num c, Leaf? d, Leaf e)? first,
    TResult? Function(Object? a, int b, int c, Leaf d, Leaf? e)? second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int a, int? b, num c, Leaf? d, Leaf e)? first,
    TResult Function(Object? a, int b, int c, Leaf d, Leaf? e)? second,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NarrowingFirst value) first,
    required TResult Function(NarrowingSecond value) second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NarrowingFirst value)? first,
    TResult? Function(NarrowingSecond value)? second,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NarrowingFirst value)? first,
    TResult Function(NarrowingSecond value)? second,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NarrowingCopyWith<$Res> {
  factory $NarrowingCopyWith(Narrowing value, $Res Function(Narrowing) then) =
      _$NarrowingCopyWithImpl<$Res, Narrowing>;
}

/// @nodoc
class _$NarrowingCopyWithImpl<$Res, $Val extends Narrowing>
    implements $NarrowingCopyWith<$Res> {
  _$NarrowingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$NarrowingFirstCopyWith<$Res> {
  factory _$$NarrowingFirstCopyWith(
          _$NarrowingFirst value, $Res Function(_$NarrowingFirst) then) =
      __$$NarrowingFirstCopyWithImpl<$Res>;
  @useResult
  $Res call({int a, int? b, num c, Leaf? d, Leaf e});

  $LeafCopyWith<$Res>? get d;
  $LeafCopyWith<$Res> get e;
}

/// @nodoc
class __$$NarrowingFirstCopyWithImpl<$Res>
    extends _$NarrowingCopyWithImpl<$Res, _$NarrowingFirst>
    implements _$$NarrowingFirstCopyWith<$Res> {
  __$$NarrowingFirstCopyWithImpl(
      _$NarrowingFirst _value, $Res Function(_$NarrowingFirst) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = freezed,
    Object? c = null,
    Object? d = freezed,
    Object? e = null,
  }) {
    return _then(_$NarrowingFirst(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
      freezed == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int?,
      null == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as num,
      d: freezed == d
          ? _value.d
          : d // ignore: cast_nullable_to_non_nullable
              as Leaf?,
      e: null == e
          ? _value.e
          : e // ignore: cast_nullable_to_non_nullable
              as Leaf,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get d {
    if (_value.d == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.d!, (value) {
      return _then(_value.copyWith(d: value));
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res> get e {
    return $LeafCopyWith<$Res>(_value.e, (value) {
      return _then(_value.copyWith(e: value));
    });
  }
}

/// @nodoc

class _$NarrowingFirst implements NarrowingFirst {
  const _$NarrowingFirst(this.a, this.b, this.c, {this.d, required this.e});

  @override
  final int a;
  @override
  final int? b;
  @override
  final num c;
  @override
  final Leaf? d;
  @override
  final Leaf e;

  @override
  String toString() {
    return 'Narrowing.first(a: $a, b: $b, c: $c, d: $d, e: $e)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NarrowingFirst &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.d, d) || other.d == d) &&
            (identical(other.e, e) || other.e == e));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b, c, d, e);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NarrowingFirstCopyWith<_$NarrowingFirst> get copyWith =>
      __$$NarrowingFirstCopyWithImpl<_$NarrowingFirst>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int a, int? b, num c, Leaf? d, Leaf e) first,
    required TResult Function(Object? a, int b, int c, Leaf d, Leaf? e) second,
  }) {
    return first(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int a, int? b, num c, Leaf? d, Leaf e)? first,
    TResult? Function(Object? a, int b, int c, Leaf d, Leaf? e)? second,
  }) {
    return first?.call(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int a, int? b, num c, Leaf? d, Leaf e)? first,
    TResult Function(Object? a, int b, int c, Leaf d, Leaf? e)? second,
    required TResult orElse(),
  }) {
    if (first != null) {
      return first(a, b, c, d, e);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NarrowingFirst value) first,
    required TResult Function(NarrowingSecond value) second,
  }) {
    return first(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NarrowingFirst value)? first,
    TResult? Function(NarrowingSecond value)? second,
  }) {
    return first?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NarrowingFirst value)? first,
    TResult Function(NarrowingSecond value)? second,
    required TResult orElse(),
  }) {
    if (first != null) {
      return first(this);
    }
    return orElse();
  }
}

abstract class NarrowingFirst implements Narrowing {
  const factory NarrowingFirst(final int a, final int? b, final num c,
      {final Leaf? d, required final Leaf e}) = _$NarrowingFirst;

  int get a;
  int? get b;
  num get c;
  Leaf? get d;
  Leaf get e;
  @JsonKey(ignore: true)
  _$$NarrowingFirstCopyWith<_$NarrowingFirst> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NarrowingSecondCopyWith<$Res> {
  factory _$$NarrowingSecondCopyWith(
          _$NarrowingSecond value, $Res Function(_$NarrowingSecond) then) =
      __$$NarrowingSecondCopyWithImpl<$Res>;
  @useResult
  $Res call({Object? a, int b, int c, Leaf d, Leaf? e});

  $LeafCopyWith<$Res> get d;
  $LeafCopyWith<$Res>? get e;
}

/// @nodoc
class __$$NarrowingSecondCopyWithImpl<$Res>
    extends _$NarrowingCopyWithImpl<$Res, _$NarrowingSecond>
    implements _$$NarrowingSecondCopyWith<$Res> {
  __$$NarrowingSecondCopyWithImpl(
      _$NarrowingSecond _value, $Res Function(_$NarrowingSecond) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
    Object? b = null,
    Object? c = null,
    Object? d = null,
    Object? e = freezed,
  }) {
    return _then(_$NarrowingSecond(
      freezed == a ? _value.a : a,
      null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int,
      null == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as int,
      d: null == d
          ? _value.d
          : d // ignore: cast_nullable_to_non_nullable
              as Leaf,
      e: freezed == e
          ? _value.e
          : e // ignore: cast_nullable_to_non_nullable
              as Leaf?,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res> get d {
    return $LeafCopyWith<$Res>(_value.d, (value) {
      return _then(_value.copyWith(d: value));
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get e {
    if (_value.e == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.e!, (value) {
      return _then(_value.copyWith(e: value));
    });
  }
}

/// @nodoc

class _$NarrowingSecond implements NarrowingSecond {
  const _$NarrowingSecond(this.a, this.b, this.c, {required this.d, this.e});

  @override
  final Object? a;
  @override
  final int b;
  @override
  final int c;
  @override
  final Leaf d;
  @override
  final Leaf? e;

  @override
  String toString() {
    return 'Narrowing.second(a: $a, b: $b, c: $c, d: $d, e: $e)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NarrowingSecond &&
            const DeepCollectionEquality().equals(other.a, a) &&
            (identical(other.b, b) || other.b == b) &&
            (identical(other.c, c) || other.c == c) &&
            (identical(other.d, d) || other.d == d) &&
            (identical(other.e, e) || other.e == e));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(a), b, c, d, e);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NarrowingSecondCopyWith<_$NarrowingSecond> get copyWith =>
      __$$NarrowingSecondCopyWithImpl<_$NarrowingSecond>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int a, int? b, num c, Leaf? d, Leaf e) first,
    required TResult Function(Object? a, int b, int c, Leaf d, Leaf? e) second,
  }) {
    return second(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int a, int? b, num c, Leaf? d, Leaf e)? first,
    TResult? Function(Object? a, int b, int c, Leaf d, Leaf? e)? second,
  }) {
    return second?.call(a, b, c, d, e);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int a, int? b, num c, Leaf? d, Leaf e)? first,
    TResult Function(Object? a, int b, int c, Leaf d, Leaf? e)? second,
    required TResult orElse(),
  }) {
    if (second != null) {
      return second(a, b, c, d, e);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NarrowingFirst value) first,
    required TResult Function(NarrowingSecond value) second,
  }) {
    return second(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NarrowingFirst value)? first,
    TResult? Function(NarrowingSecond value)? second,
  }) {
    return second?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NarrowingFirst value)? first,
    TResult Function(NarrowingSecond value)? second,
    required TResult orElse(),
  }) {
    if (second != null) {
      return second(this);
    }
    return orElse();
  }
}

abstract class NarrowingSecond implements Narrowing {
  const factory NarrowingSecond(final Object? a, final int b, final int c,
      {required final Leaf d, final Leaf? e}) = _$NarrowingSecond;

  Object? get a;
  int get b;
  int get c;
  Leaf get d;
  Leaf? get e;
  @JsonKey(ignore: true)
  _$$NarrowingSecondCopyWith<_$NarrowingSecond> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Returning {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int a, int? b) first,
    required TResult Function(num a, int b) second,
    required TResult Function(int a, int? b) third,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int a, int? b)? first,
    TResult? Function(num a, int b)? second,
    TResult? Function(int a, int? b)? third,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int a, int? b)? first,
    TResult Function(num a, int b)? second,
    TResult Function(int a, int? b)? third,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ReturningFirst value) first,
    required TResult Function(ReturningSecond value) second,
    required TResult Function(ReturningThird value) third,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ReturningFirst value)? first,
    TResult? Function(ReturningSecond value)? second,
    TResult? Function(ReturningThird value)? third,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ReturningFirst value)? first,
    TResult Function(ReturningSecond value)? second,
    TResult Function(ReturningThird value)? third,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReturningCopyWith<$Res> {
  factory $ReturningCopyWith(Returning value, $Res Function(Returning) then) =
      _$ReturningCopyWithImpl<$Res, Returning>;
}

/// @nodoc
class _$ReturningCopyWithImpl<$Res, $Val extends Returning>
    implements $ReturningCopyWith<$Res> {
  _$ReturningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ReturningFirstCopyWith<$Res> {
  factory _$$ReturningFirstCopyWith(
          _$ReturningFirst value, $Res Function(_$ReturningFirst) then) =
      __$$ReturningFirstCopyWithImpl<$Res>;
  @useResult
  $Res call({int a, int? b});
}

/// @nodoc
class __$$ReturningFirstCopyWithImpl<$Res>
    extends _$ReturningCopyWithImpl<$Res, _$ReturningFirst>
    implements _$$ReturningFirstCopyWith<$Res> {
  __$$ReturningFirstCopyWithImpl(
      _$ReturningFirst _value, $Res Function(_$ReturningFirst) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = freezed,
  }) {
    return _then(_$ReturningFirst(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
      freezed == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$ReturningFirst implements ReturningFirst {
  const _$ReturningFirst(this.a, this.b);

  @override
  final int a;
  @override
  final int? b;

  @override
  String toString() {
    return 'Returning.first(a: $a, b: $b)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReturningFirst &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReturningFirstCopyWith<_$ReturningFirst> get copyWith =>
      __$$ReturningFirstCopyWithImpl<_$ReturningFirst>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int a, int? b) first,
    required TResult Function(num a, int b) second,
    required TResult Function(int a, int? b) third,
  }) {
    return first(a, b);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int a, int? b)? first,
    TResult? Function(num a, int b)? second,
    TResult? Function(int a, int? b)? third,
  }) {
    return first?.call(a, b);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int a, int? b)? first,
    TResult Function(num a, int b)? second,
    TResult Function(int a, int? b)? third,
    required TResult orElse(),
  }) {
    if (first != null) {
      return first(a, b);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ReturningFirst value) first,
    required TResult Function(ReturningSecond value) second,
    required TResult Function(ReturningThird value) third,
  }) {
    return first(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ReturningFirst value)? first,
    TResult? Function(ReturningSecond value)? second,
    TResult? Function(ReturningThird value)? third,
  }) {
    return first?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ReturningFirst value)? first,
    TResult Function(ReturningSecond value)? second,
    TResult Function(ReturningThird value)? third,
    required TResult orElse(),
  }) {
    if (first != null) {
      return first(this);
    }
    return orElse();
  }
}

abstract class ReturningFirst implements Returning {
  const factory ReturningFirst(final int a, final int? b) = _$ReturningFirst;

  int get a;
  int? get b;
  @JsonKey(ignore: true)
  _$$ReturningFirstCopyWith<_$ReturningFirst> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReturningSecondCopyWith<$Res> {
  factory _$$ReturningSecondCopyWith(
          _$ReturningSecond value, $Res Function(_$ReturningSecond) then) =
      __$$ReturningSecondCopyWithImpl<$Res>;
  @useResult
  $Res call({num a, int b});
}

/// @nodoc
class __$$ReturningSecondCopyWithImpl<$Res>
    extends _$ReturningCopyWithImpl<$Res, _$ReturningSecond>
    implements _$$ReturningSecondCopyWith<$Res> {
  __$$ReturningSecondCopyWithImpl(
      _$ReturningSecond _value, $Res Function(_$ReturningSecond) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = null,
  }) {
    return _then(_$ReturningSecond(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as num,
      null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ReturningSecond implements ReturningSecond {
  const _$ReturningSecond(this.a, this.b);

  @override
  final num a;
  @override
  final int b;

  @override
  String toString() {
    return 'Returning.second(a: $a, b: $b)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReturningSecond &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReturningSecondCopyWith<_$ReturningSecond> get copyWith =>
      __$$ReturningSecondCopyWithImpl<_$ReturningSecond>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int a, int? b) first,
    required TResult Function(num a, int b) second,
    required TResult Function(int a, int? b) third,
  }) {
    return second(a, b);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int a, int? b)? first,
    TResult? Function(num a, int b)? second,
    TResult? Function(int a, int? b)? third,
  }) {
    return second?.call(a, b);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int a, int? b)? first,
    TResult Function(num a, int b)? second,
    TResult Function(int a, int? b)? third,
    required TResult orElse(),
  }) {
    if (second != null) {
      return second(a, b);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ReturningFirst value) first,
    required TResult Function(ReturningSecond value) second,
    required TResult Function(ReturningThird value) third,
  }) {
    return second(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ReturningFirst value)? first,
    TResult? Function(ReturningSecond value)? second,
    TResult? Function(ReturningThird value)? third,
  }) {
    return second?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ReturningFirst value)? first,
    TResult Function(ReturningSecond value)? second,
    TResult Function(ReturningThird value)? third,
    required TResult orElse(),
  }) {
    if (second != null) {
      return second(this);
    }
    return orElse();
  }
}

abstract class ReturningSecond implements Returning {
  const factory ReturningSecond(final num a, final int b) = _$ReturningSecond;

  num get a;
  int get b;
  @JsonKey(ignore: true)
  _$$ReturningSecondCopyWith<_$ReturningSecond> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReturningThirdCopyWith<$Res> {
  factory _$$ReturningThirdCopyWith(
          _$ReturningThird value, $Res Function(_$ReturningThird) then) =
      __$$ReturningThirdCopyWithImpl<$Res>;
  @useResult
  $Res call({int a, int? b});
}

/// @nodoc
class __$$ReturningThirdCopyWithImpl<$Res>
    extends _$ReturningCopyWithImpl<$Res, _$ReturningThird>
    implements _$$ReturningThirdCopyWith<$Res> {
  __$$ReturningThirdCopyWithImpl(
      _$ReturningThird _value, $Res Function(_$ReturningThird) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = freezed,
  }) {
    return _then(_$ReturningThird(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
      freezed == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$ReturningThird implements ReturningThird {
  const _$ReturningThird(this.a, this.b);

  @override
  final int a;
  @override
  final int? b;

  @override
  String toString() {
    return 'Returning.third(a: $a, b: $b)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReturningThird &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReturningThirdCopyWith<_$ReturningThird> get copyWith =>
      __$$ReturningThirdCopyWithImpl<_$ReturningThird>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int a, int? b) first,
    required TResult Function(num a, int b) second,
    required TResult Function(int a, int? b) third,
  }) {
    return third(a, b);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int a, int? b)? first,
    TResult? Function(num a, int b)? second,
    TResult? Function(int a, int? b)? third,
  }) {
    return third?.call(a, b);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int a, int? b)? first,
    TResult Function(num a, int b)? second,
    TResult Function(int a, int? b)? third,
    required TResult orElse(),
  }) {
    if (third != null) {
      return third(a, b);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ReturningFirst value) first,
    required TResult Function(ReturningSecond value) second,
    required TResult Function(ReturningThird value) third,
  }) {
    return third(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ReturningFirst value)? first,
    TResult? Function(ReturningSecond value)? second,
    TResult? Function(ReturningThird value)? third,
  }) {
    return third?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ReturningFirst value)? first,
    TResult Function(ReturningSecond value)? second,
    TResult Function(ReturningThird value)? third,
    required TResult orElse(),
  }) {
    if (third != null) {
      return third(this);
    }
    return orElse();
  }
}

abstract class ReturningThird implements Returning {
  const factory ReturningThird(final int a, final int? b) = _$ReturningThird;

  int get a;
  int? get b;
  @JsonKey(ignore: true)
  _$$ReturningThirdCopyWith<_$ReturningThird> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Leaf {
  int get id => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LeafCopyWith<Leaf> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeafCopyWith<$Res> {
  factory $LeafCopyWith(Leaf value, $Res Function(Leaf) then) =
      _$LeafCopyWithImpl<$Res, Leaf>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LeafCopyWithImpl<$Res, $Val extends Leaf>
    implements $LeafCopyWith<$Res> {
  _$LeafCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_LeafCopyWith<$Res> implements $LeafCopyWith<$Res> {
  factory _$$_LeafCopyWith(_$_Leaf value, $Res Function(_$_Leaf) then) =
      __$$_LeafCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$_LeafCopyWithImpl<$Res> extends _$LeafCopyWithImpl<$Res, _$_Leaf>
    implements _$$_LeafCopyWith<$Res> {
  __$$_LeafCopyWithImpl(_$_Leaf _value, $Res Function(_$_Leaf) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$_Leaf(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$_Leaf implements _Leaf {
  const _$_Leaf(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Leaf(id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Leaf &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_LeafCopyWith<_$_Leaf> get copyWith =>
      __$$_LeafCopyWithImpl<_$_Leaf>(this, _$identity);
}

abstract class _Leaf implements Leaf {
  const factory _Leaf(final int id) = _$_Leaf;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$_LeafCopyWith<_$_Leaf> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Bound<T extends Object, U> {
  T? get a => throw _privateConstructorUsedError;
  T get b => throw _privateConstructorUsedError;
  U? get c => throw _privateConstructorUsedError;
  List<T?>? get d => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $BoundCopyWith<T, U, Bound<T, U>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BoundCopyWith<T extends Object, U, $Res> {
  factory $BoundCopyWith(Bound<T, U> value, $Res Function(Bound<T, U>) then) =
      _$BoundCopyWithImpl<T, U, $Res, Bound<T, U>>;
  @useResult
  $Res call({T? a, T b, U? c, List<T?>? d});
}

/// @nodoc
class _$BoundCopyWithImpl<T extends Object, U, $Res, $Val extends Bound<T, U>>
    implements $BoundCopyWith<T, U, $Res> {
  _$BoundCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
    Object? b = null,
    Object? c = freezed,
    Object? d = freezed,
  }) {
    return _then(_value.copyWith(
      a: freezed == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as T?,
      b: null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as T,
      c: freezed == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as U?,
      d: freezed == d
          ? _value.d
          : d // ignore: cast_nullable_to_non_nullable
              as List<T?>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_BoundCopyWith<T extends Object, U, $Res>
    implements $BoundCopyWith<T, U, $Res> {
  factory _$$_BoundCopyWith(
          _$_Bound<T, U> value, $Res Function(_$_Bound<T, U>) then) =
      __$$_BoundCopyWithImpl<T, U, $Res>;
  @override
  @useResult
  $Res call({T? a, T b, U? c, List<T?>? d});
}

/// @nodoc
class __$$_BoundCopyWithImpl<T extends Object, U, $Res>
    extends _$BoundCopyWithImpl<T, U, $Res, _$_Bound<T, U>>
    implements _$$_BoundCopyWith<T, U, $Res> {
  __$$_BoundCopyWithImpl(
      _$_Bound<T, U> _value, $Res Function(_$_Bound<T, U>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
    Object? b = null,
    Object? c = freezed,
    Object? d = freezed,
  }) {
    return _then(_$_Bound<T, U>(
      freezed == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as T?,
      null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as T,
      freezed == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as U?,
      freezed == d
          ? _value._d
          : d // ignore: cast_nullable_to_non_nullable
              as List<T?>?,
    ));
  }
}

/// @nodoc

class _$_Bound<T extends Object, U> implements _Bound<T, U> {
  const _$_Bound(this.a, this.b, this.c, final List<T?>? d) : _d = d;

  @override
  final T? a;
  @override
  final T b;
  @override
  final U? c;
  final List<T?>? _d;
  @override
  List<T?>? get d {
    final value = _d;
    if (value == null) return null;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Bound<$T, $U>(a: $a, b: $b, c: $c, d: $d)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Bound<T, U> &&
            const DeepCollectionEquality().equals(other.a, a) &&
            const DeepCollectionEquality().equals(other.b, b) &&
            const DeepCollectionEquality().equals(other.c, c) &&
            const DeepCollectionEquality().equals(other._d, _d));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(a),
      const DeepCollectionEquality().hash(b),
      const DeepCollectionEquality().hash(c),
      const DeepCollectionEquality().hash(_d));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_BoundCopyWith<T, U, _$_Bound<T, U>> get copyWith =>
      __$$_BoundCopyWithImpl<T, U, _$_Bound<T, U>>(this, _$identity);
}

abstract class _Bound<T extends Object, U> implements Bound<T, U> {
  const factory _Bound(final T? a, final T b, final U? c, final List<T?>? d) =
      _$_Bound<T, U>;

  @override
  T? get a;
  @override
  T get b;
  @override
  U? get c;
  @override
  List<T?>? get d;
  @override
  @JsonKey(ignore: true)
  _$$_BoundCopyWith<T, U, _$_Bound<T, U>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Decorated {
  int get id => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DecoratedCopyWith<Decorated> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DecoratedCopyWith<$Res> {
  factory $DecoratedCopyWith(Decorated value, $Res Function(Decorated) then) =
      _$DecoratedCopyWithImpl<$Res, Decorated>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DecoratedCopyWithImpl<$Res, $Val extends Decorated>
    implements $DecoratedCopyWith<$Res> {
  _$DecoratedCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_DecoratedCopyWith<$Res> implements $DecoratedCopyWith<$Res> {
  factory _$$_DecoratedCopyWith(
          _$_Decorated value, $Res Function(_$_Decorated) then) =
      __$$_DecoratedCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$_DecoratedCopyWithImpl<$Res>
    extends _$DecoratedCopyWithImpl<$Res, _$_Decorated>
    implements _$$_DecoratedCopyWith<$Res> {
  __$$_DecoratedCopyWithImpl(
      _$_Decorated _value, $Res Function(_$_Decorated) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$_Decorated(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$_Decorated with Labelled<String> implements _Decorated {
  const _$_Decorated(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Decorated(id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Decorated &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_DecoratedCopyWith<_$_Decorated> get copyWith =>
      __$$_DecoratedCopyWithImpl<_$_Decorated>(this, _$identity);
}

abstract class _Decorated implements Decorated, Tagged<int>, Labelled<String> {
  const factory _Decorated(final int id) = _$_Decorated;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$_DecoratedCopyWith<_$_Decorated> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Do$llar<T> {
  int get id => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int id) one$x,
    required TResult Function(int id) two,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int id)? one$x,
    TResult? Function(int id)? two,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int id)? one$x,
    TResult Function(int id)? two,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_One<T> value) one$x,
    required TResult Function(_Two<T> value) two,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_One<T> value)? one$x,
    TResult? Function(_Two<T> value)? two,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_One<T> value)? one$x,
    TResult Function(_Two<T> value)? two,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $Do$llarCopyWith<T, Do$llar<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Do$llarCopyWith<T, $Res> {
  factory $Do$llarCopyWith(Do$llar<T> value, $Res Function(Do$llar<T>) then) =
      _$Do$llarCopyWithImpl<T, $Res, Do$llar<T>>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$Do$llarCopyWithImpl<T, $Res, $Val extends Do$llar<T>>
    implements $Do$llarCopyWith<T, $Res> {
  _$Do$llarCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_OneCopyWith<T, $Res> implements $Do$llarCopyWith<T, $Res> {
  factory _$$_OneCopyWith(_$_One<T> value, $Res Function(_$_One<T>) then) =
      __$$_OneCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$_OneCopyWithImpl<T, $Res>
    extends _$Do$llarCopyWithImpl<T, $Res, _$_One<T>>
    implements _$$_OneCopyWith<T, $Res> {
  __$$_OneCopyWithImpl(_$_One<T> _value, $Res Function(_$_One<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$_One<T>(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$_One<T> implements _One<T> {
  const _$_One(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Do\$llar<$T>.one$x(id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_One<T> &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_OneCopyWith<T, _$_One<T>> get copyWith =>
      __$$_OneCopyWithImpl<T, _$_One<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int id) one$x,
    required TResult Function(int id) two,
  }) {
    return one$x(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int id)? one$x,
    TResult? Function(int id)? two,
  }) {
    return one$x?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int id)? one$x,
    TResult Function(int id)? two,
    required TResult orElse(),
  }) {
    if (one$x != null) {
      return one$x(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_One<T> value) one$x,
    required TResult Function(_Two<T> value) two,
  }) {
    return one$x(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_One<T> value)? one$x,
    TResult? Function(_Two<T> value)? two,
  }) {
    return one$x?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_One<T> value)? one$x,
    TResult Function(_Two<T> value)? two,
    required TResult orElse(),
  }) {
    if (one$x != null) {
      return one$x(this);
    }
    return orElse();
  }
}

abstract class _One<T> implements Do$llar<T> {
  const factory _One(final int id) = _$_One<T>;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$_OneCopyWith<T, _$_One<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$_TwoCopyWith<T, $Res> implements $Do$llarCopyWith<T, $Res> {
  factory _$$_TwoCopyWith(_$_Two<T> value, $Res Function(_$_Two<T>) then) =
      __$$_TwoCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$_TwoCopyWithImpl<T, $Res>
    extends _$Do$llarCopyWithImpl<T, $Res, _$_Two<T>>
    implements _$$_TwoCopyWith<T, $Res> {
  __$$_TwoCopyWithImpl(_$_Two<T> _value, $Res Function(_$_Two<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$_Two<T>(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$_Two<T> implements _Two<T> {
  const _$_Two(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Do\$llar<$T>.two(id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Two<T> &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_TwoCopyWith<T, _$_Two<T>> get copyWith =>
      __$$_TwoCopyWithImpl<T, _$_Two<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int id) one$x,
    required TResult Function(int id) two,
  }) {
    return two(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int id)? one$x,
    TResult? Function(int id)? two,
  }) {
    return two?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int id)? one$x,
    TResult Function(int id)? two,
    required TResult orElse(),
  }) {
    if (two != null) {
      return two(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_One<T> value) one$x,
    required TResult Function(_Two<T> value) two,
  }) {
    return two(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_One<T> value)? one$x,
    TResult? Function(_Two<T> value)? two,
  }) {
    return two?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_One<T> value)? one$x,
    TResult Function(_Two<T> value)? two,
    required TResult orElse(),
  }) {
    if (two != null) {
      return two(this);
    }
    return orElse();
  }
}

abstract class _Two<T> implements Do$llar<T> {
  const factory _Two(final int id) = _$_Two<T>;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$_TwoCopyWith<T, _$_Two<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Unresolved {
  Item$<dynamic> get item => throw _privateConstructorUsedError;
  List<Missing> get list => throw _privateConstructorUsedError;
  Map<String, dynamic> get map => throw _privateConstructorUsedError;
  Set<List<Missing>> get deep => throw _privateConstructorUsedError;
  dynamic get any => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $UnresolvedCopyWith<Unresolved> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UnresolvedCopyWith<$Res> {
  factory $UnresolvedCopyWith(
          Unresolved value, $Res Function(Unresolved) then) =
      _$UnresolvedCopyWithImpl<$Res, Unresolved>;
  @useResult
  $Res call(
      {Item$<dynamic> item,
      List<Missing> list,
      Map<String, dynamic> map,
      Set<List<Missing>> deep,
      dynamic any});

  $Item$CopyWith<dynamic, $Res> get item;
}

/// @nodoc
class _$UnresolvedCopyWithImpl<$Res, $Val extends Unresolved>
    implements $UnresolvedCopyWith<$Res> {
  _$UnresolvedCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? item = null,
    Object? list = null,
    Object? map = null,
    Object? deep = null,
    Object? any = null,
  }) {
    return _then(_value.copyWith(
      item: null == item
          ? _value.item
          : item // ignore: cast_nullable_to_non_nullable
              as Item$<dynamic>,
      list: null == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Missing>,
      map: null == map
          ? _value.map
          : map // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      deep: null == deep
          ? _value.deep
          : deep // ignore: cast_nullable_to_non_nullable
              as Set<List<Missing>>,
      any: null == any
          ? _value.any
          : any // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $Item$CopyWith<dynamic, $Res> get item {
    return $Item$CopyWith<dynamic, $Res>(_value.item, (value) {
      return _then(_value.copyWith(item: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$_UnresolvedCopyWith<$Res>
    implements $UnresolvedCopyWith<$Res> {
  factory _$$_UnresolvedCopyWith(
          _$_Unresolved value, $Res Function(_$_Unresolved) then) =
      __$$_UnresolvedCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Item$<dynamic> item,
      List<Missing> list,
      Map<String, dynamic> map,
      Set<List<Missing>> deep,
      dynamic any});

  @override
  $Item$CopyWith<dynamic, $Res> get item;
}

/// @nodoc
class __$$_UnresolvedCopyWithImpl<$Res>
    extends _$UnresolvedCopyWithImpl<$Res, _$_Unresolved>
    implements _$$_UnresolvedCopyWith<$Res> {
  __$$_UnresolvedCopyWithImpl(
      _$_Unresolved _value, $Res Function(_$_Unresolved) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? item = null,
    Object? list = null,
    Object? map = null,
    Object? deep = null,
    Object? any = null,
  }) {
    return _then(_$_Unresolved(
      item: null == item
          ? _value.item
          : item // ignore: cast_nullable_to_non_nullable
              as Item$<dynamic>,
      list: null == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Missing>,
      map: null == map
          ? _value._map
          : map // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      deep: null == deep
          ? _value._deep
          : deep // ignore: cast_nullable_to_non_nullable
              as Set<List<Missing>>,
      any: null == any ? _value.any : any,
    ));
  }
}

/// @nodoc

class _$_Unresolved implements _Unresolved {
  const _$_Unresolved(
      {required this.item,
      required final List<Missing> list,
      required final Map<String, dynamic> map,
      required final Set<List<Missing>> deep,
      required this.any})
      : _list = list,
        _map = map,
        _deep = deep;

  @override
  final Item$<dynamic> item;
  final List<Missing> _list;
  @override
  List<Missing> get list {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_list);
  }

  final Map<String, dynamic> _map;
  @override
  Map<String, dynamic> get map {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_map);
  }

  final Set<List<Missing>> _deep;
  @override
  Set<List<Missing>> get deep {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_deep);
  }

  @override
  final dynamic any;

  @override
  String toString() {
    return 'Unresolved(item: $item, list: $list, map: $map, deep: $deep, any: $any)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Unresolved &&
            (identical(other.item, item) || other.item == item) &&
            const DeepCollectionEquality().equals(other._list, _list) &&
            const DeepCollectionEquality().equals(other._map, _map) &&
            const DeepCollectionEquality().equals(other._deep, _deep) &&
            const DeepCollectionEquality().equals(other.any, any));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      item,
      const DeepCollectionEquality().hash(_list),
      const DeepCollectionEquality().hash(_map),
      const DeepCollectionEquality().hash(_deep),
      const DeepCollectionEquality().hash(any));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_UnresolvedCopyWith<_$_Unresolved> get copyWith =>
      __$$_UnresolvedCopyWithImpl<_$_Unresolved>(this, _$identity);
}

abstract class _Unresolved implements Unresolved {
  const factory _Unresolved(
      {required final Item$<dynamic> item,
      required final List<Missing> list,
      required final Map<String, dynamic> map,
      required final Set<List<Missing>> deep,
      required final dynamic any}) = _$_Unresolved;

  @override
  Item$<dynamic> get item;
  @override
  List<Missing> get list;
  @override
  Map<String, dynamic> get map;
  @override
  Set<List<Missing>> get deep;
  @override
  dynamic get any;
  @override
  @JsonKey(ignore: true)
  _$$_UnresolvedCopyWith<_$_Unresolved> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Item$<T> {
  T get value => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $Item$CopyWith<T, Item$<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Item$CopyWith<T, $Res> {
  factory $Item$CopyWith(Item$<T> value, $Res Function(Item$<T>) then) =
      _$Item$CopyWithImpl<T, $Res, Item$<T>>;
  @useResult
  $Res call({T value});
}

/// @nodoc
class _$Item$CopyWithImpl<T, $Res, $Val extends Item$<T>>
    implements $Item$CopyWith<T, $Res> {
  _$Item$CopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_Item$CopyWith<T, $Res> implements $Item$CopyWith<T, $Res> {
  factory _$$_Item$CopyWith(
          _$_Item$<T> value, $Res Function(_$_Item$<T>) then) =
      __$$_Item$CopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({T value});
}

/// @nodoc
class __$$_Item$CopyWithImpl<T, $Res>
    extends _$Item$CopyWithImpl<T, $Res, _$_Item$<T>>
    implements _$$_Item$CopyWith<T, $Res> {
  __$$_Item$CopyWithImpl(_$_Item$<T> _value, $Res Function(_$_Item$<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$_Item$<T>(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$_Item$<T> implements _Item$<T> {
  const _$_Item$(this.value);

  @override
  final T value;

  @override
  String toString() {
    return 'Item\$<$T>(value: $value)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Item$<T> &&
            const DeepCollectionEquality().equals(other.value, value));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(value));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_Item$CopyWith<T, _$_Item$<T>> get copyWith =>
      __$$_Item$CopyWithImpl<T, _$_Item$<T>>(this, _$identity);
}

abstract class _Item$<T> implements Item$<T> {
  const factory _Item$(final T value) = _$_Item$<T>;

  @override
  T get value;
  @override
  @JsonKey(ignore: true)
  _$$_Item$CopyWith<T, _$_Item$<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

Forwarded _$ForwardedFromJson(Map<String, dynamic> json) {
  return _Forwarded.fromJson(json);
}

/// @nodoc
mixin _$Forwarded {
  int get id => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ForwardedCopyWith<Forwarded> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ForwardedCopyWith<$Res> {
  factory $ForwardedCopyWith(Forwarded value, $Res Function(Forwarded) then) =
      _$ForwardedCopyWithImpl<$Res, Forwarded>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$ForwardedCopyWithImpl<$Res, $Val extends Forwarded>
    implements $ForwardedCopyWith<$Res> {
  _$ForwardedCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_ForwardedCopyWith<$Res> implements $ForwardedCopyWith<$Res> {
  factory _$$_ForwardedCopyWith(
          _$_Forwarded value, $Res Function(_$_Forwarded) then) =
      __$$_ForwardedCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$_ForwardedCopyWithImpl<$Res>
    extends _$ForwardedCopyWithImpl<$Res, _$_Forwarded>
    implements _$$_ForwardedCopyWith<$Res> {
  __$$_ForwardedCopyWithImpl(
      _$_Forwarded _value, $Res Function(_$_Forwarded) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$_Forwarded(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_Forwarded implements _Forwarded {
  const _$_Forwarded(this.id);

  factory _$_Forwarded.fromJson(Map<String, dynamic> json) =>
      _$$_ForwardedFromJson(json);

  @override
  final int id;

  @override
  String toString() {
    return 'Forwarded(id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Forwarded &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ForwardedCopyWith<_$_Forwarded> get copyWith =>
      __$$_ForwardedCopyWithImpl<_$_Forwarded>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_ForwardedToJson(
      this,
    );
  }
}

abstract class _Forwarded implements Forwarded {
  const factory _Forwarded(final int id) = _$_Forwarded;

  factory _Forwarded.fromJson(Map<String, dynamic> json) =
      _$_Forwarded.fromJson;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$_ForwardedCopyWith<_$_Forwarded> get copyWith =>
      throw _privateConstructorUsedError;
}
