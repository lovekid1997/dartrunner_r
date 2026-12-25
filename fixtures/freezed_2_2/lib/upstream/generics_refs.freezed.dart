// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'generics_refs.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$PageList {
  List<Page> get pages => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PageListCopyWith<PageList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PageListCopyWith<$Res> {
  factory $PageListCopyWith(PageList value, $Res Function(PageList) then) =
      _$PageListCopyWithImpl<$Res, PageList>;
  @useResult
  $Res call({List<Page> pages});
}

/// @nodoc
class _$PageListCopyWithImpl<$Res, $Val extends PageList>
    implements $PageListCopyWith<$Res> {
  _$PageListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pages = null,
  }) {
    return _then(_value.copyWith(
      pages: null == pages
          ? _value.pages
          : pages // ignore: cast_nullable_to_non_nullable
              as List<Page>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_PageListCopyWith<$Res> implements $PageListCopyWith<$Res> {
  factory _$$_PageListCopyWith(
          _$_PageList value, $Res Function(_$_PageList) then) =
      __$$_PageListCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Page> pages});
}

/// @nodoc
class __$$_PageListCopyWithImpl<$Res>
    extends _$PageListCopyWithImpl<$Res, _$_PageList>
    implements _$$_PageListCopyWith<$Res> {
  __$$_PageListCopyWithImpl(
      _$_PageList _value, $Res Function(_$_PageList) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pages = null,
  }) {
    return _then(_$_PageList(
      null == pages
          ? _value._pages
          : pages // ignore: cast_nullable_to_non_nullable
              as List<Page>,
    ));
  }
}

/// @nodoc

class _$_PageList implements _PageList {
  _$_PageList(final List<Page> pages) : _pages = pages;

  final List<Page> _pages;
  @override
  List<Page> get pages {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pages);
  }

  @override
  String toString() {
    return 'PageList(pages: $pages)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_PageList &&
            const DeepCollectionEquality().equals(other._pages, _pages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_pages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_PageListCopyWith<_$_PageList> get copyWith =>
      __$$_PageListCopyWithImpl<_$_PageList>(this, _$identity);
}

abstract class _PageList implements PageList {
  factory _PageList(final List<Page> pages) = _$_PageList;

  @override
  List<Page> get pages;
  @override
  @JsonKey(ignore: true)
  _$$_PageListCopyWith<_$_PageList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PageMap {
  Map<String, Page> get pages => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PageMapCopyWith<PageMap> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PageMapCopyWith<$Res> {
  factory $PageMapCopyWith(PageMap value, $Res Function(PageMap) then) =
      _$PageMapCopyWithImpl<$Res, PageMap>;
  @useResult
  $Res call({Map<String, Page> pages});
}

/// @nodoc
class _$PageMapCopyWithImpl<$Res, $Val extends PageMap>
    implements $PageMapCopyWith<$Res> {
  _$PageMapCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pages = null,
  }) {
    return _then(_value.copyWith(
      pages: null == pages
          ? _value.pages
          : pages // ignore: cast_nullable_to_non_nullable
              as Map<String, Page>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_PageMapCopyWith<$Res> implements $PageMapCopyWith<$Res> {
  factory _$$_PageMapCopyWith(
          _$_PageMap value, $Res Function(_$_PageMap) then) =
      __$$_PageMapCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, Page> pages});
}

/// @nodoc
class __$$_PageMapCopyWithImpl<$Res>
    extends _$PageMapCopyWithImpl<$Res, _$_PageMap>
    implements _$$_PageMapCopyWith<$Res> {
  __$$_PageMapCopyWithImpl(_$_PageMap _value, $Res Function(_$_PageMap) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pages = null,
  }) {
    return _then(_$_PageMap(
      null == pages
          ? _value._pages
          : pages // ignore: cast_nullable_to_non_nullable
              as Map<String, Page>,
    ));
  }
}

/// @nodoc

class _$_PageMap implements _PageMap {
  _$_PageMap(final Map<String, Page> pages) : _pages = pages;

  final Map<String, Page> _pages;
  @override
  Map<String, Page> get pages {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_pages);
  }

  @override
  String toString() {
    return 'PageMap(pages: $pages)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_PageMap &&
            const DeepCollectionEquality().equals(other._pages, _pages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_pages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_PageMapCopyWith<_$_PageMap> get copyWith =>
      __$$_PageMapCopyWithImpl<_$_PageMap>(this, _$identity);
}

abstract class _PageMap implements PageMap {
  factory _PageMap(final Map<String, Page> pages) = _$_PageMap;

  @override
  Map<String, Page> get pages;
  @override
  @JsonKey(ignore: true)
  _$$_PageMapCopyWith<_$_PageMap> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$WidgetType {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() page,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? page,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? page,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Page value) page,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Page value)? page,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Page value)? page,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WidgetTypeCopyWith<$Res> {
  factory $WidgetTypeCopyWith(
          WidgetType value, $Res Function(WidgetType) then) =
      _$WidgetTypeCopyWithImpl<$Res, WidgetType>;
}

/// @nodoc
class _$WidgetTypeCopyWithImpl<$Res, $Val extends WidgetType>
    implements $WidgetTypeCopyWith<$Res> {
  _$WidgetTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$PageCopyWith<$Res> {
  factory _$$PageCopyWith(_$Page value, $Res Function(_$Page) then) =
      __$$PageCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PageCopyWithImpl<$Res> extends _$WidgetTypeCopyWithImpl<$Res, _$Page>
    implements _$$PageCopyWith<$Res> {
  __$$PageCopyWithImpl(_$Page _value, $Res Function(_$Page) _then)
      : super(_value, _then);
}

/// @nodoc

class _$Page implements Page {
  const _$Page();

  @override
  String toString() {
    return 'WidgetType.page()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$Page);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() page,
  }) {
    return page();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? page,
  }) {
    return page?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? page,
    required TResult orElse(),
  }) {
    if (page != null) {
      return page();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Page value) page,
  }) {
    return page(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Page value)? page,
  }) {
    return page?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Page value)? page,
    required TResult orElse(),
  }) {
    if (page != null) {
      return page(this);
    }
    return orElse();
  }
}

abstract class Page implements WidgetType {
  const factory Page() = _$Page;
}
