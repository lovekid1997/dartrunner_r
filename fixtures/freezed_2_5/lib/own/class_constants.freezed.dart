// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_constants.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ClassConstants {
  @key
  int get a => throw _privateConstructorUsedError;
  @shadowed
  int get b => throw _privateConstructorUsedError;
  @old
  int? get c => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ClassConstantsCopyWith<ClassConstants> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClassConstantsCopyWith<$Res> {
  factory $ClassConstantsCopyWith(
          ClassConstants value, $Res Function(ClassConstants) then) =
      _$ClassConstantsCopyWithImpl<$Res, ClassConstants>;
  @useResult
  $Res call({@key int a, @shadowed int b, @old int? c});
}

/// @nodoc
class _$ClassConstantsCopyWithImpl<$Res, $Val extends ClassConstants>
    implements $ClassConstantsCopyWith<$Res> {
  _$ClassConstantsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = null,
    Object? c = freezed,
  }) {
    return _then(_value.copyWith(
      a: null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
      b: null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int,
      c: freezed == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ClassConstantsImplCopyWith<$Res>
    implements $ClassConstantsCopyWith<$Res> {
  factory _$$ClassConstantsImplCopyWith(_$ClassConstantsImpl value,
          $Res Function(_$ClassConstantsImpl) then) =
      __$$ClassConstantsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@key int a, @shadowed int b, @old int? c});
}

/// @nodoc
class __$$ClassConstantsImplCopyWithImpl<$Res>
    extends _$ClassConstantsCopyWithImpl<$Res, _$ClassConstantsImpl>
    implements _$$ClassConstantsImplCopyWith<$Res> {
  __$$ClassConstantsImplCopyWithImpl(
      _$ClassConstantsImpl _value, $Res Function(_$ClassConstantsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
    Object? b = null,
    Object? c = freezed,
  }) {
    return _then(_$ClassConstantsImpl(
      a: null == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as int,
      b: null == b
          ? _value.b
          : b // ignore: cast_nullable_to_non_nullable
              as int,
      c: freezed == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$ClassConstantsImpl implements _ClassConstants {
  const _$ClassConstantsImpl(
      {@key required this.a, @shadowed required this.b, @old this.c});

  @override
  @key
  final int a;
  @override
  @shadowed
  final int b;
  @override
  @old
  final int? c;

  @override
  String toString() {
    return 'ClassConstants(a: $a, b: $b, c: $c)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClassConstantsImpl &&
            (identical(other.a, a) || other.a == a) &&
            (identical(other.b, b) || other.b == b) &&
            (identical(other.c, c) || other.c == c));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a, b, c);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ClassConstantsImplCopyWith<_$ClassConstantsImpl> get copyWith =>
      __$$ClassConstantsImplCopyWithImpl<_$ClassConstantsImpl>(
          this, _$identity);
}

abstract class _ClassConstants implements ClassConstants {
  const factory _ClassConstants(
      {@key required final int a,
      @shadowed required final int b,
      @old final int? c}) = _$ClassConstantsImpl;

  @override
  @key
  int get a;
  @override
  @shadowed
  int get b;
  @override
  @old
  int? get c;
  @override
  @JsonKey(ignore: true)
  _$$ClassConstantsImplCopyWith<_$ClassConstantsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
