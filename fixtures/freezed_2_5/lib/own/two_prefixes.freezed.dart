// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'two_prefixes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TwoPrefixes {
  a.Shape get first => throw _privateConstructorUsedError;
  a.Box<Shape> get box => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $TwoPrefixesCopyWith<TwoPrefixes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TwoPrefixesCopyWith<$Res> {
  factory $TwoPrefixesCopyWith(
          TwoPrefixes value, $Res Function(TwoPrefixes) then) =
      _$TwoPrefixesCopyWithImpl<$Res, TwoPrefixes>;
  @useResult
  $Res call({a.Shape first, a.Box<Shape> box});
}

/// @nodoc
class _$TwoPrefixesCopyWithImpl<$Res, $Val extends TwoPrefixes>
    implements $TwoPrefixesCopyWith<$Res> {
  _$TwoPrefixesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? first = null,
    Object? box = null,
  }) {
    return _then(_value.copyWith(
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as a.Shape,
      box: null == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as a.Box<Shape>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TwoPrefixesImplCopyWith<$Res>
    implements $TwoPrefixesCopyWith<$Res> {
  factory _$$TwoPrefixesImplCopyWith(
          _$TwoPrefixesImpl value, $Res Function(_$TwoPrefixesImpl) then) =
      __$$TwoPrefixesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({a.Shape first, a.Box<Shape> box});
}

/// @nodoc
class __$$TwoPrefixesImplCopyWithImpl<$Res>
    extends _$TwoPrefixesCopyWithImpl<$Res, _$TwoPrefixesImpl>
    implements _$$TwoPrefixesImplCopyWith<$Res> {
  __$$TwoPrefixesImplCopyWithImpl(
      _$TwoPrefixesImpl _value, $Res Function(_$TwoPrefixesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? first = null,
    Object? box = null,
  }) {
    return _then(_$TwoPrefixesImpl(
      first: null == first
          ? _value.first
          : first // ignore: cast_nullable_to_non_nullable
              as a.Shape,
      box: null == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as a.Box<Shape>,
    ));
  }
}

/// @nodoc

class _$TwoPrefixesImpl implements _TwoPrefixes {
  const _$TwoPrefixesImpl({required this.first, required this.box});

  @override
  final a.Shape first;
  @override
  final a.Box<Shape> box;

  @override
  String toString() {
    return 'TwoPrefixes(first: $first, box: $box)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TwoPrefixesImpl &&
            (identical(other.first, first) || other.first == first) &&
            (identical(other.box, box) || other.box == box));
  }

  @override
  int get hashCode => Object.hash(runtimeType, first, box);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TwoPrefixesImplCopyWith<_$TwoPrefixesImpl> get copyWith =>
      __$$TwoPrefixesImplCopyWithImpl<_$TwoPrefixesImpl>(this, _$identity);
}

abstract class _TwoPrefixes implements TwoPrefixes {
  const factory _TwoPrefixes(
      {required final a.Shape first,
      required final a.Box<Shape> box}) = _$TwoPrefixesImpl;

  @override
  a.Shape get first;
  @override
  a.Box<Shape> get box;
  @override
  @JsonKey(ignore: true)
  _$$TwoPrefixesImplCopyWith<_$TwoPrefixesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
