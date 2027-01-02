// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'asset:auto_route_10_fixtures/test/helper.dart' as _i13;
import 'asset:auto_route_10_fixtures/test/page.dart' as _i9;

import 'dart:async' as _i14;
import 'dart:typed_data' as _i15;

import 'package:auto_route/auto_route.dart' as _i10;
import 'package:auto_route_10_fixtures/functions/functions.dart' as _i7;
import 'package:auto_route_10_fixtures/models/barrel.dart' as _i6;
import 'package:auto_route_10_fixtures/models/models.dart' as _i12;
import 'package:auto_route_10_fixtures/pages/defaults.dart' as _i3;
import 'package:auto_route_10_fixtures/pages/params.dart' as _i5;
import 'package:auto_route_10_fixtures/pages/part_page.dart' as _i8;
import 'package:auto_route_10_fixtures/pages/simple.dart' as _i1;
import 'package:auto_route_10_fixtures/pages/urls.dart' as _i2;
import 'package:flutter/src/material.dart' as _i16;
import 'package:flutter/widgets.dart' as _i11;
import 'package:material_ui/material_ui.dart' as _i4;

/// generated route for
/// [_i1.$DollarPage]
class $DollarPageRoute extends _i10.PageRouteInfo<void> {
  const $DollarPageRoute({List<_i10.PageRouteInfo>? children})
    : super(
        $DollarPageRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = '$DollarPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i1.$DollarPage();
    },
  );
}

/// generated route for
/// [_i2.AllTypesPage]
class AllTypesPageRoute extends _i10.PageRouteInfo<AllTypesPageRouteArgs> {
  AllTypesPageRoute({
    required int a,
    int? b,
    required bool c,
    bool? d,
    num? e,
    required dynamic f,
    double? g,
    List<String>? h,
    Object? i,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         AllTypesPageRoute.name,
         args: AllTypesPageRouteArgs(
           a: a,
           b: b,
           c: c,
           d: d,
           e: e,
           f: f,
           g: g,
           h: h,
           i: i,
         ),
         rawPathParams: {'a': a, 'b': b, 'c': c, 'd': d, 'e': e, 'f': f},
         rawQueryParams: {'g': g, 'h': h, 'i': i},
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'AllTypesPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<AllTypesPageRouteArgs>(
        orElse: () => AllTypesPageRouteArgs(
          a: pathParams.getInt('a'),
          b: pathParams.optInt('b'),
          c: pathParams.getBool('c'),
          d: pathParams.optBool('d'),
          e: pathParams.optNum('e'),
          f: pathParams.get('f'),
          g: queryParams.optDouble('g'),
          h: queryParams.optList('h'),
          i: queryParams.get('i'),
        ),
      );
      return _i2.AllTypesPage(
        a: args.a,
        b: args.b,
        c: args.c,
        d: args.d,
        e: args.e,
        f: args.f,
        g: args.g,
        h: args.h,
        i: args.i,
      );
    },
  );
}

class AllTypesPageRouteArgs {
  const AllTypesPageRouteArgs({
    required this.a,
    this.b,
    required this.c,
    this.d,
    this.e,
    required this.f,
    this.g,
    this.h,
    this.i,
  });

  final int a;

  final int? b;

  final bool c;

  final bool? d;

  final num? e;

  final dynamic f;

  final double? g;

  final List<String>? h;

  final Object? i;

  @override
  String toString() {
    return 'AllTypesPageRouteArgs{a: $a, b: $b, c: $c, d: $d, e: $e, f: $f, g: $g, h: $h, i: $i}';
  }
}

