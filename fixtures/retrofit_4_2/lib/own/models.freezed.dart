// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

FrozenItem _$FrozenItemFromJson(Map<String, dynamic> json) {
  return _FrozenItem.fromJson(json);
}

/// @nodoc
mixin _$FrozenItem {
  String get id => throw _privateConstructorUsedError;
  int? get count => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FrozenItemCopyWith<FrozenItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FrozenItemCopyWith<$Res> {
  factory $FrozenItemCopyWith(
          FrozenItem value, $Res Function(FrozenItem) then) =
      _$FrozenItemCopyWithImpl<$Res, FrozenItem>;
  @useResult
  $Res call({String id, int? count});
}

/// @nodoc
class _$FrozenItemCopyWithImpl<$Res, $Val extends FrozenItem>
    implements $FrozenItemCopyWith<$Res> {
  _$FrozenItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? count = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      count: freezed == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_FrozenItemCopyWith<$Res>
    implements $FrozenItemCopyWith<$Res> {
  factory _$$_FrozenItemCopyWith(
          _$_FrozenItem value, $Res Function(_$_FrozenItem) then) =
      __$$_FrozenItemCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, int? count});
}

/// @nodoc
class __$$_FrozenItemCopyWithImpl<$Res>
    extends _$FrozenItemCopyWithImpl<$Res, _$_FrozenItem>
    implements _$$_FrozenItemCopyWith<$Res> {
  __$$_FrozenItemCopyWithImpl(
      _$_FrozenItem _value, $Res Function(_$_FrozenItem) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? count = freezed,
  }) {
    return _then(_$_FrozenItem(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      count: freezed == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_FrozenItem implements _FrozenItem {
  const _$_FrozenItem({required this.id, this.count});

  factory _$_FrozenItem.fromJson(Map<String, dynamic> json) =>
      _$$_FrozenItemFromJson(json);

  @override
  final String id;
  @override
  final int? count;

  @override
  String toString() {
    return 'FrozenItem(id: $id, count: $count)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_FrozenItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, count);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_FrozenItemCopyWith<_$_FrozenItem> get copyWith =>
      __$$_FrozenItemCopyWithImpl<_$_FrozenItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_FrozenItemToJson(
      this,
    );
  }
}

abstract class _FrozenItem implements FrozenItem {
  const factory _FrozenItem({required final String id, final int? count}) =
      _$_FrozenItem;

  factory _FrozenItem.fromJson(Map<String, dynamic> json) =
      _$_FrozenItem.fromJson;

  @override
  String get id;
  @override
  int? get count;
  @override
  @JsonKey(ignore: true)
  _$$_FrozenItemCopyWith<_$_FrozenItem> get copyWith =>
      throw _privateConstructorUsedError;
}
