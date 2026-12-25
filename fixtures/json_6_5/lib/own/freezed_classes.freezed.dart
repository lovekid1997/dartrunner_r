// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'freezed_classes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name')
  String? get name => throw _privateConstructorUsedError;
  int get age => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  Kind get kind => throw _privateConstructorUsedError;
  Map<String, int>? get scores => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  int? get local => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'display_name') String? name,
      int age,
      List<String> tags,
      Kind kind,
      Map<String, int>? scores,
      @JsonKey(ignore: true) int? local});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? age = null,
    Object? tags = null,
    Object? kind = null,
    Object? scores = freezed,
    Object? local = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      kind: null == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as Kind,
      scores: freezed == scores
          ? _value.scores
          : scores // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      local: freezed == local
          ? _value.local
          : local // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$_UserCopyWith(_$_User value, $Res Function(_$_User) then) =
      __$$_UserCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'display_name') String? name,
      int age,
      List<String> tags,
      Kind kind,
      Map<String, int>? scores,
      @JsonKey(ignore: true) int? local});
}

/// @nodoc
class __$$_UserCopyWithImpl<$Res> extends _$UserCopyWithImpl<$Res, _$_User>
    implements _$$_UserCopyWith<$Res> {
  __$$_UserCopyWithImpl(_$_User _value, $Res Function(_$_User) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? age = null,
    Object? tags = null,
    Object? kind = null,
    Object? scores = freezed,
    Object? local = freezed,
  }) {
    return _then(_$_User(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      kind: null == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as Kind,
      scores: freezed == scores
          ? _value._scores
          : scores // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      local: freezed == local
          ? _value.local
          : local // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_User implements _User {
  const _$_User(
      {required this.id,
      @JsonKey(name: 'display_name') this.name,
      this.age = 0,
      final List<String> tags = const <String>[],
      this.kind = Kind.small,
      final Map<String, int>? scores,
      @JsonKey(ignore: true) this.local})
      : _tags = tags,
        _scores = scores;

  factory _$_User.fromJson(Map<String, dynamic> json) => _$$_UserFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'display_name')
  final String? name;
  @override
  @JsonKey()
  final int age;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final Kind kind;
  final Map<String, int>? _scores;
  @override
  Map<String, int>? get scores {
    final value = _scores;
    if (value == null) return null;
    if (_scores is EqualUnmodifiableMapView) return _scores;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(ignore: true)
  final int? local;

  @override
  String toString() {
    return 'User(id: $id, name: $name, age: $age, tags: $tags, kind: $kind, scores: $scores, local: $local)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.age, age) || other.age == age) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            const DeepCollectionEquality().equals(other._scores, _scores) &&
            (identical(other.local, local) || other.local == local));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      age,
      const DeepCollectionEquality().hash(_tags),
      kind,
      const DeepCollectionEquality().hash(_scores),
      local);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_UserCopyWith<_$_User> get copyWith =>
      __$$_UserCopyWithImpl<_$_User>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_UserToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {required final String id,
      @JsonKey(name: 'display_name') final String? name,
      final int age,
      final List<String> tags,
      final Kind kind,
      final Map<String, int>? scores,
      @JsonKey(ignore: true) final int? local}) = _$_User;

  factory _User.fromJson(Map<String, dynamic> json) = _$_User.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'display_name')
  String? get name;
  @override
  int get age;
  @override
  List<String> get tags;
  @override
  Kind get kind;
  @override
  Map<String, int>? get scores;
  @override
  @JsonKey(ignore: true)
  int? get local;
  @override
  @JsonKey(ignore: true)
  _$$_UserCopyWith<_$_User> get copyWith => throw _privateConstructorUsedError;
}

Shape _$ShapeFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'circle':
      return Circle.fromJson(json);
    case 'square':
      return Square.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'Shape',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$Shape {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double theRadius, User? owner) circle,
    required TResult Function(double side, List<User> users) square,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double theRadius, User? owner)? circle,
    TResult? Function(double side, List<User> users)? square,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double theRadius, User? owner)? circle,
    TResult Function(double side, List<User> users)? square,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Circle value) circle,
    required TResult Function(Square value) square,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Circle value)? circle,
    TResult? Function(Square value)? square,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Circle value)? circle,
    TResult Function(Square value)? square,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShapeCopyWith<$Res> {
  factory $ShapeCopyWith(Shape value, $Res Function(Shape) then) =
      _$ShapeCopyWithImpl<$Res, Shape>;
}