/// generated route for
/// [_i2.BookPage]
class BookPageRoute extends _i10.PageRouteInfo<BookPageRouteArgs> {
  BookPageRoute({
    _i11.Key? key,
    required String bookId,
    int page = 1,
    double? ratio,
    String? query,
    String filter = 'all',
    List<String> tags = const [],
    bool flag = false,
    String? fragment,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         BookPageRoute.name,
         args: BookPageRouteArgs(
           key: key,
           bookId: bookId,
           page: page,
           ratio: ratio,
           query: query,
           filter: filter,
           tags: tags,
           flag: flag,
           fragment: fragment,
         ),
         rawPathParams: {'id': bookId, 'page': page, 'ratio': ratio},
         rawQueryParams: {'query': query, 'q': filter, 'tags': tags, 'f': flag},
         fragment: fragment,
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'BookPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<BookPageRouteArgs>(
        orElse: () => BookPageRouteArgs(
          bookId: pathParams.getString('id'),
          page: pathParams.getInt('page', 1),
          ratio: pathParams.optDouble('ratio'),
          query: queryParams.optString('query'),
          filter: queryParams.getString('q', 'all'),
          tags: queryParams.getList('tags', const []),
          flag: queryParams.getBool('f', false),
          fragment: data.fragment,
        ),
      );
      return _i2.BookPage(
        key: args.key,
        bookId: args.bookId,
        page: args.page,
        ratio: args.ratio,
        query: args.query,
        filter: args.filter,
        tags: args.tags,
        flag: args.flag,
        fragment: args.fragment,
      );
    },
  );
}

class BookPageRouteArgs {
  const BookPageRouteArgs({
    this.key,
    required this.bookId,
    this.page = 1,
    this.ratio,
    this.query,
    this.filter = 'all',
    this.tags = const [],
    this.flag = false,
    this.fragment,
  });

  final _i11.Key? key;

  final String bookId;

  final int page;

  final double? ratio;

  final String? query;

  final String filter;

  final List<String> tags;

  final bool flag;

  final String? fragment;

  @override
  String toString() {
    return 'BookPageRouteArgs{key: $key, bookId: $bookId, page: $page, ratio: $ratio, query: $query, filter: $filter, tags: $tags, flag: $flag, fragment: $fragment}';
  }
}

/// generated route for
/// [_i3.ChildrenPage]
class ChildrenPageRoute extends _i10.PageRouteInfo<ChildrenPageRouteArgs> {
  ChildrenPageRoute({
    List<String> children0 = const ['a'],
    List<_i10.PageRouteInfo>? children,
  }) : super(
         ChildrenPageRoute.name,
         args: ChildrenPageRouteArgs(children: children0),
         rawQueryParams: {'children': children},
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'ChildrenPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<ChildrenPageRouteArgs>(
        orElse: () => ChildrenPageRouteArgs(
          children: queryParams.getList('children', const ['a']),
        ),
      );
      return _i3.ChildrenPage(children: args.children);
    },
  );
}

class ChildrenPageRouteArgs {
  const ChildrenPageRouteArgs({this.children = const ['a']});

  final List<String> children;

  @override
  String toString() {
    return 'ChildrenPageRouteArgs{children: $children}';
  }
}

/// generated route for
/// [_i3.CollectionsPage]
class CollectionsPageRoute
    extends _i10.PageRouteInfo<CollectionsPageRouteArgs> {
  CollectionsPageRoute({
    List<_i12.User>? a,
    Set<List<_i12.Mode>>? b,
    Map<String, _i12.User?>? c,
    Iterable<dynamic>? d,
    List<dynamic>? e,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         CollectionsPageRoute.name,
         args: CollectionsPageRouteArgs(a: a, b: b, c: c, d: d, e: e),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'CollectionsPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CollectionsPageRouteArgs>(
        orElse: () => const CollectionsPageRouteArgs(),
      );
      return _i3.CollectionsPage(
        a: args.a,
        b: args.b,
        c: args.c,
        d: args.d,
        e: args.e,
      );
    },
  );
}

class CollectionsPageRouteArgs {
  const CollectionsPageRouteArgs({this.a, this.b, this.c, this.d, this.e});

  final List<_i12.User>? a;

  final Set<List<_i12.Mode>>? b;

  final Map<String, _i12.User?>? c;

  final Iterable<dynamic>? d;

  final List<dynamic>? e;

  @override
  String toString() {
    return 'CollectionsPageRouteArgs{a: $a, b: $b, c: $c, d: $d, e: $e}';
  }
}

