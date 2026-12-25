// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'deep_leaf.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$Leaf {
  int get a => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LeafCopyWith<Leaf> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeafCopyWith<$Res> {
  factory $LeafCopyWith(Leaf value, $Res Function(Leaf) then) =
      _$LeafCopyWithImpl<$Res, Leaf>;
  @useResult
  $Res call({int a});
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
abstract class _$$_LeafCopyWith<$Res> implements $LeafCopyWith<$Res> {
  factory _$$_LeafCopyWith(_$_Leaf value, $Res Function(_$_Leaf) then) =
      __$$_LeafCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int a});
}

/// @nodoc
class __$$_LeafCopyWithImpl<$Res> extends _$LeafCopyWithImpl<$Res, _$_Leaf>
    implements _$$_LeafCopyWith<$Res> {
  __$$_LeafCopyWithImpl(_$_Leaf _value, $Res Function(_$_Leaf) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
  }) {
    return _then(_$_Leaf(
      null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$_Leaf implements _Leaf {
  const _$_Leaf(this.a);

  @override
  final int a;

  @override
  String toString() {
    return 'Leaf(a: $a)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Leaf &&
            (identical(other.a, a) || other.a == a));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_LeafCopyWith<_$_Leaf> get copyWith =>
      __$$_LeafCopyWithImpl<_$_Leaf>(this, _$identity);
}

abstract class _Leaf implements Leaf {
  const factory _Leaf(final int a) = _$_Leaf;

  @override
  int get a;
  @override
  @JsonKey(ignore: true)
  _$$_LeafCopyWith<_$_Leaf> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Box<T> {
  T get value => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $BoxCopyWith<T, Box<T>> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BoxCopyWith<T, $Res> {
  factory $BoxCopyWith(Box<T> value, $Res Function(Box<T>) then) =
      _$BoxCopyWithImpl<T, $Res, Box<T>>;
  @useResult
  $Res call({T value});
}

/// @nodoc
class _$BoxCopyWithImpl<T, $Res, $Val extends Box<T>>
    implements $BoxCopyWith<T, $Res> {
  _$BoxCopyWithImpl(this._value, this._then);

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
abstract class _$$_BoxCopyWith<T, $Res> implements $BoxCopyWith<T, $Res> {
  factory _$$_BoxCopyWith(_$_Box<T> value, $Res Function(_$_Box<T>) then) =
      __$$_BoxCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({T value});
}

/// @nodoc
class __$$_BoxCopyWithImpl<T, $Res>
    extends _$BoxCopyWithImpl<T, $Res, _$_Box<T>>
    implements _$$_BoxCopyWith<T, $Res> {
  __$$_BoxCopyWithImpl(_$_Box<T> _value, $Res Function(_$_Box<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$_Box<T>(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$_Box<T> implements _Box<T> {
  const _$_Box(this.value);

  @override
  final T value;

  @override
  String toString() {
    return 'Box<$T>(value: $value)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Box<T> &&
            const DeepCollectionEquality().equals(other.value, value));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(value));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_BoxCopyWith<T, _$_Box<T>> get copyWith =>
      __$$_BoxCopyWithImpl<T, _$_Box<T>>(this, _$identity);
}

abstract class _Box<T> implements Box<T> {
  const factory _Box(final T value) = _$_Box<T>;

  @override
  T get value;
  @override
  @JsonKey(ignore: true)
  _$$_BoxCopyWith<T, _$_Box<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$NoCopy {
  int get a => throw _privateConstructorUsedError;
}

/// @nodoc

class _$_NoCopy implements _NoCopy {
  const _$_NoCopy(this.a);

  @override
  final int a;

  @override
  String toString() {
    return 'NoCopy(a: $a)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_NoCopy &&
            (identical(other.a, a) || other.a == a));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a);
}

abstract class _NoCopy implements NoCopy {
  const factory _NoCopy(final int a) = _$_NoCopy;

  @override
  int get a;
}

/// @nodoc
mixin _$Both {
  Leaf get leaf => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Leaf leaf) left,
    required TResult Function(Leaf leaf, Box<int>? box) right,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Leaf leaf)? left,
    TResult? Function(Leaf leaf, Box<int>? box)? right,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Leaf leaf)? left,
    TResult Function(Leaf leaf, Box<int>? box)? right,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Left value) left,
    required TResult Function(Right value) right,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Left value)? left,
    TResult? Function(Right value)? right,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Left value)? left,
    TResult Function(Right value)? right,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $BothCopyWith<Both> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BothCopyWith<$Res> {
  factory $BothCopyWith(Both value, $Res Function(Both) then) =
      _$BothCopyWithImpl<$Res, Both>;
  @useResult
  $Res call({Leaf leaf});

  $LeafCopyWith<$Res> get leaf;
}

/// @nodoc
class _$BothCopyWithImpl<$Res, $Val extends Both>
    implements $BothCopyWith<$Res> {
  _$BothCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
  }) {
    return _then(_value.copyWith(
      leaf: null == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as Leaf,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res> get leaf {
    return $LeafCopyWith<$Res>(_value.leaf, (value) {
      return _then(_value.copyWith(leaf: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LeftCopyWith<$Res> implements $BothCopyWith<$Res> {
  factory _$$LeftCopyWith(_$Left value, $Res Function(_$Left) then) =
      __$$LeftCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Leaf leaf});

  @override
  $LeafCopyWith<$Res> get leaf;
}

/// @nodoc
class __$$LeftCopyWithImpl<$Res> extends _$BothCopyWithImpl<$Res, _$Left>
    implements _$$LeftCopyWith<$Res> {
  __$$LeftCopyWithImpl(_$Left _value, $Res Function(_$Left) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
  }) {
    return _then(_$Left(
      null == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as Leaf,
    ));
  }
}

/// @nodoc

class _$Left implements Left {
  const _$Left(this.leaf);

  @override
  final Leaf leaf;

  @override
  String toString() {
    return 'Both.left(leaf: $leaf)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Left &&
            (identical(other.leaf, leaf) || other.leaf == leaf));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leaf);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeftCopyWith<_$Left> get copyWith =>
      __$$LeftCopyWithImpl<_$Left>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Leaf leaf) left,
    required TResult Function(Leaf leaf, Box<int>? box) right,
  }) {
    return left(leaf);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Leaf leaf)? left,
    TResult? Function(Leaf leaf, Box<int>? box)? right,
  }) {
    return left?.call(leaf);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Leaf leaf)? left,
    TResult Function(Leaf leaf, Box<int>? box)? right,
    required TResult orElse(),
  }) {
    if (left != null) {
      return left(leaf);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Left value) left,
    required TResult Function(Right value) right,
  }) {
    return left(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Left value)? left,
    TResult? Function(Right value)? right,
  }) {
    return left?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Left value)? left,
    TResult Function(Right value)? right,
    required TResult orElse(),
  }) {
    if (left != null) {
      return left(this);
    }
    return orElse();
  }
}

