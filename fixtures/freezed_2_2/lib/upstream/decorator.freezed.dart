// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of decorator;

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$Decorator {
  @deprecated
  @_WeirdDecorator('a', b: 0.42)
  String? get a => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DecoratorCopyWith<Decorator> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DecoratorCopyWith<$Res> {
  factory $DecoratorCopyWith(Decorator value, $Res Function(Decorator) then) =
      _$DecoratorCopyWithImpl<$Res, Decorator>;
  @useResult
  $Res call({@deprecated @_WeirdDecorator('a', b: 0.42) String? a});
}

/// @nodoc
class _$DecoratorCopyWithImpl<$Res, $Val extends Decorator>
    implements $DecoratorCopyWith<$Res> {
  _$DecoratorCopyWithImpl(this._value, this._then);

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
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$Decorator0CopyWith<$Res> implements $DecoratorCopyWith<$Res> {
  factory _$$Decorator0CopyWith(
          _$Decorator0 value, $Res Function(_$Decorator0) then) =
      __$$Decorator0CopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@deprecated @_WeirdDecorator('a', b: 0.42) String? a});
}

/// @nodoc
class __$$Decorator0CopyWithImpl<$Res>
    extends _$DecoratorCopyWithImpl<$Res, _$Decorator0>
    implements _$$Decorator0CopyWith<$Res> {
  __$$Decorator0CopyWithImpl(
      _$Decorator0 _value, $Res Function(_$Decorator0) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = freezed,
  }) {
    return _then(_$Decorator0(
      a: freezed == a
          ? _value.a
          : a // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$Decorator0 implements Decorator0 {
  _$Decorator0({@deprecated @_WeirdDecorator('a', b: 0.42) this.a});

  @override
  @deprecated
  @_WeirdDecorator('a', b: 0.42)
  final String? a;

  @override
  String toString() {
    return 'Decorator(a: $a)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Decorator0 &&
            (identical(other.a, a) || other.a == a));
  }

  @override
  int get hashCode => Object.hash(runtimeType, a);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$Decorator0CopyWith<_$Decorator0> get copyWith =>
      __$$Decorator0CopyWithImpl<_$Decorator0>(this, _$identity);
}

abstract class Decorator0 implements Decorator {
  factory Decorator0(
          {@deprecated @_WeirdDecorator('a', b: 0.42) final String? a}) =
      _$Decorator0;

  @override
  @deprecated
  @_WeirdDecorator('a', b: 0.42)
  String? get a;
  @override
  @JsonKey(ignore: true)
  _$$Decorator0CopyWith<_$Decorator0> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ListDecorator {
  @Foo()
  List<int> get a => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ListDecoratorCopyWith<ListDecorator> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListDecoratorCopyWith<$Res> {
  factory $ListDecoratorCopyWith(
          ListDecorator value, $Res Function(ListDecorator) then) =
      _$ListDecoratorCopyWithImpl<$Res, ListDecorator>;
  @useResult
  $Res call({@Foo() List<int> a});
}

/// @nodoc
class _$ListDecoratorCopyWithImpl<$Res, $Val extends ListDecorator>
    implements $ListDecoratorCopyWith<$Res> {
  _$ListDecoratorCopyWithImpl(this._value, this._then);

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
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListDecorator0CopyWith<$Res>
    implements $ListDecoratorCopyWith<$Res> {
  factory _$$ListDecorator0CopyWith(
          _$ListDecorator0 value, $Res Function(_$ListDecorator0) then) =
      __$$ListDecorator0CopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@Foo() List<int> a});
}

/// @nodoc
class __$$ListDecorator0CopyWithImpl<$Res>
    extends _$ListDecoratorCopyWithImpl<$Res, _$ListDecorator0>
    implements _$$ListDecorator0CopyWith<$Res> {
  __$$ListDecorator0CopyWithImpl(
      _$ListDecorator0 _value, $Res Function(_$ListDecorator0) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? a = null,
  }) {
    return _then(_$ListDecorator0(
      null == a
          ? _value._a
          : a // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc

class _$ListDecorator0 implements ListDecorator0 {
  _$ListDecorator0(@Foo() final List<int> a) : _a = a;

  final List<int> _a;
  @override
  @Foo()
  List<int> get a {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_a);
  }

  @override
  String toString() {
    return 'ListDecorator(a: $a)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListDecorator0 &&
            const DeepCollectionEquality().equals(other._a, _a));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_a));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ListDecorator0CopyWith<_$ListDecorator0> get copyWith =>
      __$$ListDecorator0CopyWithImpl<_$ListDecorator0>(this, _$identity);
}

abstract class ListDecorator0 implements ListDecorator {
  factory ListDecorator0(@Foo() final List<int> a) = _$ListDecorator0;

  @override
  @Foo()
  List<int> get a;
  @override
  @JsonKey(ignore: true)
  _$$ListDecorator0CopyWith<_$ListDecorator0> get copyWith =>
      throw _privateConstructorUsedError;
}