/// generated route for
/// [_i3.DefaultsPage]
class DefaultsPageRoute extends _i10.PageRouteInfo<DefaultsPageRouteArgs> {
  DefaultsPageRoute({
    _i11.Key? key,
    _i12.User empty = const [],
    List<int> list = const [1, 2],
    List<_i12.User> nested = const [User('')],
    double ratio = -1.50,
    _i4.Card card = const _i4.Card(),
    _i11.TextDirection direction = _i11.TextDirection.ltr,
    Type type = int,
    (int, {String a}) record = const (1, a: 'b'),
    double double_ = 1e3,
    String long =
        'a'
        'b',
    String condition = 1 > 2 ? 'x' : "y",
    List<_i10.PageRouteInfo>? children,
  }) : super(
         DefaultsPageRoute.name,
         args: DefaultsPageRouteArgs(
           key: key,
           empty: empty,
           list: list,
           nested: nested,
           ratio: ratio,
           card: card,
           direction: direction,
           type: type,
           record: record,
           double_: double_,
           long: long,
           condition: condition,
         ),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'DefaultsPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DefaultsPageRouteArgs>(
        orElse: () => const DefaultsPageRouteArgs(),
      );
      return _i3.DefaultsPage(
        key: args.key,
        empty: args.empty,
        list: args.list,
        nested: args.nested,
        ratio: args.ratio,
        card: args.card,
        direction: args.direction,
        type: args.type,
        record: args.record,
        double_: args.double_,
        long: args.long,
        condition: args.condition,
      );
    },
  );
}

class DefaultsPageRouteArgs {
  const DefaultsPageRouteArgs({
    this.key,
    this.empty = const [],
    this.list = const [1, 2],
    this.nested = const [User('')],
    this.ratio = -1.50,
    this.card = const _i4.Card(),
    this.direction = _i11.TextDirection.ltr,
    this.type = int,
    this.record = const (1, a: 'b'),
    this.double_ = 1e3,
    this.long =
        'a'
        'b',
    this.condition = 1 > 2 ? 'x' : "y",
  });

  final _i11.Key? key;

  final _i12.User empty;

  final List<int> list;

  final List<_i12.User> nested;

  final double ratio;

  final _i4.Card card;

  final _i11.TextDirection direction;

  final Type type;

  final (int, {String a}) record;

  final double double_;

  final String long;

  final String condition;

  @override
  String toString() {
    return 'DefaultsPageRouteArgs{key: $key, empty: $empty, list: $list, nested: $nested, ratio: $ratio, card: $card, direction: $direction, type: $type, record: $record, double_: $double_, long: $long, condition: $condition}';
  }
}

/// generated route for
/// [_i5.DetailsPage]
class DetailsPageRoute extends _i10.PageRouteInfo<DetailsPageRouteArgs> {
  DetailsPageRoute({
    required int first,
    required String? second,
    _i11.Key? key,
    required _i6.User user,
    _i6.Mode mode = _i6.Mode.light,
    List<_i6.User> users = const [],
    Map<String, List<int?>> map = const {},
    Set<int> set = const {},
    _i6.User nobody = _i6.m.User.nobody,
    _i6.User made = const _i6.User('a'),
    _i6.User tagged = const _i6.User('a', ['b']),
    int count = 1 + 2,
    String text = 'it\'s "x" \$a',
    List<_i11.Widget>? children0,
    Iterable<_i6.Box<_i6.User?>>? each,
    _i6.Box<Map<String, _i6.Box<dynamic>>>? box,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         DetailsPageRoute.name,
         args: DetailsPageRouteArgs(
           first: first,
           second: second,
           key: key,
           user: user,
           mode: mode,
           users: users,
           map: map,
           set: set,
           nobody: nobody,
           made: made,
           tagged: tagged,
           count: count,
           text: text,
           children: children0,
           each: each,
           box: box,
         ),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'DetailsPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailsPageRouteArgs>();
      return _i5.DetailsPage(
        args.first,
        args.second,
        key: args.key,
        user: args.user,
        mode: args.mode,
        users: args.users,
        map: args.map,
        set: args.set,
        nobody: args.nobody,
        made: args.made,
        tagged: args.tagged,
        count: args.count,
        text: args.text,
        children: args.children,
        each: args.each,
        box: args.box,
      );
    },
  );
}

