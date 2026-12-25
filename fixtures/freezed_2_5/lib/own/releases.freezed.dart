// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'releases.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Widening {
  Object? get a => throw _privateConstructorUsedError;
  num get b => throw _privateConstructorUsedError;
  int? get c => throw _privateConstructorUsedError;
  num get d => throw _privateConstructorUsedError;
  List<int>? get e => throw _privateConstructorUsedError;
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

  @JsonKey(ignore: true)
  $WideningCopyWith<Widening> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WideningCopyWith<$Res> {
  factory $WideningCopyWith(Widening value, $Res Function(Widening) then) =
      _$WideningCopyWithImpl<$Res, Widening>;
  @useResult
  $Res call({int c, List<int> e});
}

/// @nodoc
class _$WideningCopyWithImpl<$Res, $Val extends Widening>
    implements $WideningCopyWith<$Res> {
  _$WideningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? c = null,
    Object? e = null,
  }) {
    return _then(_value.copyWith(
      c: null == c
          ? _value.c!
          : c // ignore: cast_nullable_to_non_nullable
              as int,
      e: null == e
          ? _value.e!
          : e // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WideningFirstImplCopyWith<$Res>
    implements $WideningCopyWith<$Res> {
  factory _$$WideningFirstImplCopyWith(
          _$WideningFirstImpl value, $Res Function(_$WideningFirstImpl) then) =
      __$$WideningFirstImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Object? a, int b, int c, int d, List<int> e});
}

/// @nodoc
class __$$WideningFirstImplCopyWithImpl<$Res>
    extends _$WideningCopyWithImpl<$Res, _$WideningFirstImpl>
    implements _$$WideningFirstImplCopyWith<$Res> {
  __$$WideningFirstImplCopyWithImpl(
      _$WideningFirstImpl _value, $Res Function(_$WideningFirstImpl) _then)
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
    return _then(_$WideningFirstImpl(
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

class _$WideningFirstImpl implements WideningFirst {
  const _$WideningFirstImpl(this.a, this.b, this.c, this.d, final List<int> e)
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
    if (_e is EqualUnmodifiableListView) return _e;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_e);
  }

  @override
  String toString() {
    return 'Widening.first(a: $a, b: $b, c: $c, d: $d, e: $e)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WideningFirstImpl &&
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
  _$$WideningFirstImplCopyWith<_$WideningFirstImpl> get copyWith =>
      __$$WideningFirstImplCopyWithImpl<_$WideningFirstImpl>(this, _$identity);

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
      final int d, final List<int> e) = _$WideningFirstImpl;

  @override
  Object? get a;
  @override
  int get b;
  @override
  int get c;
  @override
  int get d;
  @override
  List<int> get e;
  @override
  @JsonKey(ignore: true)
  _$$WideningFirstImplCopyWith<_$WideningFirstImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WideningSecondImplCopyWith<$Res>
    implements $WideningCopyWith<$Res> {
  factory _$$WideningSecondImplCopyWith(_$WideningSecondImpl value,
          $Res Function(_$WideningSecondImpl) then) =
      __$$WideningSecondImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int a, num b, int? c, double d, List<int>? e});
}

/// @nodoc
class __$$WideningSecondImplCopyWithImpl<$Res>
    extends _$WideningCopyWithImpl<$Res, _$WideningSecondImpl>
    implements _$$WideningSecondImplCopyWith<$Res> {
  __$$WideningSecondImplCopyWithImpl(
      _$WideningSecondImpl _value, $Res Function(_$WideningSecondImpl) _then)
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
    return _then(_$WideningSecondImpl(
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

class _$WideningSecondImpl implements WideningSecond {
  const _$WideningSecondImpl(this.a, this.b, this.c, this.d, final List<int>? e)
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
    if (_e is EqualUnmodifiableListView) return _e;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Widening.second(a: $a, b: $b, c: $c, d: $d, e: $e)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WideningSecondImpl &&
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
  _$$WideningSecondImplCopyWith<_$WideningSecondImpl> get copyWith =>
      __$$WideningSecondImplCopyWithImpl<_$WideningSecondImpl>(
          this, _$identity);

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
      final double d, final List<int>? e) = _$WideningSecondImpl;

  @override
  int get a;
  @override
  num get b;
  @override
  int? get c;
  @override
  double get d;
  @override
  List<int>? get e;
  @override
  @JsonKey(ignore: true)
  _$$WideningSecondImplCopyWith<_$WideningSecondImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Narrowing {
  Object? get a => throw _privateConstructorUsedError;
  int? get b => throw _privateConstructorUsedError;
  num get c => throw _privateConstructorUsedError;
  Leaf? get d => throw _privateConstructorUsedError;
  Leaf? get e => throw _privateConstructorUsedError;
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

  @JsonKey(ignore: true)
  $NarrowingCopyWith<Narrowing> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NarrowingCopyWith<$Res> {
  factory $NarrowingCopyWith(Narrowing value, $Res Function(Narrowing) then) =
      _$NarrowingCopyWithImpl<$Res, Narrowing>;
  @useResult
  $Res call({int b, Leaf d, Leaf e});

  $LeafCopyWith<$Res>? get d;
  $LeafCopyWith<$Res>? get e;
}

/// @nodoc
class _$NarrowingCopyWithImpl<$Res, $Val extends Narrowing>
    implements $NarrowingCopyWith<$Res> {
  _$NarrowingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? b = null,
    Object? d = null,
    Object? e = null,
  }) {
    return _then(_value.copyWith(
      b: null == b
          ? _value.b!
          : b // ignore: cast_nullable_to_non_nullable
              as int,
      d: null == d
          ? _value.d!
          : d // ignore: cast_nullable_to_non_nullable
              as Leaf,
      e: null == e
          ? _value.e!
          : e // ignore: cast_nullable_to_non_nullable
              as Leaf,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get d {
    if (_value.d == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.d!, (value) {
      return _then(_value.copyWith(d: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get e {
    if (_value.e == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.e!, (value) {
      return _then(_value.copyWith(e: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NarrowingFirstImplCopyWith<$Res>
    implements $NarrowingCopyWith<$Res> {
  factory _$$NarrowingFirstImplCopyWith(_$NarrowingFirstImpl value,
          $Res Function(_$NarrowingFirstImpl) then) =
      __$$NarrowingFirstImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int a, int? b, num c, Leaf? d, Leaf e});

  @override
  $LeafCopyWith<$Res>? get d;
  @override
  $LeafCopyWith<$Res> get e;
}

/// @nodoc
class __$$NarrowingFirstImplCopyWithImpl<$Res>
    extends _$NarrowingCopyWithImpl<$Res, _$NarrowingFirstImpl>
    implements _$$NarrowingFirstImplCopyWith<$Res> {
  __$$NarrowingFirstImplCopyWithImpl(
      _$NarrowingFirstImpl _value, $Res Function(_$NarrowingFirstImpl) _then)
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
    return _then(_$NarrowingFirstImpl(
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
  $LeafCopyWith<$Res> get e {
    return $LeafCopyWith<$Res>(_value.e, (value) {
      return _then(_value.copyWith(e: value));
    });
  }
}

/// @nodoc

class _$NarrowingFirstImpl implements NarrowingFirst {
  const _$NarrowingFirstImpl(this.a, this.b, this.c, {this.d, required this.e});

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
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NarrowingFirstImpl &&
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
  _$$NarrowingFirstImplCopyWith<_$NarrowingFirstImpl> get copyWith =>
      __$$NarrowingFirstImplCopyWithImpl<_$NarrowingFirstImpl>(
          this, _$identity);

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
      {final Leaf? d, required final Leaf e}) = _$NarrowingFirstImpl;

  @override
  int get a;
  @override
  int? get b;
  @override
  num get c;
  @override
  Leaf? get d;
  @override
  Leaf get e;
  @override
  @JsonKey(ignore: true)
  _$$NarrowingFirstImplCopyWith<_$NarrowingFirstImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NarrowingSecondImplCopyWith<$Res>
    implements $NarrowingCopyWith<$Res> {
  factory _$$NarrowingSecondImplCopyWith(_$NarrowingSecondImpl value,
          $Res Function(_$NarrowingSecondImpl) then) =
      __$$NarrowingSecondImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Object? a, int b, int c, Leaf d, Leaf? e});

  @override
  $LeafCopyWith<$Res> get d;
  @override
  $LeafCopyWith<$Res>? get e;
}

/// @nodoc
class __$$NarrowingSecondImplCopyWithImpl<$Res>
    extends _$NarrowingCopyWithImpl<$Res, _$NarrowingSecondImpl>
    implements _$$NarrowingSecondImplCopyWith<$Res> {
  __$$NarrowingSecondImplCopyWithImpl(
      _$NarrowingSecondImpl _value, $Res Function(_$NarrowingSecondImpl) _then)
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
    return _then(_$NarrowingSecondImpl(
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
}

/// @nodoc

class _$NarrowingSecondImpl implements NarrowingSecond {
  const _$NarrowingSecondImpl(this.a, this.b, this.c,
      {required this.d, this.e});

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
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NarrowingSecondImpl &&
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
  _$$NarrowingSecondImplCopyWith<_$NarrowingSecondImpl> get copyWith =>
      __$$NarrowingSecondImplCopyWithImpl<_$NarrowingSecondImpl>(
          this, _$identity);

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
      {required final Leaf d, final Leaf? e}) = _$NarrowingSecondImpl;

  @override
  Object? get a;
  @override
  int get b;
  @override
  int get c;
  @override
  Leaf get d;
  @override
  Leaf? get e;
  @override
  @JsonKey(ignore: true)
  _$$NarrowingSecondImplCopyWith<_$NarrowingSecondImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Returning {
  num get a => throw _privateConstructorUsedError;
  int? get b => throw _privateConstructorUsedError;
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

  @JsonKey(ignore: true)
  $ReturningCopyWith<Returning> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReturningCopyWith<$Res> {
  factory $ReturningCopyWith(Returning value, $Res Function(Returning) then) =
      _$ReturningCopyWithImpl<$Res, Returning>;
  @useResult
  $Res call({int b});
}

/// @nodoc
class _$ReturningCopyWithImpl<$Res, $Val extends Returning>
    implements $ReturningCopyWith<$Res> {
  _$ReturningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? b = null,
  }) {
    return _then(_value.copyWith(
      b: null == b
          ? _value.b!
          : b // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReturningFirstImplCopyWith<$Res>
    implements $ReturningCopyWith<$Res> {
  factory _$$ReturningFirstImplCopyWith(_$ReturningFirstImpl value,
          $Res Function(_$ReturningFirstImpl) then) =
      __$$ReturningFirstImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int a, int? b});
}

/// @nodoc
class __$$ReturningFirstImplCopyWithImpl<$Res>
    extends _$ReturningCopyWithImpl<$Res, _$ReturningFirstImpl>
    implements _$$ReturningFirstImplCopyWith<$Res> {
  __$$ReturningFirstImplCopyWithImpl(
      _$ReturningFirstImpl _value, $Res Function(_$ReturningFirstImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = freezed,
  }) {
    return _then(_$ReturningFirstImpl(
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

class _$ReturningFirstImpl implements ReturningFirst {
  const _$ReturningFirstImpl(this.a, this.b);

  @override
  final int a;
  @override
  final int? b;

  @override
  String toString() {
    return 'Returning.first(a: $a, b: $b)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReturningFirstImpl &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReturningFirstImplCopyWith<_$ReturningFirstImpl> get copyWith =>
      __$$ReturningFirstImplCopyWithImpl<_$ReturningFirstImpl>(
          this, _$identity);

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
  const factory ReturningFirst(final int a, final int? b) =
      _$ReturningFirstImpl;

  @override
  int get a;
  @override
  int? get b;
  @override
  @JsonKey(ignore: true)
  _$$ReturningFirstImplCopyWith<_$ReturningFirstImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReturningSecondImplCopyWith<$Res>
    implements $ReturningCopyWith<$Res> {
  factory _$$ReturningSecondImplCopyWith(_$ReturningSecondImpl value,
          $Res Function(_$ReturningSecondImpl) then) =
      __$$ReturningSecondImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({num a, int b});
}

/// @nodoc
class __$$ReturningSecondImplCopyWithImpl<$Res>
    extends _$ReturningCopyWithImpl<$Res, _$ReturningSecondImpl>
    implements _$$ReturningSecondImplCopyWith<$Res> {
  __$$ReturningSecondImplCopyWithImpl(
      _$ReturningSecondImpl _value, $Res Function(_$ReturningSecondImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = null,
  }) {
    return _then(_$ReturningSecondImpl(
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

class _$ReturningSecondImpl implements ReturningSecond {
  const _$ReturningSecondImpl(this.a, this.b);

  @override
  final num a;
  @override
  final int b;

  @override
  String toString() {
    return 'Returning.second(a: $a, b: $b)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReturningSecondImpl &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReturningSecondImplCopyWith<_$ReturningSecondImpl> get copyWith =>
      __$$ReturningSecondImplCopyWithImpl<_$ReturningSecondImpl>(
          this, _$identity);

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
  const factory ReturningSecond(final num a, final int b) =
      _$ReturningSecondImpl;

  @override
  num get a;
  @override
  int get b;
  @override
  @JsonKey(ignore: true)
  _$$ReturningSecondImplCopyWith<_$ReturningSecondImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReturningThirdImplCopyWith<$Res>
    implements $ReturningCopyWith<$Res> {
  factory _$$ReturningThirdImplCopyWith(_$ReturningThirdImpl value,
          $Res Function(_$ReturningThirdImpl) then) =
      __$$ReturningThirdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int a, int? b});
}

/// @nodoc
class __$$ReturningThirdImplCopyWithImpl<$Res>
    extends _$ReturningCopyWithImpl<$Res, _$ReturningThirdImpl>
    implements _$$ReturningThirdImplCopyWith<$Res> {
  __$$ReturningThirdImplCopyWithImpl(
      _$ReturningThirdImpl _value, $Res Function(_$ReturningThirdImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = freezed,
  }) {
    return _then(_$ReturningThirdImpl(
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

class _$ReturningThirdImpl implements ReturningThird {
  const _$ReturningThirdImpl(this.a, this.b);

  @override
  final int a;
  @override
  final int? b;

  @override
  String toString() {
    return 'Returning.third(a: $a, b: $b)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReturningThirdImpl &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReturningThirdImplCopyWith<_$ReturningThirdImpl> get copyWith =>
      __$$ReturningThirdImplCopyWithImpl<_$ReturningThirdImpl>(
          this, _$identity);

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
  const factory ReturningThird(final int a, final int? b) =
      _$ReturningThirdImpl;

  @override
  int get a;
  @override
  int? get b;
  @override
  @JsonKey(ignore: true)
  _$$ReturningThirdImplCopyWith<_$ReturningThirdImpl> get copyWith =>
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
abstract class _$$LeafImplCopyWith<$Res> implements $LeafCopyWith<$Res> {
  factory _$$LeafImplCopyWith(
          _$LeafImpl value, $Res Function(_$LeafImpl) then) =
      __$$LeafImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$LeafImplCopyWithImpl<$Res>
    extends _$LeafCopyWithImpl<$Res, _$LeafImpl>
    implements _$$LeafImplCopyWith<$Res> {
  __$$LeafImplCopyWithImpl(_$LeafImpl _value, $Res Function(_$LeafImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$LeafImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$LeafImpl implements _Leaf {
  const _$LeafImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Leaf(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeafImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeafImplCopyWith<_$LeafImpl> get copyWith =>
      __$$LeafImplCopyWithImpl<_$LeafImpl>(this, _$identity);
}

abstract class _Leaf implements Leaf {
  const factory _Leaf(final int id) = _$LeafImpl;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$LeafImplCopyWith<_$LeafImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
abstract class _$$BoundImplCopyWith<T extends Object, U, $Res>
    implements $BoundCopyWith<T, U, $Res> {
  factory _$$BoundImplCopyWith(
          _$BoundImpl<T, U> value, $Res Function(_$BoundImpl<T, U>) then) =
      __$$BoundImplCopyWithImpl<T, U, $Res>;
  @override
  @useResult
  $Res call({T? a, T b, U? c, List<T?>? d});
}

/// @nodoc
class __$$BoundImplCopyWithImpl<T extends Object, U, $Res>
    extends _$BoundCopyWithImpl<T, U, $Res, _$BoundImpl<T, U>>
    implements _$$BoundImplCopyWith<T, U, $Res> {
  __$$BoundImplCopyWithImpl(
      _$BoundImpl<T, U> _value, $Res Function(_$BoundImpl<T, U>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
    Object? b = null,
    Object? c = freezed,
    Object? d = freezed,
  }) {
    return _then(_$BoundImpl<T, U>(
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

class _$BoundImpl<T extends Object, U> implements _Bound<T, U> {
  const _$BoundImpl(this.a, this.b, this.c, final List<T?>? d) : _d = d;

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
    if (_d is EqualUnmodifiableListView) return _d;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Bound<$T, $U>(a: $a, b: $b, c: $c, d: $d)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BoundImpl<T, U> &&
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
  _$$BoundImplCopyWith<T, U, _$BoundImpl<T, U>> get copyWith =>
      __$$BoundImplCopyWithImpl<T, U, _$BoundImpl<T, U>>(this, _$identity);
}

abstract class _Bound<T extends Object, U> implements Bound<T, U> {
  const factory _Bound(final T? a, final T b, final U? c, final List<T?>? d) =
      _$BoundImpl<T, U>;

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
  _$$BoundImplCopyWith<T, U, _$BoundImpl<T, U>> get copyWith =>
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
abstract class _$$DecoratedImplCopyWith<$Res>
    implements $DecoratedCopyWith<$Res> {
  factory _$$DecoratedImplCopyWith(
          _$DecoratedImpl value, $Res Function(_$DecoratedImpl) then) =
      __$$DecoratedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$DecoratedImplCopyWithImpl<$Res>
    extends _$DecoratedCopyWithImpl<$Res, _$DecoratedImpl>
    implements _$$DecoratedImplCopyWith<$Res> {
  __$$DecoratedImplCopyWithImpl(
      _$DecoratedImpl _value, $Res Function(_$DecoratedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$DecoratedImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$DecoratedImpl with Labelled<String> implements _Decorated {
  const _$DecoratedImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Decorated(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DecoratedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DecoratedImplCopyWith<_$DecoratedImpl> get copyWith =>
      __$$DecoratedImplCopyWithImpl<_$DecoratedImpl>(this, _$identity);
}

abstract class _Decorated implements Decorated, Tagged<int>, Labelled<String> {
  const factory _Decorated(final int id) = _$DecoratedImpl;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$DecoratedImplCopyWith<_$DecoratedImpl> get copyWith =>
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
abstract class _$$OneImplCopyWith<T, $Res>
    implements $Do$llarCopyWith<T, $Res> {
  factory _$$OneImplCopyWith(
          _$OneImpl<T> value, $Res Function(_$OneImpl<T>) then) =
      __$$OneImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$OneImplCopyWithImpl<T, $Res>
    extends _$Do$llarCopyWithImpl<T, $Res, _$OneImpl<T>>
    implements _$$OneImplCopyWith<T, $Res> {
  __$$OneImplCopyWithImpl(
      _$OneImpl<T> _value, $Res Function(_$OneImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$OneImpl<T>(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$OneImpl<T> implements _One<T> {
  const _$OneImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Do\$llar<$T>.one\$x(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OneImpl<T> &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OneImplCopyWith<T, _$OneImpl<T>> get copyWith =>
      __$$OneImplCopyWithImpl<T, _$OneImpl<T>>(this, _$identity);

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
  const factory _One(final int id) = _$OneImpl<T>;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$OneImplCopyWith<T, _$OneImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TwoImplCopyWith<T, $Res>
    implements $Do$llarCopyWith<T, $Res> {
  factory _$$TwoImplCopyWith(
          _$TwoImpl<T> value, $Res Function(_$TwoImpl<T>) then) =
      __$$TwoImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$TwoImplCopyWithImpl<T, $Res>
    extends _$Do$llarCopyWithImpl<T, $Res, _$TwoImpl<T>>
    implements _$$TwoImplCopyWith<T, $Res> {
  __$$TwoImplCopyWithImpl(
      _$TwoImpl<T> _value, $Res Function(_$TwoImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$TwoImpl<T>(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$TwoImpl<T> implements _Two<T> {
  const _$TwoImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Do\$llar<$T>.two(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TwoImpl<T> &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TwoImplCopyWith<T, _$TwoImpl<T>> get copyWith =>
      __$$TwoImplCopyWithImpl<T, _$TwoImpl<T>>(this, _$identity);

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
  const factory _Two(final int id) = _$TwoImpl<T>;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$TwoImplCopyWith<T, _$TwoImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Unresolved {
  Item$<Missing> get item => throw _privateConstructorUsedError;
  List<Missing> get list => throw _privateConstructorUsedError;
  Map<String, dynamic> get map => throw _privateConstructorUsedError;
  Set<List<Missing>> get deep => throw _privateConstructorUsedError;
  Any$ get any => throw _privateConstructorUsedError;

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
      {Item$<Missing> item,
      List<Missing> list,
      Map<String, dynamic> map,
      Set<List<Missing>> deep,
      Any$ any});

  $Item$CopyWith<InvalidType, $Res> get item;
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
    Object? any = freezed,
  }) {
    return _then(_value.copyWith(
      item: null == item
          ? _value.item
          : item // ignore: cast_nullable_to_non_nullable
              as Item$<Missing>,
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
      any: freezed == any
          ? _value.any
          : any // ignore: cast_nullable_to_non_nullable
              as Any$,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $Item$CopyWith<InvalidType, $Res> get item {
    return $Item$CopyWith<InvalidType, $Res>(_value.item, (value) {
      return _then(_value.copyWith(item: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UnresolvedImplCopyWith<$Res>
    implements $UnresolvedCopyWith<$Res> {
  factory _$$UnresolvedImplCopyWith(
          _$UnresolvedImpl value, $Res Function(_$UnresolvedImpl) then) =
      __$$UnresolvedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Item$<Missing> item,
      List<Missing> list,
      Map<String, dynamic> map,
      Set<List<Missing>> deep,
      Any$ any});

  @override
  $Item$CopyWith<InvalidType, $Res> get item;
}

/// @nodoc
class __$$UnresolvedImplCopyWithImpl<$Res>
    extends _$UnresolvedCopyWithImpl<$Res, _$UnresolvedImpl>
    implements _$$UnresolvedImplCopyWith<$Res> {
  __$$UnresolvedImplCopyWithImpl(
      _$UnresolvedImpl _value, $Res Function(_$UnresolvedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? item = null,
    Object? list = null,
    Object? map = null,
    Object? deep = null,
    Object? any = freezed,
  }) {
    return _then(_$UnresolvedImpl(
      item: null == item
          ? _value.item
          : item // ignore: cast_nullable_to_non_nullable
              as Item$<Missing>,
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
      any: freezed == any
          ? _value.any
          : any // ignore: cast_nullable_to_non_nullable
              as Any$,
    ));
  }
}

/// @nodoc

class _$UnresolvedImpl implements _Unresolved {
  const _$UnresolvedImpl(
      {required this.item,
      required final List<Missing> list,
      required final Map<String, dynamic> map,
      required final Set<List<Missing>> deep,
      required this.any})
      : _list = list,
        _map = map,
        _deep = deep;

  @override
  final Item$<Missing> item;
  final List<Missing> _list;
  @override
  List<Missing> get list {
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_list);
  }

  final Map<String, dynamic> _map;
  @override
  Map<String, dynamic> get map {
    if (_map is EqualUnmodifiableMapView) return _map;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_map);
  }

  final Set<List<Missing>> _deep;
  @override
  Set<List<Missing>> get deep {
    if (_deep is EqualUnmodifiableSetView) return _deep;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_deep);
  }

  @override
  final Any$ any;

  @override
  String toString() {
    return 'Unresolved(item: $item, list: $list, map: $map, deep: $deep, any: $any)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnresolvedImpl &&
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
  _$$UnresolvedImplCopyWith<_$UnresolvedImpl> get copyWith =>
      __$$UnresolvedImplCopyWithImpl<_$UnresolvedImpl>(this, _$identity);
}

abstract class _Unresolved implements Unresolved {
  const factory _Unresolved(
      {required final Item$<Missing> item,
      required final List<Missing> list,
      required final Map<String, dynamic> map,
      required final Set<List<Missing>> deep,
      required final Any$ any}) = _$UnresolvedImpl;

  @override
  Item$<Missing> get item;
  @override
  List<Missing> get list;
  @override
  Map<String, dynamic> get map;
  @override
  Set<List<Missing>> get deep;
  @override
  Any$ get any;
  @override
  @JsonKey(ignore: true)
  _$$UnresolvedImplCopyWith<_$UnresolvedImpl> get copyWith =>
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
    Object? value = freezed,
  }) {
    return _then(_value.copyWith(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$Item$ImplCopyWith<T, $Res>
    implements $Item$CopyWith<T, $Res> {
  factory _$$Item$ImplCopyWith(
          _$Item$Impl<T> value, $Res Function(_$Item$Impl<T>) then) =
      __$$Item$ImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({T value});
}

/// @nodoc
class __$$Item$ImplCopyWithImpl<T, $Res>
    extends _$Item$CopyWithImpl<T, $Res, _$Item$Impl<T>>
    implements _$$Item$ImplCopyWith<T, $Res> {
  __$$Item$ImplCopyWithImpl(
      _$Item$Impl<T> _value, $Res Function(_$Item$Impl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
  }) {
    return _then(_$Item$Impl<T>(
      freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$Item$Impl<T> implements _Item$<T> {
  const _$Item$Impl(this.value);

  @override
  final T value;

  @override
  String toString() {
    return 'Item\$<$T>(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Item$Impl<T> &&
            const DeepCollectionEquality().equals(other.value, value));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(value));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$Item$ImplCopyWith<T, _$Item$Impl<T>> get copyWith =>
      __$$Item$ImplCopyWithImpl<T, _$Item$Impl<T>>(this, _$identity);
}

abstract class _Item$<T> implements Item$<T> {
  const factory _Item$(final T value) = _$Item$Impl<T>;

  @override
  T get value;
  @override
  @JsonKey(ignore: true)
  _$$Item$ImplCopyWith<T, _$Item$Impl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Forwarded {
  int get id => throw _privateConstructorUsedError;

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
abstract class _$$ForwardedImplCopyWith<$Res>
    implements $ForwardedCopyWith<$Res> {
  factory _$$ForwardedImplCopyWith(
          _$ForwardedImpl value, $Res Function(_$ForwardedImpl) then) =
      __$$ForwardedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$ForwardedImplCopyWithImpl<$Res>
    extends _$ForwardedCopyWithImpl<$Res, _$ForwardedImpl>
    implements _$$ForwardedImplCopyWith<$Res> {
  __$$ForwardedImplCopyWithImpl(
      _$ForwardedImpl _value, $Res Function(_$ForwardedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$ForwardedImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ForwardedImpl implements _Forwarded {
  const _$ForwardedImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'Forwarded(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForwardedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ForwardedImplCopyWith<_$ForwardedImpl> get copyWith =>
      __$$ForwardedImplCopyWithImpl<_$ForwardedImpl>(this, _$identity);
}

abstract class _Forwarded implements Forwarded {
  const factory _Forwarded(final int id) = _$ForwardedImpl;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$ForwardedImplCopyWith<_$ForwardedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