/// @nodoc
class _$ShapeCopyWithImpl<$Res, $Val extends Shape>
    implements $ShapeCopyWith<$Res> {
  _$ShapeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$CircleCopyWith<$Res> {
  factory _$$CircleCopyWith(_$Circle value, $Res Function(_$Circle) then) =
      __$$CircleCopyWithImpl<$Res>;
  @useResult
  $Res call({double theRadius, User? owner});

  $UserCopyWith<$Res>? get owner;
}

/// @nodoc
class __$$CircleCopyWithImpl<$Res> extends _$ShapeCopyWithImpl<$Res, _$Circle>
    implements _$$CircleCopyWith<$Res> {
  __$$CircleCopyWithImpl(_$Circle _value, $Res Function(_$Circle) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? theRadius = null,
    Object? owner = freezed,
  }) {
    return _then(_$Circle(
      null == theRadius
          ? _value.theRadius
          : theRadius // ignore: cast_nullable_to_non_nullable
              as double,
      freezed == owner
          ? _value.owner
          : owner // ignore: cast_nullable_to_non_nullable
              as User?,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get owner {
    if (_value.owner == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.owner!, (value) {
      return _then(_value.copyWith(owner: value));
    });
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true, fieldRename: FieldRename.snake)
class _$Circle implements Circle {
  const _$Circle(this.theRadius, this.owner, {final String? $type})
      : $type = $type ?? 'circle';

  factory _$Circle.fromJson(Map<String, dynamic> json) =>
      _$$CircleFromJson(json);

  @override
  final double theRadius;
  @override
  final User? owner;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'Shape.circle(theRadius: $theRadius, owner: $owner)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Circle &&
            (identical(other.theRadius, theRadius) ||
                other.theRadius == theRadius) &&
            (identical(other.owner, owner) || other.owner == owner));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, theRadius, owner);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CircleCopyWith<_$Circle> get copyWith =>
      __$$CircleCopyWithImpl<_$Circle>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double theRadius, User? owner) circle,
    required TResult Function(double side, List<User> users) square,
  }) {
    return circle(theRadius, owner);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double theRadius, User? owner)? circle,
    TResult? Function(double side, List<User> users)? square,
  }) {
    return circle?.call(theRadius, owner);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double theRadius, User? owner)? circle,
    TResult Function(double side, List<User> users)? square,
    required TResult orElse(),
  }) {
    if (circle != null) {
      return circle(theRadius, owner);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Circle value) circle,
    required TResult Function(Square value) square,
  }) {
    return circle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Circle value)? circle,
    TResult? Function(Square value)? square,
  }) {
    return circle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Circle value)? circle,
    TResult Function(Square value)? square,
    required TResult orElse(),
  }) {
    if (circle != null) {
      return circle(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CircleToJson(
      this,
    );
  }
}

abstract class Circle implements Shape {
  const factory Circle(final double theRadius, final User? owner) = _$Circle;

  factory Circle.fromJson(Map<String, dynamic> json) = _$Circle.fromJson;

  double get theRadius;
  User? get owner;
  @JsonKey(ignore: true)
  _$$CircleCopyWith<_$Circle> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SquareCopyWith<$Res> {
  factory _$$SquareCopyWith(_$Square value, $Res Function(_$Square) then) =
      __$$SquareCopyWithImpl<$Res>;
  @useResult
  $Res call({double side, List<User> users});
}

/// @nodoc
class __$$SquareCopyWithImpl<$Res> extends _$ShapeCopyWithImpl<$Res, _$Square>
    implements _$$SquareCopyWith<$Res> {
  __$$SquareCopyWithImpl(_$Square _value, $Res Function(_$Square) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? side = null,
    Object? users = null,
  }) {
    return _then(_$Square(
      null == side
          ? _value.side
          : side // ignore: cast_nullable_to_non_nullable
              as double,
      null == users
          ? _value._users
          : users // ignore: cast_nullable_to_non_nullable
              as List<User>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$Square implements Square {
  const _$Square(this.side, final List<User> users, {final String? $type})
      : _users = users,
        $type = $type ?? 'square';

  factory _$Square.fromJson(Map<String, dynamic> json) =>
      _$$SquareFromJson(json);

  @override
  final double side;
  final List<User> _users;
  @override
  List<User> get users {
    if (_users is EqualUnmodifiableListView) return _users;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_users);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'Shape.square(side: $side, users: $users)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Square &&
            (identical(other.side, side) || other.side == side) &&
            const DeepCollectionEquality().equals(other._users, _users));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, side, const DeepCollectionEquality().hash(_users));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SquareCopyWith<_$Square> get copyWith =>
      __$$SquareCopyWithImpl<_$Square>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double theRadius, User? owner) circle,
    required TResult Function(double side, List<User> users) square,
  }) {
    return square(side, users);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double theRadius, User? owner)? circle,
    TResult? Function(double side, List<User> users)? square,
  }) {
    return square?.call(side, users);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double theRadius, User? owner)? circle,
    TResult Function(double side, List<User> users)? square,
    required TResult orElse(),
  }) {
    if (square != null) {
      return square(side, users);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Circle value) circle,
    required TResult Function(Square value) square,
  }) {
    return square(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Circle value)? circle,
    TResult? Function(Square value)? square,
  }) {
    return square?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Circle value)? circle,
    TResult Function(Square value)? square,
    required TResult orElse(),
  }) {
    if (square != null) {
      return square(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SquareToJson(
      this,
    );
  }
}

abstract class Square implements Shape {
  const factory Square(final double side, final List<User> users) = _$Square;

  factory Square.fromJson(Map<String, dynamic> json) = _$Square.fromJson;

  double get side;
  List<User> get users;
  @JsonKey(ignore: true)
  _$$SquareCopyWith<_$Square> get copyWith =>
      throw _privateConstructorUsedError;
}

Page<T> _$PageFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return _Page<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$Page<T> {
  List<T> get items => throw _privateConstructorUsedError;
  int? get next => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PageCopyWith<T, Page<T>> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PageCopyWith<T, $Res> {
  factory $PageCopyWith(Page<T> value, $Res Function(Page<T>) then) =
      _$PageCopyWithImpl<T, $Res, Page<T>>;
  @useResult
  $Res call({List<T> items, int? next});
}

/// @nodoc
class _$PageCopyWithImpl<T, $Res, $Val extends Page<T>>
    implements $PageCopyWith<T, $Res> {
  _$PageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? next = freezed,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<T>,
      next: freezed == next
          ? _value.next
          : next // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_PageCopyWith<T, $Res> implements $PageCopyWith<T, $Res> {
  factory _$$_PageCopyWith(_$_Page<T> value, $Res Function(_$_Page<T>) then) =
      __$$_PageCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({List<T> items, int? next});
}

/// @nodoc
class __$$_PageCopyWithImpl<T, $Res>
    extends _$PageCopyWithImpl<T, $Res, _$_Page<T>>
    implements _$$_PageCopyWith<T, $Res> {
  __$$_PageCopyWithImpl(_$_Page<T> _value, $Res Function(_$_Page<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? next = freezed,
  }) {
    return _then(_$_Page<T>(
      null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<T>,
      next: freezed == next
          ? _value.next
          : next // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$_Page<T> implements _Page<T> {
  const _$_Page(final List<T> items, {this.next}) : _items = items;

  factory _$_Page.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$_PageFromJson(json, fromJsonT);

  final List<T> _items;
  @override
  List<T> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int? next;

  @override
  String toString() {
    return 'Page<$T>(items: $items, next: $next)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Page<T> &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.next, next) || other.next == next));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_items), next);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_PageCopyWith<T, _$_Page<T>> get copyWith =>
      __$$_PageCopyWithImpl<T, _$_Page<T>>(this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$_PageToJson<T>(this, toJsonT);
  }
}

abstract class _Page<T> implements Page<T> {
  const factory _Page(final List<T> items, {final int? next}) = _$_Page<T>;

  factory _Page.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$_Page<T>.fromJson;

  @override
  List<T> get items;
  @override
  int? get next;
  @override
  @JsonKey(ignore: true)
  _$$_PageCopyWith<T, _$_Page<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