class DetailsPageRouteArgs {
  const DetailsPageRouteArgs({
    required this.first,
    required this.second,
    this.key,
    required this.user,
    this.mode = _i6.Mode.light,
    this.users = const [],
    this.map = const {},
    this.set = const {},
    this.nobody = _i6.m.User.nobody,
    this.made = const _i6.User('a'),
    this.tagged = const _i6.User('a', ['b']),
    this.count = 1 + 2,
    this.text = 'it\'s "x" \$a',
    this.children,
    this.each,
    this.box,
  });

  final int first;

  final String? second;

  final _i11.Key? key;

  final _i6.User user;

  final _i6.Mode mode;

  final List<_i6.User> users;

  final Map<String, List<int?>> map;

  final Set<int> set;

  final _i6.User nobody;

  final _i6.User made;

  final _i6.User tagged;

  final int count;

  final String text;

  final List<_i11.Widget>? children;

  final Iterable<_i6.Box<_i6.User?>>? each;

  final _i6.Box<Map<String, _i6.Box<dynamic>>>? box;

  @override
  String toString() {
    return 'DetailsPageRouteArgs{first: $first, second: $second, key: $key, user: $user, mode: $mode, users: $users, map: $map, set: $set, nobody: $nobody, made: $made, tagged: $tagged, count: $count, text: $text, children: $children, each: $each, box: $box}';
  }
}

/// generated route for
/// [_i3.FactoryPage]
class FactoryPageRoute extends _i10.PageRouteInfo<FactoryPageRouteArgs> {
  FactoryPageRoute({int? a, List<_i10.PageRouteInfo>? children})
    : super(
        FactoryPageRoute.name,
        args: FactoryPageRouteArgs(a: a),
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'FactoryPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FactoryPageRouteArgs>(
        orElse: () => const FactoryPageRouteArgs(),
      );
      return _i3.FactoryPage(a: args.a);
    },
  );
}

class FactoryPageRouteArgs {
  const FactoryPageRouteArgs({this.a});

  final int? a;

  @override
  String toString() {
    return 'FactoryPageRouteArgs{a: $a}';
  }
}

/// generated route for
/// [_i2.FragmentPage]
class FragmentPageRoute extends _i10.PageRouteInfo<FragmentPageRouteArgs> {
  FragmentPageRoute({String? part, int? x, List<_i10.PageRouteInfo>? children})
    : super(
        FragmentPageRoute.name,
        args: FragmentPageRouteArgs(part: part, x: x),
        fragment: part,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'FragmentPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FragmentPageRouteArgs>(
        orElse: () => const FragmentPageRouteArgs(),
      );
      return _i2.FragmentPage(part: args.part, x: args.x);
    },
  );
}

class FragmentPageRouteArgs {
  const FragmentPageRouteArgs({this.part, this.x});

  final String? part;

  final int? x;

  @override
  String toString() {
    return 'FragmentPageRouteArgs{part: $part, x: $x}';
  }
}

/// generated route for
/// [_i7.FunctionsPage]
class FunctionsPageRoute extends _i10.PageRouteInfo<FunctionsPageRouteArgs> {
  FunctionsPageRoute({
    required void Function(int) one,
    void Function(void Function(User))? nested,
    void Function({int? a})? named,
    int Function([int])? short,
    int Function(String)? old,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         FunctionsPageRoute.name,
         args: FunctionsPageRouteArgs(
           one: one,
           nested: nested,
           named: named,
           short: short,
           old: old,
         ),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'FunctionsPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FunctionsPageRouteArgs>();
      return _i7.FunctionsPage(
        args.one,
        nested: args.nested,
        named: args.named,
        short: args.short,
        old: args.old,
      );
    },
  );
}

class FunctionsPageRouteArgs {
  const FunctionsPageRouteArgs({
    required this.one,
    this.nested,
    this.named,
    this.short,
    this.old,
  });