abstract class Left implements Both {
  const factory Left(final Leaf leaf) = _$Left;

  @override
  Leaf get leaf;
  @override
  @JsonKey(ignore: true)
  _$$LeftCopyWith<_$Left> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RightCopyWith<$Res> implements $BothCopyWith<$Res> {
  factory _$$RightCopyWith(_$Right value, $Res Function(_$Right) then) =
      __$$RightCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Leaf leaf, Box<int>? box});

  @override
  $LeafCopyWith<$Res> get leaf;
  $BoxCopyWith<int, $Res>? get box;
}

/// @nodoc
class __$$RightCopyWithImpl<$Res> extends _$BothCopyWithImpl<$Res, _$Right>
    implements _$$RightCopyWith<$Res> {
  __$$RightCopyWithImpl(_$Right _value, $Res Function(_$Right) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
    Object? box = freezed,
  }) {
    return _then(_$Right(
      null == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as Leaf,
      freezed == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as Box<int>?,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $BoxCopyWith<int, $Res>? get box {
    if (_value.box == null) {
      return null;
    }

    return $BoxCopyWith<int, $Res>(_value.box!, (value) {
      return _then(_value.copyWith(box: value));
    });
  }
}

/// @nodoc

class _$Right implements Right {
  const _$Right(this.leaf, this.box);

  @override
  final Leaf leaf;
  @override
  final Box<int>? box;

  @override
  String toString() {
    return 'Both.right(leaf: $leaf, box: $box)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Right &&
            (identical(other.leaf, leaf) || other.leaf == leaf) &&
            (identical(other.box, box) || other.box == box));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leaf, box);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RightCopyWith<_$Right> get copyWith =>
      __$$RightCopyWithImpl<_$Right>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Leaf leaf) left,
    required TResult Function(Leaf leaf, Box<int>? box) right,
  }) {
    return right(leaf, box);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Leaf leaf)? left,
    TResult? Function(Leaf leaf, Box<int>? box)? right,
  }) {
    return right?.call(leaf, box);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Leaf leaf)? left,
    TResult Function(Leaf leaf, Box<int>? box)? right,
    required TResult orElse(),
  }) {
    if (right != null) {
      return right(leaf, box);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Left value) left,
    required TResult Function(Right value) right,
  }) {
    return right(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Left value)? left,
    TResult? Function(Right value)? right,
  }) {
    return right?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Left value)? left,
    TResult Function(Right value)? right,
    required TResult orElse(),
  }) {
    if (right != null) {
      return right(this);
    }
    return orElse();
  }
}

abstract class Right implements Both {
  const factory Right(final Leaf leaf, final Box<int>? box) = _$Right;

  @override
  Leaf get leaf;
  Box<int>? get box;
  @override
  @JsonKey(ignore: true)
  _$$RightCopyWith<_$Right> get copyWith => throw _privateConstructorUsedError;
}
