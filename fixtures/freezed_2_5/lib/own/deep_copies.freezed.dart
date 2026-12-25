// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_copies.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Deep {
  d.Leaf get leaf => throw _privateConstructorUsedError;
  d.Leaf? get maybe => throw _privateConstructorUsedError;
  d.Leaf get alias => throw _privateConstructorUsedError;
  d.Leaf? get maybeAlias => throw _privateConstructorUsedError;
  d.Box<List<int>> get boxAlias => throw _privateConstructorUsedError;
  d.Box<Leaf> get box => throw _privateConstructorUsedError;
  d.Box<Map<String, Leaf?>>? get nested => throw _privateConstructorUsedError;
  d.NoCopy get none => throw _privateConstructorUsedError;
  d.Both get both => throw _privateConstructorUsedError;
  d.Both? get maybeBoth => throw _privateConstructorUsedError;
  Deep? get self => throw _privateConstructorUsedError;
  List<Leaf> get list => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DeepCopyWith<Deep> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeepCopyWith<$Res> {
  factory $DeepCopyWith(Deep value, $Res Function(Deep) then) =
      _$DeepCopyWithImpl<$Res, Deep>;
  @useResult
  $Res call(
      {d.Leaf leaf,
      d.Leaf? maybe,
      d.Leaf alias,
      d.Leaf? maybeAlias,
      d.Box<List<int>> boxAlias,
      d.Box<Leaf> box,
      d.Box<Map<String, Leaf?>>? nested,
      d.NoCopy none,
      d.Both both,
      d.Both? maybeBoth,
      Deep? self,
      List<Leaf> list});

  $LeafCopyWith<$Res> get leaf;
  $LeafCopyWith<$Res>? get maybe;
  $LeafCopyWith<$Res> get alias;
  $LeafCopyWith<$Res>? get maybeAlias;
  $BoxCopyWith<List<int>, $Res> get boxAlias;
  $BoxCopyWith<Leaf, $Res> get box;
  $BoxCopyWith<Map<String, Leaf?>, $Res>? get nested;
  $BothCopyWith<$Res> get both;
  $BothCopyWith<$Res>? get maybeBoth;
  $DeepCopyWith<$Res>? get self;
}