  final void Function(int) one;

  final void Function(void Function(User))? nested;

  final void Function({int? a})? named;

  final int Function([int])? short;

  final int Function(String)? old;

  @override
  String toString() {
    return 'FunctionsPageRouteArgs{one: $one, nested: $nested, named: $named, short: $short, old: $old}';
  }
}

/// generated route for
/// [_i1.GenericPage<dynamic>]
class GenericRoute extends _i10.PageRouteInfo<GenericRouteArgs> {
  GenericRoute({
    _i11.Key? key,
    T? value,
    List<dynamic>? all,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         GenericRoute.name,
         args: GenericRouteArgs(key: key, value: value, all: all),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'GenericRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GenericRouteArgs>(
        orElse: () => const GenericRouteArgs(),
      );
      return _i1.GenericPage<dynamic>(
        key: args.key,
        value: args.value,
        all: args.all,
      );
    },
  );
}

class GenericRouteArgs {
  const GenericRouteArgs({this.key, this.value, this.all});

  final _i11.Key? key;

  final T? value;

  final List<dynamic>? all;

  @override
  String toString() {
    return 'GenericRouteArgs{key: $key, value: $value, all: $all}';
  }
}

/// generated route for
/// [_i1.HomePage]
class HomePageRoute extends _i10.PageRouteInfo<void> {
  const HomePageRoute({List<_i10.PageRouteInfo>? children})
    : super(HomePageRoute.name, initialChildren: children, argsEquality: false);

  static const String name = 'HomePageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i1.HomePage();
    },
  );
}

/// generated route for
/// [_i1.ImplicitPage]
class ImplicitPageRoute extends _i10.PageRouteInfo<void> {
  const ImplicitPageRoute({List<_i10.PageRouteInfo>? children})
    : super(
        ImplicitPageRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'ImplicitPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return _i1.ImplicitPage();
    },
  );
}

/// generated route for
/// [_i8.InPartPage]
class InPartPageRoute extends _i10.PageRouteInfo<InPartPageRouteArgs> {
  InPartPageRoute({
    _i11.Key? key,
    int? snake_case,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         InPartPageRoute.name,
         args: InPartPageRouteArgs(key: key, snake_case: snake_case),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'InPartPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InPartPageRouteArgs>(
        orElse: () => const InPartPageRouteArgs(),
      );
      return _i8.InPartPage(key: args.key, snake_case: args.snake_case);
    },
  );
}

class InPartPageRouteArgs {
  const InPartPageRouteArgs({this.key, this.snake_case});

  final _i11.Key? key;

  final int? snake_case;

  @override
  String toString() {
    return 'InPartPageRouteArgs{key: $key, snake_case: $snake_case}';
  }
}

/// generated route for
/// [_i2.InheritPage]
class InheritPageRoute extends _i10.PageRouteInfo<InheritPageRouteArgs> {
  InheritPageRoute({
    _i11.Key? key,
    String? extra,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         InheritPageRoute.name,
         args: InheritPageRouteArgs(key: key, extra: extra),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'InheritPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<InheritPageRouteArgs>(
        orElse: () => InheritPageRouteArgs(),
      );
      return _i2.InheritPage(
        key: args.key,
        id: pathParams.getInt('id'),
        other: pathParams.optBool('other'),
        extra: args.extra,
      );
    },
  );
}

class InheritPageRouteArgs {
  const InheritPageRouteArgs({this.key, this.extra});

  final _i11.Key? key;

  final String? extra;

  @override
  String toString() {
    return 'InheritPageRouteArgs{key: $key, extra: $extra}';
  }
}

/// generated route for
/// [_i1.NamedPage]
class CustomName extends _i10.PageRouteInfo<void> {
  const CustomName({List<_i10.PageRouteInfo>? children})
    : super(CustomName.name, initialChildren: children, argsEquality: false);

  static const String name = 'CustomName';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i1.NamedPage();
    },
  );
}

