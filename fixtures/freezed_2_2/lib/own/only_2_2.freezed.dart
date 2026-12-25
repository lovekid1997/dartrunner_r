// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'only_2_2.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$WithoutCopy {
  int get id => throw _privateConstructorUsedError;
}

/// @nodoc

class _$_WithoutCopy implements _WithoutCopy {
  const _$_WithoutCopy(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'WithoutCopy(id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_WithoutCopy &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);
}

abstract class _WithoutCopy implements WithoutCopy {
  const factory _WithoutCopy(final int id) = _$_WithoutCopy;

  @override
  int get id;
}

/// @nodoc
mixin _$Item<T> {
  T get value => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ItemCopyWith<T, Item<T>> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemCopyWith<T, $Res> {
  factory $ItemCopyWith(Item<T> value, $Res Function(Item<T>) then) =
      _$ItemCopyWithImpl<T, $Res, Item<T>>;
  @useResult
  $Res call({T value});
}

/// @nodoc
class _$ItemCopyWithImpl<T, $Res, $Val extends Item<T>>
    implements $ItemCopyWith<T, $Res> {
  _$ItemCopyWithImpl(this._value, this._then);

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
abstract class _$$_ItemCopyWith<T, $Res> implements $ItemCopyWith<T, $Res> {
  factory _$$_ItemCopyWith(_$_Item<T> value, $Res Function(_$_Item<T>) then) =
      __$$_ItemCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({T value});
}

/// @nodoc
class __$$_ItemCopyWithImpl<T, $Res>
    extends _$ItemCopyWithImpl<T, $Res, _$_Item<T>>
    implements _$$_ItemCopyWith<T, $Res> {
  __$$_ItemCopyWithImpl(_$_Item<T> _value, $Res Function(_$_Item<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$_Item<T>(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$_Item<T> implements _Item<T> {
  const _$_Item(this.value);

  @override
  final T value;

  @override
  String toString() {
    return 'Item<$T>(value: $value)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Item<T> &&
            const DeepCollectionEquality().equals(other.value, value));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(value));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ItemCopyWith<T, _$_Item<T>> get copyWith =>
      __$$_ItemCopyWithImpl<T, _$_Item<T>>(this, _$identity);
}

abstract class _Item<T> implements Item<T> {
  const factory _Item(final T value) = _$_Item<T>;

  @override
  T get value;
  @override
  @JsonKey(ignore: true)
  _$$_ItemCopyWith<T, _$_Item<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Holder {
  WithoutCopy get without => throw _privateConstructorUsedError;
  Item<Missing> get missing => throw _privateConstructorUsedError;
  void Function(dynamic) get callback => throw _privateConstructorUsedError;
  List<Map<String, Missing>>? get nested => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HolderCopyWith<Holder> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HolderCopyWith<$Res> {
  factory $HolderCopyWith(Holder value, $Res Function(Holder) then) =
      _$HolderCopyWithImpl<$Res, Holder>;
  @useResult
  $Res call(
      {WithoutCopy without,
      Item<Missing> missing,
      void Function(dynamic) callback,
      List<Map<String, Missing>>? nested});

  $WithoutCopyCopyWith<$Res> get without;
  $ItemCopyWith<dynamic, $Res> get missing;
}

/// @nodoc
class _$HolderCopyWithImpl<$Res, $Val extends Holder>
    implements $HolderCopyWith<$Res> {
  _$HolderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? without = null,
    Object? missing = null,
    Object? callback = null,
    Object? nested = freezed,
  }) {
    return _then(_value.copyWith(
      without: null == without
          ? _value.without
          : without // ignore: cast_nullable_to_non_nullable
              as WithoutCopy,
      missing: null == missing
          ? _value.missing
          : missing // ignore: cast_nullable_to_non_nullable
              as Item<Missing>,
      callback: null == callback
          ? _value.callback
          : callback // ignore: cast_nullable_to_non_nullable
              as void Function(dynamic),
      nested: freezed == nested
          ? _value.nested
          : nested // ignore: cast_nullable_to_non_nullable
              as List<Map<String, Missing>>?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $WithoutCopyCopyWith<$Res> get without {
    return $WithoutCopyCopyWith<$Res>(_value.without, (value) {
      return _then(_value.copyWith(without: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ItemCopyWith<dynamic, $Res> get missing {
    return $ItemCopyWith<dynamic, $Res>(_value.missing, (value) {
      return _then(_value.copyWith(missing: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$_HolderCopyWith<$Res> implements $HolderCopyWith<$Res> {
  factory _$$_HolderCopyWith(_$_Holder value, $Res Function(_$_Holder) then) =
      __$$_HolderCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {WithoutCopy without,
      Item<Missing> missing,
      void Function(dynamic) callback,
      List<Map<String, Missing>>? nested});

  @override
  $WithoutCopyCopyWith<$Res> get without;
  @override
  $ItemCopyWith<dynamic, $Res> get missing;
}

/// @nodoc
class __$$_HolderCopyWithImpl<$Res>
    extends _$HolderCopyWithImpl<$Res, _$_Holder>
    implements _$$_HolderCopyWith<$Res> {
  __$$_HolderCopyWithImpl(_$_Holder _value, $Res Function(_$_Holder) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? without = null,
    Object? missing = null,
    Object? callback = null,
    Object? nested = freezed,
  }) {
    return _then(_$_Holder(
      without: null == without
          ? _value.without
          : without // ignore: cast_nullable_to_non_nullable
              as WithoutCopy,
      missing: null == missing
          ? _value.missing
          : missing // ignore: cast_nullable_to_non_nullable
              as Item<Missing>,
      callback: null == callback
          ? _value.callback
          : callback // ignore: cast_nullable_to_non_nullable
              as void Function(dynamic),
      nested: freezed == nested
          ? _value._nested
          : nested // ignore: cast_nullable_to_non_nullable
              as List<Map<String, Missing>>?,
    ));
  }
}

/// @nodoc

class _$_Holder implements _Holder {
  const _$_Holder(
      {required this.without,
      required this.missing,
      required this.callback,
      required final List<Map<String, Missing>>? nested})
      : _nested = nested;

  @override
  final WithoutCopy without;
  @override
  final Item<Missing> missing;
  @override
  final void Function(dynamic) callback;
  final List<Map<String, Missing>>? _nested;
  @override
  List<Map<String, Missing>>? get nested {
    final value = _nested;
    if (value == null) return null;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Holder(without: $without, missing: $missing, callback: $callback, nested: $nested)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Holder &&
            (identical(other.without, without) || other.without == without) &&
            (identical(other.missing, missing) || other.missing == missing) &&
            (identical(other.callback, callback) ||
                other.callback == callback) &&
            const DeepCollectionEquality().equals(other._nested, _nested));
  }

  @override
  int get hashCode => Object.hash(runtimeType, without, missing, callback,
      const DeepCollectionEquality().hash(_nested));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_HolderCopyWith<_$_Holder> get copyWith =>
      __$$_HolderCopyWithImpl<_$_Holder>(this, _$identity);
}

abstract class _Holder implements Holder {
  const factory _Holder(
      {required final WithoutCopy without,
      required final Item<Missing> missing,
      required final void Function(dynamic) callback,
      required final List<Map<String, Missing>>? nested}) = _$_Holder;

  @override
  WithoutCopy get without;
  @override
  Item<Missing> get missing;
  @override
  void Function(dynamic) get callback;
  @override
  List<Map<String, Missing>>? get nested;
  @override
  @JsonKey(ignore: true)
  _$$_HolderCopyWith<_$_Holder> get copyWith =>
      throw _privateConstructorUsedError;
}

Redirected _$RedirectedFromJson(Map<String, dynamic> json) {
  return _Redirected.fromJson(json);
}

/// @nodoc
mixin _$Redirected {
  int get id => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RedirectedCopyWith<Redirected> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RedirectedCopyWith<$Res> {
  factory $RedirectedCopyWith(
          Redirected value, $Res Function(Redirected) then) =
      _$RedirectedCopyWithImpl<$Res, Redirected>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$RedirectedCopyWithImpl<$Res, $Val extends Redirected>
    implements $RedirectedCopyWith<$Res> {
  _$RedirectedCopyWithImpl(this._value, this._then);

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
abstract class _$$_RedirectedCopyWith<$Res>
    implements $RedirectedCopyWith<$Res> {
  factory _$$_RedirectedCopyWith(
          _$_Redirected value, $Res Function(_$_Redirected) then) =
      __$$_RedirectedCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$_RedirectedCopyWithImpl<$Res>
    extends _$RedirectedCopyWithImpl<$Res, _$_Redirected>
    implements _$$_RedirectedCopyWith<$Res> {
  __$$_RedirectedCopyWithImpl(
      _$_Redirected _value, $Res Function(_$_Redirected) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$_Redirected(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_Redirected implements _Redirected {
  const _$_Redirected(this.id);

  factory _$_Redirected.fromJson(Map<String, dynamic> json) =>
      _$$_RedirectedFromJson(json);

  @override
  final int id;

  @override
  String toString() {
    return 'Redirected(id: $id)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Redirected &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_RedirectedCopyWith<_$_Redirected> get copyWith =>
      __$$_RedirectedCopyWithImpl<_$_Redirected>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_RedirectedToJson(
      this,
    );
  }
}

abstract class _Redirected implements Redirected {
  const factory _Redirected(final int id) = _$_Redirected;

  factory _Redirected.fromJson(Map<String, dynamic> json) =
      _$_Redirected.fromJson;

  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$_RedirectedCopyWith<_$_Redirected> get copyWith =>
      throw _privateConstructorUsedError;
}