/// @nodoc
class _$DeepCopyWithImpl<$Res, $Val extends Deep>
    implements $DeepCopyWith<$Res> {
  _$DeepCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
    Object? maybe = freezed,
    Object? alias = null,
    Object? maybeAlias = freezed,
    Object? boxAlias = null,
    Object? box = null,
    Object? nested = freezed,
    Object? none = null,
    Object? both = null,
    Object? maybeBoth = freezed,
    Object? self = freezed,
    Object? list = null,
  }) {
    return _then(_value.copyWith(
      leaf: null == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as d.Leaf,
      maybe: freezed == maybe
          ? _value.maybe
          : maybe // ignore: cast_nullable_to_non_nullable
              as d.Leaf?,
      alias: null == alias
          ? _value.alias
          : alias // ignore: cast_nullable_to_non_nullable
              as d.Leaf,
      maybeAlias: freezed == maybeAlias
          ? _value.maybeAlias
          : maybeAlias // ignore: cast_nullable_to_non_nullable
              as d.Leaf?,
      boxAlias: null == boxAlias
          ? _value.boxAlias
          : boxAlias // ignore: cast_nullable_to_non_nullable
              as d.Box<List<int>>,
      box: null == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as d.Box<Leaf>,
      nested: freezed == nested
          ? _value.nested
          : nested // ignore: cast_nullable_to_non_nullable
              as d.Box<Map<String, Leaf?>>?,
      none: null == none
          ? _value.none
          : none // ignore: cast_nullable_to_non_nullable
              as d.NoCopy,
      both: null == both
          ? _value.both
          : both // ignore: cast_nullable_to_non_nullable
              as d.Both,
      maybeBoth: freezed == maybeBoth
          ? _value.maybeBoth
          : maybeBoth // ignore: cast_nullable_to_non_nullable
              as d.Both?,
      self: freezed == self
          ? _value.self
          : self // ignore: cast_nullable_to_non_nullable
              as Deep?,
      list: null == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Leaf>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res> get leaf {
    return $LeafCopyWith<$Res>(_value.leaf, (value) {
      return _then(_value.copyWith(leaf: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get maybe {
    if (_value.maybe == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.maybe!, (value) {
      return _then(_value.copyWith(maybe: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res> get alias {
    return $LeafCopyWith<$Res>(_value.alias, (value) {
      return _then(_value.copyWith(alias: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get maybeAlias {
    if (_value.maybeAlias == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.maybeAlias!, (value) {
      return _then(_value.copyWith(maybeAlias: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BoxCopyWith<List<int>, $Res> get boxAlias {
    return $BoxCopyWith<List<int>, $Res>(_value.boxAlias, (value) {
      return _then(_value.copyWith(boxAlias: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BoxCopyWith<Leaf, $Res> get box {
    return $BoxCopyWith<Leaf, $Res>(_value.box, (value) {
      return _then(_value.copyWith(box: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BoxCopyWith<Map<String, Leaf?>, $Res>? get nested {
    if (_value.nested == null) {
      return null;
    }

    return $BoxCopyWith<Map<String, Leaf?>, $Res>(_value.nested!, (value) {
      return _then(_value.copyWith(nested: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BothCopyWith<$Res> get both {
    return $BothCopyWith<$Res>(_value.both, (value) {
      return _then(_value.copyWith(both: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BothCopyWith<$Res>? get maybeBoth {
    if (_value.maybeBoth == null) {
      return null;
    }

    return $BothCopyWith<$Res>(_value.maybeBoth!, (value) {
      return _then(_value.copyWith(maybeBoth: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $DeepCopyWith<$Res>? get self {
    if (_value.self == null) {
      return null;
    }

    return $DeepCopyWith<$Res>(_value.self!, (value) {
      return _then(_value.copyWith(self: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeepImplCopyWith<$Res> implements $DeepCopyWith<$Res> {
  factory _$$DeepImplCopyWith(
          _$DeepImpl value, $Res Function(_$DeepImpl) then) =
      __$$DeepImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {d.Leaf leaf,
      d.Leaf? maybe,
      d.Leaf alias,
      d.Leaf? maybeAlias,
      d.Box<List<int>> boxAlias,
      d.Box<Leaf> box,
      d.Box<Map<String, Leaf?>>? nested,
      d.NoCopy none,
      d.Both both,
      d.Both? maybeBoth,
      Deep? self,
      List<Leaf> list});

  @override
  $LeafCopyWith<$Res> get leaf;
  @override
  $LeafCopyWith<$Res>? get maybe;
  @override
  $LeafCopyWith<$Res> get alias;
  @override
  $LeafCopyWith<$Res>? get maybeAlias;
  @override
  $BoxCopyWith<List<int>, $Res> get boxAlias;
  @override
  $BoxCopyWith<Leaf, $Res> get box;
  @override
  $BoxCopyWith<Map<String, Leaf?>, $Res>? get nested;
  @override
  $BothCopyWith<$Res> get both;
  @override
  $BothCopyWith<$Res>? get maybeBoth;
  @override
  $DeepCopyWith<$Res>? get self;
}

/// @nodoc
class __$$DeepImplCopyWithImpl<$Res>
    extends _$DeepCopyWithImpl<$Res, _$DeepImpl>
    implements _$$DeepImplCopyWith<$Res> {
  __$$DeepImplCopyWithImpl(_$DeepImpl _value, $Res Function(_$DeepImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
    Object? maybe = freezed,
    Object? alias = null,
    Object? maybeAlias = freezed,
    Object? boxAlias = null,
    Object? box = null,
    Object? nested = freezed,
    Object? none = null,
    Object? both = null,
    Object? maybeBoth = freezed,
    Object? self = freezed,
    Object? list = null,
  }) {
    return _then(_$DeepImpl(
      null == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as d.Leaf,
      freezed == maybe
          ? _value.maybe
          : maybe // ignore: cast_nullable_to_non_nullable
              as d.Leaf?,
      null == alias
          ? _value.alias
          : alias // ignore: cast_nullable_to_non_nullable
              as d.Leaf,
      freezed == maybeAlias
          ? _value.maybeAlias
          : maybeAlias // ignore: cast_nullable_to_non_nullable
              as d.Leaf?,
      null == boxAlias
          ? _value.boxAlias
          : boxAlias // ignore: cast_nullable_to_non_nullable
              as d.Box<List<int>>,
      box: null == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as d.Box<Leaf>,
      nested: freezed == nested
          ? _value.nested
          : nested // ignore: cast_nullable_to_non_nullable
              as d.Box<Map<String, Leaf?>>?,
      none: null == none
          ? _value.none
          : none // ignore: cast_nullable_to_non_nullable
              as d.NoCopy,
      both: null == both
          ? _value.both
          : both // ignore: cast_nullable_to_non_nullable
              as d.Both,
      maybeBoth: freezed == maybeBoth
          ? _value.maybeBoth
          : maybeBoth // ignore: cast_nullable_to_non_nullable
              as d.Both?,
      self: freezed == self
          ? _value.self
          : self // ignore: cast_nullable_to_non_nullable
              as Deep?,
      list: null == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Leaf>,
    ));
  }
}

/// @nodoc

class _$DeepImpl implements _Deep {
  const _$DeepImpl(
      this.leaf, this.maybe, this.alias, this.maybeAlias, this.boxAlias,
      {required this.box,
      this.nested,
      required this.none,
      required this.both,
      this.maybeBoth,
      required this.self,
      required final List<Leaf> list})
      : _list = list;

  @override
  final d.Leaf leaf;
  @override
  final d.Leaf? maybe;
  @override
  final d.Leaf alias;
  @override
  final d.Leaf? maybeAlias;
  @override
  final d.Box<List<int>> boxAlias;
  @override
  final d.Box<Leaf> box;
  @override
  final d.Box<Map<String, Leaf?>>? nested;
  @override
  final d.NoCopy none;
  @override
  final d.Both both;
  @override
  final d.Both? maybeBoth;
  @override
  final Deep? self;
  final List<Leaf> _list;
  @override
  List<Leaf> get list {
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_list);
  }

  @override
  String toString() {
    return 'Deep(leaf: $leaf, maybe: $maybe, alias: $alias, maybeAlias: $maybeAlias, boxAlias: $boxAlias, box: $box, nested: $nested, none: $none, both: $both, maybeBoth: $maybeBoth, self: $self, list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeepImpl &&
            (identical(other.leaf, leaf) || other.leaf == leaf) &&
            (identical(other.maybe, maybe) || other.maybe == maybe) &&
            (identical(other.alias, alias) || other.alias == alias) &&
            (identical(other.maybeAlias, maybeAlias) ||
                other.maybeAlias == maybeAlias) &&
            (identical(other.boxAlias, boxAlias) ||
                other.boxAlias == boxAlias) &&
            (identical(other.box, box) || other.box == box) &&
            (identical(other.nested, nested) || other.nested == nested) &&
            (identical(other.none, none) || other.none == none) &&
            (identical(other.both, both) || other.both == both) &&
            (identical(other.maybeBoth, maybeBoth) ||
                other.maybeBoth == maybeBoth) &&
            (identical(other.self, self) || other.self == self) &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      leaf,
      maybe,
      alias,
      maybeAlias,
      boxAlias,
      box,
      nested,
      none,
      both,
      maybeBoth,
      self,
      const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeepImplCopyWith<_$DeepImpl> get copyWith =>
      __$$DeepImplCopyWithImpl<_$DeepImpl>(this, _$identity);
}

abstract class _Deep implements Deep {
  const factory _Deep(
      final d.Leaf leaf,
      final d.Leaf? maybe,
      final d.Leaf alias,
      final d.Leaf? maybeAlias,
      final d.Box<List<int>> boxAlias,
      {required final d.Box<Leaf> box,
      final d.Box<Map<String, Leaf?>>? nested,
      required final d.NoCopy none,
      required final d.Both both,
      final d.Both? maybeBoth,
      required final Deep? self,
      required final List<Leaf> list}) = _$DeepImpl;

  @override
  d.Leaf get leaf;
  @override
  d.Leaf? get maybe;
  @override
  d.Leaf get alias;
  @override
  d.Leaf? get maybeAlias;
  @override
  d.Box<List<int>> get boxAlias;
  @override
  d.Box<Leaf> get box;
  @override
  d.Box<Map<String, Leaf?>>? get nested;
  @override
  d.NoCopy get none;
  @override
  d.Both get both;
  @override
  d.Both? get maybeBoth;
  @override
  Deep? get self;
  @override
  List<Leaf> get list;
  @override
  @JsonKey(ignore: true)
  _$$DeepImplCopyWith<_$DeepImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DeepUnion<T extends Object> {
  d.Leaf? get leaf => throw _privateConstructorUsedError;
  d.Box<T>? get box => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(d.Leaf leaf, d.Box<T> box) a,
    required TResult Function(d.Leaf leaf, d.Box<T>? box) b,
    required TResult Function(d.Leaf? leaf, d.Box<T> box, int c) c,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult? Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult? Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DeepA<T> value) a,
    required TResult Function(DeepB<T> value) b,
    required TResult Function(DeepC<T> value) c,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DeepA<T> value)? a,
    TResult? Function(DeepB<T> value)? b,
    TResult? Function(DeepC<T> value)? c,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DeepA<T> value)? a,
    TResult Function(DeepB<T> value)? b,
    TResult Function(DeepC<T> value)? c,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DeepUnionCopyWith<T, DeepUnion<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeepUnionCopyWith<T extends Object, $Res> {
  factory $DeepUnionCopyWith(
          DeepUnion<T> value, $Res Function(DeepUnion<T>) then) =
      _$DeepUnionCopyWithImpl<T, $Res, DeepUnion<T>>;
  @useResult
  $Res call({d.Leaf leaf, d.Box<T> box});

  $LeafCopyWith<$Res>? get leaf;
  $BoxCopyWith<T, $Res>? get box;
}

/// @nodoc
class _$DeepUnionCopyWithImpl<T extends Object, $Res, $Val extends DeepUnion<T>>
    implements $DeepUnionCopyWith<T, $Res> {
  _$DeepUnionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
    Object? box = null,
  }) {
    return _then(_value.copyWith(
      leaf: null == leaf
          ? _value.leaf!
          : leaf // ignore: cast_nullable_to_non_nullable
              as d.Leaf,
      box: null == box
          ? _value.box!
          : box // ignore: cast_nullable_to_non_nullable
              as d.Box<T>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get leaf {
    if (_value.leaf == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.leaf!, (value) {
      return _then(_value.copyWith(leaf: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BoxCopyWith<T, $Res>? get box {
    if (_value.box == null) {
      return null;
    }

    return $BoxCopyWith<T, $Res>(_value.box!, (value) {
      return _then(_value.copyWith(box: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeepAImplCopyWith<T extends Object, $Res>
    implements $DeepUnionCopyWith<T, $Res> {
  factory _$$DeepAImplCopyWith(
          _$DeepAImpl<T> value, $Res Function(_$DeepAImpl<T>) then) =
      __$$DeepAImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({d.Leaf leaf, d.Box<T> box});

  @override
  $LeafCopyWith<$Res> get leaf;
  @override
  $BoxCopyWith<T, $Res> get box;
}

/// @nodoc
class __$$DeepAImplCopyWithImpl<T extends Object, $Res>
    extends _$DeepUnionCopyWithImpl<T, $Res, _$DeepAImpl<T>>
    implements _$$DeepAImplCopyWith<T, $Res> {
  __$$DeepAImplCopyWithImpl(
      _$DeepAImpl<T> _value, $Res Function(_$DeepAImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
    Object? box = null,
  }) {
    return _then(_$DeepAImpl<T>(
      null == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as d.Leaf,
      null == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as d.Box<T>,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res> get leaf {
    return $LeafCopyWith<$Res>(_value.leaf, (value) {
      return _then(_value.copyWith(leaf: value));
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BoxCopyWith<T, $Res> get box {
    return $BoxCopyWith<T, $Res>(_value.box, (value) {
      return _then(_value.copyWith(box: value));
    });
  }
}

/// @nodoc

class _$DeepAImpl<T extends Object> implements DeepA<T> {
  const _$DeepAImpl(this.leaf, this.box);

  @override
  final d.Leaf leaf;
  @override
  final d.Box<T> box;

  @override
  String toString() {
    return 'DeepUnion<$T>.a(leaf: $leaf, box: $box)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeepAImpl<T> &&
            (identical(other.leaf, leaf) || other.leaf == leaf) &&
            (identical(other.box, box) || other.box == box));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leaf, box);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeepAImplCopyWith<T, _$DeepAImpl<T>> get copyWith =>
      __$$DeepAImplCopyWithImpl<T, _$DeepAImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(d.Leaf leaf, d.Box<T> box) a,
    required TResult Function(d.Leaf leaf, d.Box<T>? box) b,
    required TResult Function(d.Leaf? leaf, d.Box<T> box, int c) c,
  }) {
    return a(leaf, box);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult? Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult? Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
  }) {
    return a?.call(leaf, box);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
    required TResult orElse(),
  }) {
    if (a != null) {
      return a(leaf, box);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DeepA<T> value) a,
    required TResult Function(DeepB<T> value) b,
    required TResult Function(DeepC<T> value) c,
  }) {
    return a(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DeepA<T> value)? a,
    TResult? Function(DeepB<T> value)? b,
    TResult? Function(DeepC<T> value)? c,
  }) {
    return a?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DeepA<T> value)? a,
    TResult Function(DeepB<T> value)? b,
    TResult Function(DeepC<T> value)? c,
    required TResult orElse(),
  }) {
    if (a != null) {
      return a(this);
    }
    return orElse();
  }
}

abstract class DeepA<T extends Object> implements DeepUnion<T> {
  const factory DeepA(final d.Leaf leaf, final d.Box<T> box) = _$DeepAImpl<T>;

  @override
  d.Leaf get leaf;
  @override
  d.Box<T> get box;
  @override
  @JsonKey(ignore: true)
  _$$DeepAImplCopyWith<T, _$DeepAImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeepBImplCopyWith<T extends Object, $Res>
    implements $DeepUnionCopyWith<T, $Res> {
  factory _$$DeepBImplCopyWith(
          _$DeepBImpl<T> value, $Res Function(_$DeepBImpl<T>) then) =
      __$$DeepBImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({d.Leaf leaf, d.Box<T>? box});

  @override
  $LeafCopyWith<$Res> get leaf;
  @override
  $BoxCopyWith<T, $Res>? get box;
}

/// @nodoc
class __$$DeepBImplCopyWithImpl<T extends Object, $Res>
    extends _$DeepUnionCopyWithImpl<T, $Res, _$DeepBImpl<T>>
    implements _$$DeepBImplCopyWith<T, $Res> {
  __$$DeepBImplCopyWithImpl(
      _$DeepBImpl<T> _value, $Res Function(_$DeepBImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = null,
    Object? box = freezed,
  }) {
    return _then(_$DeepBImpl<T>(
      null == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as d.Leaf,
      freezed == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as d.Box<T>?,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res> get leaf {
    return $LeafCopyWith<$Res>(_value.leaf, (value) {
      return _then(_value.copyWith(leaf: value));
    });
  }
}

/// @nodoc

class _$DeepBImpl<T extends Object> implements DeepB<T> {
  const _$DeepBImpl(this.leaf, this.box);

  @override
  final d.Leaf leaf;
  @override
  final d.Box<T>? box;

  @override
  String toString() {
    return 'DeepUnion<$T>.b(leaf: $leaf, box: $box)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeepBImpl<T> &&
            (identical(other.leaf, leaf) || other.leaf == leaf) &&
            (identical(other.box, box) || other.box == box));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leaf, box);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeepBImplCopyWith<T, _$DeepBImpl<T>> get copyWith =>
      __$$DeepBImplCopyWithImpl<T, _$DeepBImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(d.Leaf leaf, d.Box<T> box) a,
    required TResult Function(d.Leaf leaf, d.Box<T>? box) b,
    required TResult Function(d.Leaf? leaf, d.Box<T> box, int c) c,
  }) {
    return b(leaf, box);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult? Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult? Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
  }) {
    return b?.call(leaf, box);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
    required TResult orElse(),
  }) {
    if (b != null) {
      return b(leaf, box);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DeepA<T> value) a,
    required TResult Function(DeepB<T> value) b,
    required TResult Function(DeepC<T> value) c,
  }) {
    return b(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DeepA<T> value)? a,
    TResult? Function(DeepB<T> value)? b,
    TResult? Function(DeepC<T> value)? c,
  }) {
    return b?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DeepA<T> value)? a,
    TResult Function(DeepB<T> value)? b,
    TResult Function(DeepC<T> value)? c,
    required TResult orElse(),
  }) {
    if (b != null) {
      return b(this);
    }
    return orElse();
  }
}

abstract class DeepB<T extends Object> implements DeepUnion<T> {
  const factory DeepB(final d.Leaf leaf, final d.Box<T>? box) = _$DeepBImpl<T>;

  @override
  d.Leaf get leaf;
  @override
  d.Box<T>? get box;
  @override
  @JsonKey(ignore: true)
  _$$DeepBImplCopyWith<T, _$DeepBImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeepCImplCopyWith<T extends Object, $Res>
    implements $DeepUnionCopyWith<T, $Res> {
  factory _$$DeepCImplCopyWith(
          _$DeepCImpl<T> value, $Res Function(_$DeepCImpl<T>) then) =
      __$$DeepCImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({d.Leaf? leaf, d.Box<T> box, int c});

  @override
  $LeafCopyWith<$Res>? get leaf;
  @override
  $BoxCopyWith<T, $Res> get box;
}

/// @nodoc
class __$$DeepCImplCopyWithImpl<T extends Object, $Res>
    extends _$DeepUnionCopyWithImpl<T, $Res, _$DeepCImpl<T>>
    implements _$$DeepCImplCopyWith<T, $Res> {
  __$$DeepCImplCopyWithImpl(
      _$DeepCImpl<T> _value, $Res Function(_$DeepCImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaf = freezed,
    Object? box = null,
    Object? c = null,
  }) {
    return _then(_$DeepCImpl<T>(
      freezed == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as d.Leaf?,
      null == box
          ? _value.box
          : box // ignore: cast_nullable_to_non_nullable
              as d.Box<T>,
      null == c
          ? _value.c
          : c // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $BoxCopyWith<T, $Res> get box {
    return $BoxCopyWith<T, $Res>(_value.box, (value) {
      return _then(_value.copyWith(box: value));
    });
  }
}

/// @nodoc

class _$DeepCImpl<T extends Object> implements DeepC<T> {
  const _$DeepCImpl(this.leaf, this.box, this.c);

  @override
  final d.Leaf? leaf;
  @override
  final d.Box<T> box;
  @override
  final int c;

  @override
  String toString() {
    return 'DeepUnion<$T>.c(leaf: $leaf, box: $box, c: $c)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeepCImpl<T> &&
            (identical(other.leaf, leaf) || other.leaf == leaf) &&
            (identical(other.box, box) || other.box == box) &&
            (identical(other.c, c) || other.c == c));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leaf, box, c);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeepCImplCopyWith<T, _$DeepCImpl<T>> get copyWith =>
      __$$DeepCImplCopyWithImpl<T, _$DeepCImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(d.Leaf leaf, d.Box<T> box) a,
    required TResult Function(d.Leaf leaf, d.Box<T>? box) b,
    required TResult Function(d.Leaf? leaf, d.Box<T> box, int c) c,
  }) {
    return c(leaf, box, this.c);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult? Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult? Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
  }) {
    return c?.call(leaf, box, this.c);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(d.Leaf leaf, d.Box<T> box)? a,
    TResult Function(d.Leaf leaf, d.Box<T>? box)? b,
    TResult Function(d.Leaf? leaf, d.Box<T> box, int c)? c,
    required TResult orElse(),
  }) {
    if (c != null) {
      return c(leaf, box, this.c);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DeepA<T> value) a,
    required TResult Function(DeepB<T> value) b,
    required TResult Function(DeepC<T> value) c,
  }) {
    return c(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DeepA<T> value)? a,
    TResult? Function(DeepB<T> value)? b,
    TResult? Function(DeepC<T> value)? c,
  }) {
    return c?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DeepA<T> value)? a,
    TResult Function(DeepB<T> value)? b,
    TResult Function(DeepC<T> value)? c,
    required TResult orElse(),
  }) {
    if (c != null) {
      return c(this);
    }
    return orElse();
  }
}

abstract class DeepC<T extends Object> implements DeepUnion<T> {
  const factory DeepC(final d.Leaf? leaf, final d.Box<T> box, final int c) =
      _$DeepCImpl<T>;

  @override
  d.Leaf? get leaf;
  @override
  d.Box<T> get box;
  int get c;
  @override
  @JsonKey(ignore: true)
  _$$DeepCImplCopyWith<T, _$DeepCImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