/// generated route for
/// [_i1.NoConstPage]
class NoConstPageRoute extends _i10.PageRouteInfo<NoConstPageRouteArgs> {
  NoConstPageRoute({_i11.Key? key, List<_i10.PageRouteInfo>? children})
    : super(
        NoConstPageRoute.name,
        args: NoConstPageRouteArgs(key: key),
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'NoConstPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NoConstPageRouteArgs>(
        orElse: () => const NoConstPageRouteArgs(),
      );
      return _i1.NoConstPage(key: args.key);
    },
  );
}

class NoConstPageRouteArgs {
  const NoConstPageRouteArgs({this.key});

  final _i11.Key? key;

  @override
  String toString() {
    return 'NoConstPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i1.NoKeyPage]
class NoKeyPageRoute extends _i10.PageRouteInfo<void> {
  const NoKeyPageRoute({List<_i10.PageRouteInfo>? children})
    : super(
        NoKeyPageRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'NoKeyPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return _i1.NoKeyPage();
    },
  );
}

/// generated route for
/// [_i1.OldKeyScreen]
class OldKeyScreenRoute extends _i10.PageRouteInfo<void> {
  const OldKeyScreenRoute({List<_i10.PageRouteInfo>? children})
    : super(
        OldKeyScreenRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'OldKeyScreenRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i1.OldKeyScreen();
    },
  );
}

/// generated route for
/// [_i2.OnlyInheritPage]
class OnlyInheritPageRoute extends _i10.PageRouteInfo<void> {
  OnlyInheritPageRoute({List<_i10.PageRouteInfo>? children})
    : super(
        OnlyInheritPageRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'OnlyInheritPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      return _i2.OnlyInheritPage(id: pathParams.getString('id'));
    },
  );
}

/// generated route for
/// [_i5.OptionalPage]
class OptionalPageRoute extends _i10.PageRouteInfo<OptionalPageRouteArgs> {
  OptionalPageRoute({
    required int a = 3,
    required _i6.Box<int>? b,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         OptionalPageRoute.name,
         args: OptionalPageRouteArgs(a: a, b: b),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'OptionalPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OptionalPageRouteArgs>();
      return _i5.OptionalPage(args.a, args.b);
    },
  );
}

class OptionalPageRouteArgs {
  const OptionalPageRouteArgs({required this.a = 3, required this.b});

  final int a;

  final _i6.Box<int>? b;

  @override
  String toString() {
    return 'OptionalPageRouteArgs{a: $a, b: $b}';
  }
}

/// generated route for
/// [_i8.PrefixedPage]
class PrefixedPageRoute extends _i10.PageRouteInfo<void> {
  const PrefixedPageRoute({List<_i10.PageRouteInfo>? children})
    : super(
        PrefixedPageRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'PrefixedPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i8.PrefixedPage();
    },
  );
}

/// generated route for
/// [_i3.SameKeysPage]
class SameKeysPageRoute extends _i10.PageRouteInfo<SameKeysPageRouteArgs> {
  SameKeysPageRoute({
    String? a,
    String? b,
    String? c,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         SameKeysPageRoute.name,
         args: SameKeysPageRouteArgs(a: a, b: b, c: c),
         rawPathParams: {'id': b},
         rawQueryParams: {'it\'s': c},
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'SameKeysPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<SameKeysPageRouteArgs>(
        orElse: () => SameKeysPageRouteArgs(
          a: pathParams.optString('id'),
          b: pathParams.optString('id'),
          c: queryParams.optString('it\'s'),
        ),
      );
      return _i3.SameKeysPage(a: args.a, b: args.b, c: args.c);
    },
  );
}

class SameKeysPageRouteArgs {
  const SameKeysPageRouteArgs({this.a, this.b, this.c});

  final String? a;

  final String? b;

  final String? c;

  @override
  String toString() {
    return 'SameKeysPageRouteArgs{a: $a, b: $b, c: $c}';
  }
}

/// generated route for
/// [_i3.SuperPage]
class SuperPageRoute extends _i10.PageRouteInfo<SuperPageRouteArgs> {
  SuperPageRoute({
    _i11.Key? key,
    int inherited = 5,
    required String needed,
    _i12.User? type,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         SuperPageRoute.name,
         args: SuperPageRouteArgs(
           key: key,
           inherited: inherited,
           needed: needed,
           type: type,
         ),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'SuperPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SuperPageRouteArgs>();
      return _i3.SuperPage(
        key: args.key,
        inherited: args.inherited,
        needed: args.needed,
        type: args.type,
      );
    },
  );
}

class SuperPageRouteArgs {
  const SuperPageRouteArgs({
    this.key,
    this.inherited = 5,
    required this.needed,
    this.type,
  });

  final _i11.Key? key;

  final int inherited;

  final String needed;

  final _i12.User? type;

  @override
  String toString() {
    return 'SuperPageRouteArgs{key: $key, inherited: $inherited, needed: $needed, type: $type}';
  }
}

/// generated route for
/// [_i1.TabsView]
class TabsViewRoute extends _i10.PageRouteInfo<void> {
  const TabsViewRoute({List<_i10.PageRouteInfo>? children})
    : super(TabsViewRoute.name, initialChildren: children, argsEquality: false);

  static const String name = 'TabsViewRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i1.TabsView();
    },
  );
}

/// generated route for
/// [_i9.TestPage]
class TestPageRoute extends _i10.PageRouteInfo<TestPageRouteArgs> {
  TestPageRoute({
    _i11.Key? key,
    _i13.Helper? helper,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         TestPageRoute.name,
         args: TestPageRouteArgs(key: key, helper: helper),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'TestPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TestPageRouteArgs>(
        orElse: () => const TestPageRouteArgs(),
      );
      return _i9.TestPage(key: args.key, helper: args.helper);
    },
  );
}

class TestPageRouteArgs {
  const TestPageRouteArgs({this.key, this.helper});

  final _i11.Key? key;

  final _i13.Helper? helper;

  @override
  String toString() {
    return 'TestPageRouteArgs{key: $key, helper: $helper}';
  }
}

/// generated route for
/// [_i5.TypesPage]
class TypesPageRoute extends _i10.PageRouteInfo<TypesPageRouteArgs> {
  TypesPageRoute({
    required void Function() onTap,
    required _i11.Widget Function(_i6.User, [int?, String?]) build,
    _i14.Future<void> Function({
      required int a,
      required String b,
      _i6.Box<_i6.User>? box,
    })?
    changed,
    _i14.Future<void>? future,
    _i14.StreamController<_i6.User>? stream,
    _i15.Uint8List? bytes,
    dynamic anything,
    Object? object,
    _i12.OnUser? onUser,
    _i6.Maker<_i6.User>? maker,
    _i12.Users? users,
    _i12.Pair<int, _i6.User>? pair,
    (int, _i6.User?, {List<_i6.User> all, String name})? record,
    (int,)? single,
    _i12.Hidden? hidden,
    List<void>? functions,
    List<(int, String)>? records,
    _i16.Card? card,
    _i11.VoidCallback? callback,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         TypesPageRoute.name,
         args: TypesPageRouteArgs(
           onTap: onTap,
           build: build,
           changed: changed,
           future: future,
           stream: stream,
           bytes: bytes,
           anything: anything,
           object: object,
           onUser: onUser,
           maker: maker,
           users: users,
           pair: pair,
           record: record,
           single: single,
           hidden: hidden,
           functions: functions,
           records: records,
           card: card,
           callback: callback,
         ),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'TypesPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TypesPageRouteArgs>();
      return _i5.TypesPage(
        onTap: args.onTap,
        build: args.build,
        changed: args.changed,
        future: args.future,
        stream: args.stream,
        bytes: args.bytes,
        anything: args.anything,
        object: args.object,
        onUser: args.onUser,
        maker: args.maker,
        users: args.users,
        pair: args.pair,
        record: args.record,
        single: args.single,
        hidden: args.hidden,
        functions: args.functions,
        records: args.records,
        card: args.card,
        callback: args.callback,
      );
    },
  );
}

class TypesPageRouteArgs {
  const TypesPageRouteArgs({
    required this.onTap,
    required this.build,
    this.changed,
    this.future,
    this.stream,
    this.bytes,
    this.anything,
    this.object,
    this.onUser,
    this.maker,
    this.users,
    this.pair,
    this.record,
    this.single,
    this.hidden,
    this.functions,
    this.records,
    this.card,
    this.callback,
  });

  final void Function() onTap;

  final _i11.Widget Function(_i6.User, [int?, String?]) build;

  final _i14.Future<void> Function({
    required int a,
    required String b,
    _i6.Box<_i6.User>? box,
  })?
  changed;

  final _i14.Future<void>? future;

  final _i14.StreamController<_i6.User>? stream;

  final _i15.Uint8List? bytes;

  final dynamic anything;

  final Object? object;

  final _i12.OnUser? onUser;

  final _i6.Maker<_i6.User>? maker;

  final _i12.Users? users;

  final _i12.Pair<int, _i6.User>? pair;

  final (int, _i6.User?, {List<_i6.User> all, String name})? record;

  final (int,)? single;

  final _i12.Hidden? hidden;

  final List<void>? functions;

  final List<(int, String)>? records;

  final _i16.Card? card;

  final _i11.VoidCallback? callback;

  @override
  String toString() {
    return 'TypesPageRouteArgs{onTap: $onTap, build: $build, changed: $changed, future: $future, stream: $stream, bytes: $bytes, anything: $anything, object: $object, onUser: $onUser, maker: $maker, users: $users, pair: $pair, record: $record, single: $single, hidden: $hidden, functions: $functions, records: $records, card: $card, callback: $callback}';
  }
}

/// generated route for
/// [_i2.UnparsablePage]
class UnparsablePageRoute extends _i10.PageRouteInfo<UnparsablePageRouteArgs> {
  UnparsablePageRoute({
    required Object data,
    required num id,
    int? q,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         UnparsablePageRoute.name,
         args: UnparsablePageRouteArgs(data: data, id: id, q: q),
         rawPathParams: {'id': id},
         rawQueryParams: {'q': q},
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'UnparsablePageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UnparsablePageRouteArgs>();
      return _i2.UnparsablePage(args.data, id: args.id, q: args.q);
    },
  );
}

class UnparsablePageRouteArgs {
  const UnparsablePageRouteArgs({required this.data, required this.id, this.q});

  final Object data;

  final num id;

  final int? q;

  @override
  String toString() {
    return 'UnparsablePageRouteArgs{data: $data, id: $id, q: $q}';
  }
}

/// generated route for
/// [_i1.WrappedArgsPage]
class WrappedArgsPageRoute
    extends _i10.PageRouteInfo<WrappedArgsPageRouteArgs> {
  WrappedArgsPageRoute({
    _i11.Key? key,
    required int id,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         WrappedArgsPageRoute.name,
         args: WrappedArgsPageRouteArgs(key: key, id: id),
         initialChildren: children,
         argsEquality: false,
       );

  static const String name = 'WrappedArgsPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WrappedArgsPageRouteArgs>();
      return _i10.WrappedRoute(
        child: _i1.WrappedArgsPage(key: args.key, id: args.id),
      );
    },
  );
}

class WrappedArgsPageRouteArgs {
  const WrappedArgsPageRouteArgs({this.key, required this.id});

  final _i11.Key? key;

  final int id;

  @override
  String toString() {
    return 'WrappedArgsPageRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i1.WrappedPage]
class WrappedPageRoute extends _i10.PageRouteInfo<void> {
  const WrappedPageRoute({List<_i10.PageRouteInfo>? children})
    : super(
        WrappedPageRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = 'WrappedPageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return _i10.WrappedRoute(child: const _i1.WrappedPage());
    },
  );
}

/// generated route for
/// [_PrivatePage]
class _PrivatePageRoute extends _i10.PageRouteInfo<void> {
  const _PrivatePageRoute({List<_i10.PageRouteInfo>? children})
    : super(
        _PrivatePageRoute.name,
        initialChildren: children,
        argsEquality: false,
      );

  static const String name = '_PrivatePageRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _PrivatePage();
    },
  );
}
