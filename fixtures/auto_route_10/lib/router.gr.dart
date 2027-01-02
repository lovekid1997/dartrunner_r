// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i13;
import 'dart:typed_data' as _i14;

import 'package:auto_route/auto_route.dart' as _i9;
import 'package:auto_route_10_fixtures/models/barrel.dart' as _i6;
import 'package:auto_route_10_fixtures/models/models.dart' as _i12;
import 'package:auto_route_10_fixtures/other.dart' as _i7;
import 'package:auto_route_10_fixtures/pages/defaults.dart' as _i3;
import 'package:auto_route_10_fixtures/pages/params.dart' as _i5;
import 'package:auto_route_10_fixtures/pages/part_page.dart' as _i8;
import 'package:auto_route_10_fixtures/pages/simple.dart' as _i1;
import 'package:auto_route_10_fixtures/pages/urls.dart' as _i2;
import 'package:collection/collection.dart' as _i10;
import 'package:flutter/src/material.dart' as _i15;
import 'package:flutter/widgets.dart' as _i11;
import 'package:material_ui/material_ui.dart' as _i4;

/// generated route for
/// [_i1.$DollarPage]
class $DollarRoute extends _i9.PageRouteInfo<void> {
  const $DollarRoute({List<_i9.PageRouteInfo>? children})
    : super($DollarRoute.name, initialChildren: children);

  static const String name = '$DollarRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i1.$DollarPage();
    },
  );
}

/// generated route for
/// [_i2.AllTypesPage]
class AllTypesRoute extends _i9.PageRouteInfo<AllTypesRouteArgs> {
  AllTypesRoute({
    required int a,
    int? b,
    required bool c,
    bool? d,
    num? e,
    required dynamic f,
    double? g,
    List<String>? h,
    Object? i,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         AllTypesRoute.name,
         args: AllTypesRouteArgs(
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
       );

  static const String name = 'AllTypesRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<AllTypesRouteArgs>(
        orElse: () => AllTypesRouteArgs(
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

class AllTypesRouteArgs {
  const AllTypesRouteArgs({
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
    return 'AllTypesRouteArgs{a: $a, b: $b, c: $c, d: $d, e: $e, f: $f, g: $g, h: $h, i: $i}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AllTypesRouteArgs) return false;
    return a == other.a &&
        b == other.b &&
        c == other.c &&
        d == other.d &&
        e == other.e &&
        f == other.f &&
        g == other.g &&
        const _i10.ListEquality<String>().equals(h, other.h) &&
        i == other.i;
  }

  @override
  int get hashCode =>
      a.hashCode ^
      b.hashCode ^
      c.hashCode ^
      d.hashCode ^
      e.hashCode ^
      f.hashCode ^
      g.hashCode ^
      const _i10.ListEquality<String>().hash(h) ^
      i.hashCode;
}

/// generated route for
/// [_i2.BookPage]
class BookRoute extends _i9.PageRouteInfo<BookRouteArgs> {
  BookRoute({
    _i11.Key? key,
    required String bookId,
    int page = 1,
    double? ratio,
    String? query,
    String filter = 'all',
    List<String> tags = const [],
    bool flag = false,
    String? fragment,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         BookRoute.name,
         args: BookRouteArgs(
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
       );

  static const String name = 'BookRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<BookRouteArgs>(
        orElse: () => BookRouteArgs(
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

class BookRouteArgs {
  const BookRouteArgs({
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
    return 'BookRouteArgs{key: $key, bookId: $bookId, page: $page, ratio: $ratio, query: $query, filter: $filter, tags: $tags, flag: $flag, fragment: $fragment}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BookRouteArgs) return false;
    return key == other.key &&
        bookId == other.bookId &&
        page == other.page &&
        ratio == other.ratio &&
        query == other.query &&
        filter == other.filter &&
        const _i10.ListEquality<String>().equals(tags, other.tags) &&
        flag == other.flag &&
        fragment == other.fragment;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      bookId.hashCode ^
      page.hashCode ^
      ratio.hashCode ^
      query.hashCode ^
      filter.hashCode ^
      const _i10.ListEquality<String>().hash(tags) ^
      flag.hashCode ^
      fragment.hashCode;
}

/// generated route for
/// [_i3.ChildrenPage]
class ChildrenRoute extends _i9.PageRouteInfo<ChildrenRouteArgs> {
  ChildrenRoute({
    List<String> children0 = const ['a'],
    List<_i9.PageRouteInfo>? children,
  }) : super(
         ChildrenRoute.name,
         args: ChildrenRouteArgs(children: children0),
         rawQueryParams: {'children': children},
         initialChildren: children,
       );

  static const String name = 'ChildrenRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<ChildrenRouteArgs>(
        orElse: () => ChildrenRouteArgs(
          children: queryParams.getList('children', const ['a']),
        ),
      );
      return _i3.ChildrenPage(children: args.children);
    },
  );
}

class ChildrenRouteArgs {
  const ChildrenRouteArgs({this.children = const ['a']});

  final List<String> children;

  @override
  String toString() {
    return 'ChildrenRouteArgs{children: $children}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ChildrenRouteArgs) return false;
    return const _i10.ListEquality<String>().equals(children, other.children);
  }

  @override
  int get hashCode => const _i10.ListEquality<String>().hash(children);
}

/// generated route for
/// [_i3.CollectionsPage]
class CollectionsRoute extends _i9.PageRouteInfo<CollectionsRouteArgs> {
  CollectionsRoute({
    List<_i12.User>? a,
    Set<List<_i12.Mode>>? b,
    Map<String, _i12.User?>? c,
    Iterable<dynamic>? d,
    List<dynamic>? e,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         CollectionsRoute.name,
         args: CollectionsRouteArgs(a: a, b: b, c: c, d: d, e: e),
         initialChildren: children,
       );

  static const String name = 'CollectionsRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CollectionsRouteArgs>(
        orElse: () => const CollectionsRouteArgs(),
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

class CollectionsRouteArgs {
  const CollectionsRouteArgs({this.a, this.b, this.c, this.d, this.e});

  final List<_i12.User>? a;

  final Set<List<_i12.Mode>>? b;

  final Map<String, _i12.User?>? c;

  final Iterable<dynamic>? d;

  final List<dynamic>? e;

  @override
  String toString() {
    return 'CollectionsRouteArgs{a: $a, b: $b, c: $c, d: $d, e: $e}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CollectionsRouteArgs) return false;
    return const _i10.ListEquality<_i12.User>().equals(a, other.a) &&
        const _i10.SetEquality<List<_i12.Mode>>().equals(b, other.b) &&
        const _i10.MapEquality<String, _i12.User?>().equals(c, other.c) &&
        const _i10.IterableEquality<dynamic>().equals(d, other.d) &&
        const _i10.ListEquality<dynamic>().equals(e, other.e);
  }

  @override
  int get hashCode =>
      const _i10.ListEquality<_i12.User>().hash(a) ^
      const _i10.SetEquality<List<_i12.Mode>>().hash(b) ^
      const _i10.MapEquality<String, _i12.User?>().hash(c) ^
      const _i10.IterableEquality<dynamic>().hash(d) ^
      const _i10.ListEquality<dynamic>().hash(e);
}

/// generated route for
/// [_i3.DefaultsPage]
class DefaultsRoute extends _i9.PageRouteInfo<DefaultsRouteArgs> {
  DefaultsRoute({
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
    List<_i9.PageRouteInfo>? children,
  }) : super(
         DefaultsRoute.name,
         args: DefaultsRouteArgs(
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
       );

  static const String name = 'DefaultsRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DefaultsRouteArgs>(
        orElse: () => const DefaultsRouteArgs(),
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

class DefaultsRouteArgs {
  const DefaultsRouteArgs({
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
    return 'DefaultsRouteArgs{key: $key, empty: $empty, list: $list, nested: $nested, ratio: $ratio, card: $card, direction: $direction, type: $type, record: $record, double_: $double_, long: $long, condition: $condition}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DefaultsRouteArgs) return false;
    return key == other.key &&
        empty == other.empty &&
        const _i10.ListEquality<int>().equals(list, other.list) &&
        const _i10.ListEquality<_i12.User>().equals(nested, other.nested) &&
        ratio == other.ratio &&
        card == other.card &&
        direction == other.direction &&
        type == other.type &&
        record == other.record &&
        double_ == other.double_ &&
        long == other.long &&
        condition == other.condition;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      empty.hashCode ^
      const _i10.ListEquality<int>().hash(list) ^
      const _i10.ListEquality<_i12.User>().hash(nested) ^
      ratio.hashCode ^
      card.hashCode ^
      direction.hashCode ^
      type.hashCode ^
      record.hashCode ^
      double_.hashCode ^
      long.hashCode ^
      condition.hashCode;
}

/// generated route for
/// [_i5.DetailsPage]
class DetailsRoute extends _i9.PageRouteInfo<DetailsRouteArgs> {
  DetailsRoute({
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
    List<_i9.PageRouteInfo>? children,
  }) : super(
         DetailsRoute.name,
         args: DetailsRouteArgs(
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
       );

  static const String name = 'DetailsRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailsRouteArgs>();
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

class DetailsRouteArgs {
  const DetailsRouteArgs({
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
    return 'DetailsRouteArgs{first: $first, second: $second, key: $key, user: $user, mode: $mode, users: $users, map: $map, set: $set, nobody: $nobody, made: $made, tagged: $tagged, count: $count, text: $text, children: $children, each: $each, box: $box}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailsRouteArgs) return false;
    return first == other.first &&
        second == other.second &&
        key == other.key &&
        user == other.user &&
        mode == other.mode &&
        const _i10.ListEquality<_i6.User>().equals(users, other.users) &&
        const _i10.MapEquality<String, List<int?>>().equals(map, other.map) &&
        const _i10.SetEquality<int>().equals(set, other.set) &&
        nobody == other.nobody &&
        made == other.made &&
        tagged == other.tagged &&
        count == other.count &&
        text == other.text &&
        const _i10.ListEquality<_i11.Widget>().equals(
          children,
          other.children,
        ) &&
        const _i10.IterableEquality<_i6.Box<_i6.User?>>().equals(
          each,
          other.each,
        ) &&
        box == other.box;
  }

  @override
  int get hashCode =>
      first.hashCode ^
      second.hashCode ^
      key.hashCode ^
      user.hashCode ^
      mode.hashCode ^
      const _i10.ListEquality<_i6.User>().hash(users) ^
      const _i10.MapEquality<String, List<int?>>().hash(map) ^
      const _i10.SetEquality<int>().hash(set) ^
      nobody.hashCode ^
      made.hashCode ^
      tagged.hashCode ^
      count.hashCode ^
      text.hashCode ^
      const _i10.ListEquality<_i11.Widget>().hash(children) ^
      const _i10.IterableEquality<_i6.Box<_i6.User?>>().hash(each) ^
      box.hashCode;
}

/// generated route for
/// [_i3.FactoryPage]
class FactoryRoute extends _i9.PageRouteInfo<FactoryRouteArgs> {
  FactoryRoute({int? a, List<_i9.PageRouteInfo>? children})
    : super(
        FactoryRoute.name,
        args: FactoryRouteArgs(a: a),
        initialChildren: children,
      );

  static const String name = 'FactoryRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FactoryRouteArgs>(
        orElse: () => const FactoryRouteArgs(),
      );
      return _i3.FactoryPage(a: args.a);
    },
  );
}

class FactoryRouteArgs {
  const FactoryRouteArgs({this.a});

  final int? a;

  @override
  String toString() {
    return 'FactoryRouteArgs{a: $a}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FactoryRouteArgs) return false;
    return a == other.a;
  }

  @override
  int get hashCode => a.hashCode;
}

/// generated route for
/// [_i2.FragmentPage]
class FragmentRoute extends _i9.PageRouteInfo<FragmentRouteArgs> {
  FragmentRoute({String? part, int? x, List<_i9.PageRouteInfo>? children})
    : super(
        FragmentRoute.name,
        args: FragmentRouteArgs(part: part, x: x),
        fragment: part,
        initialChildren: children,
      );

  static const String name = 'FragmentRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FragmentRouteArgs>(
        orElse: () => const FragmentRouteArgs(),
      );
      return _i2.FragmentPage(part: args.part, x: args.x);
    },
  );
}

class FragmentRouteArgs {
  const FragmentRouteArgs({this.part, this.x});

  final String? part;

  final int? x;

  @override
  String toString() {
    return 'FragmentRouteArgs{part: $part, x: $x}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FragmentRouteArgs) return false;
    return part == other.part && x == other.x;
  }

  @override
  int get hashCode => part.hashCode ^ x.hashCode;
}

/// generated route for
/// [_i1.GenericPage<dynamic>]
class GenericRoute extends _i9.PageRouteInfo<GenericRouteArgs> {
  GenericRoute({
    _i11.Key? key,
    T? value,
    List<dynamic>? all,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         GenericRoute.name,
         args: GenericRouteArgs(key: key, value: value, all: all),
         initialChildren: children,
       );

  static const String name = 'GenericRoute';

  static _i9.PageInfo page = _i9.PageInfo(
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

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GenericRouteArgs) return false;
    return key == other.key &&
        value == other.value &&
        const _i10.ListEquality<dynamic>().equals(all, other.all);
  }

  @override
  int get hashCode =>
      key.hashCode ^
      value.hashCode ^
      const _i10.ListEquality<dynamic>().hash(all);
}

/// generated route for
/// [_i7.ZHomePage]
class HomeRoute extends _i9.PageRouteInfo<HomeRouteArgs> {
  HomeRoute({_i11.Key? key, int? z, List<_i9.PageRouteInfo>? children})
    : super(
        HomeRoute.name,
        args: HomeRouteArgs(key: key, z: z),
        initialChildren: children,
      );

  static const String name = 'HomeRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeRouteArgs>(
        orElse: () => const HomeRouteArgs(),
      );
      return _i7.ZHomePage(key: args.key, z: args.z);
    },
  );
}

class HomeRouteArgs {
  const HomeRouteArgs({this.key, this.z});

  final _i11.Key? key;

  final int? z;

  @override
  String toString() {
    return 'HomeRouteArgs{key: $key, z: $z}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeRouteArgs) return false;
    return key == other.key && z == other.z;
  }

  @override
  int get hashCode => key.hashCode ^ z.hashCode;
}

/// generated route for
/// [_i1.ImplicitPage]
class ImplicitRoute extends _i9.PageRouteInfo<void> {
  const ImplicitRoute({List<_i9.PageRouteInfo>? children})
    : super(ImplicitRoute.name, initialChildren: children);

  static const String name = 'ImplicitRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return _i1.ImplicitPage();
    },
  );
}

/// generated route for
/// [_i8.InPartPage]
class InPartRoute extends _i9.PageRouteInfo<InPartRouteArgs> {
  InPartRoute({
    _i11.Key? key,
    int? snake_case,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         InPartRoute.name,
         args: InPartRouteArgs(key: key, snake_case: snake_case),
         initialChildren: children,
       );

  static const String name = 'InPartRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InPartRouteArgs>(
        orElse: () => const InPartRouteArgs(),
      );
      return _i8.InPartPage(key: args.key, snake_case: args.snake_case);
    },
  );
}

class InPartRouteArgs {
  const InPartRouteArgs({this.key, this.snake_case});

  final _i11.Key? key;

  final int? snake_case;

  @override
  String toString() {
    return 'InPartRouteArgs{key: $key, snake_case: $snake_case}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InPartRouteArgs) return false;
    return key == other.key && snake_case == other.snake_case;
  }

  @override
  int get hashCode => key.hashCode ^ snake_case.hashCode;
}

/// generated route for
/// [_i2.InheritPage]
class InheritRoute extends _i9.PageRouteInfo<InheritRouteArgs> {
  InheritRoute({
    _i11.Key? key,
    String? extra,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         InheritRoute.name,
         args: InheritRouteArgs(key: key, extra: extra),
         initialChildren: children,
       );

  static const String name = 'InheritRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<InheritRouteArgs>(
        orElse: () => InheritRouteArgs(),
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

class InheritRouteArgs {
  const InheritRouteArgs({this.key, this.extra});

  final _i11.Key? key;

  final String? extra;

  @override
  String toString() {
    return 'InheritRouteArgs{key: $key, extra: $extra}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InheritRouteArgs) return false;
    return key == other.key && extra == other.extra;
  }

  @override
  int get hashCode => key.hashCode ^ extra.hashCode;
}

/// generated route for
/// [_i1.NamedPage]
class CustomName extends _i9.PageRouteInfo<void> {
  const CustomName({List<_i9.PageRouteInfo>? children})
    : super(CustomName.name, initialChildren: children);

  static const String name = 'CustomName';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i1.NamedPage();
    },
  );
}

/// generated route for
/// [_i1.NoConstPage]
class NoConstRoute extends _i9.PageRouteInfo<NoConstRouteArgs> {
  NoConstRoute({_i11.Key? key, List<_i9.PageRouteInfo>? children})
    : super(
        NoConstRoute.name,
        args: NoConstRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'NoConstRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NoConstRouteArgs>(
        orElse: () => const NoConstRouteArgs(),
      );
      return _i1.NoConstPage(key: args.key);
    },
  );
}

class NoConstRouteArgs {
  const NoConstRouteArgs({this.key});

  final _i11.Key? key;

  @override
  String toString() {
    return 'NoConstRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NoConstRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i1.NoKeyPage]
class NoKeyRoute extends _i9.PageRouteInfo<void> {
  const NoKeyRoute({List<_i9.PageRouteInfo>? children})
    : super(NoKeyRoute.name, initialChildren: children);

  static const String name = 'NoKeyRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return _i1.NoKeyPage();
    },
  );
}

/// generated route for
/// [_i1.OldKeyScreen]
class OldKeyRoute extends _i9.PageRouteInfo<void> {
  const OldKeyRoute({List<_i9.PageRouteInfo>? children})
    : super(OldKeyRoute.name, initialChildren: children);

  static const String name = 'OldKeyRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i1.OldKeyScreen();
    },
  );
}

/// generated route for
/// [_i2.OnlyInheritPage]
class OnlyInheritRoute extends _i9.PageRouteInfo<void> {
  OnlyInheritRoute({List<_i9.PageRouteInfo>? children})
    : super(OnlyInheritRoute.name, initialChildren: children);

  static const String name = 'OnlyInheritRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      return _i2.OnlyInheritPage(id: pathParams.getString('id'));
    },
  );
}

/// generated route for
/// [_i5.OptionalPage]
class OptionalRoute extends _i9.PageRouteInfo<OptionalRouteArgs> {
  OptionalRoute({
    required int a = 3,
    required _i6.Box<int>? b,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         OptionalRoute.name,
         args: OptionalRouteArgs(a: a, b: b),
         initialChildren: children,
       );

  static const String name = 'OptionalRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OptionalRouteArgs>();
      return _i5.OptionalPage(args.a, args.b);
    },
  );
}

class OptionalRouteArgs {
  const OptionalRouteArgs({required this.a = 3, required this.b});

  final int a;

  final _i6.Box<int>? b;

  @override
  String toString() {
    return 'OptionalRouteArgs{a: $a, b: $b}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OptionalRouteArgs) return false;
    return a == other.a && b == other.b;
  }

  @override
  int get hashCode => a.hashCode ^ b.hashCode;
}

/// generated route for
/// [_i8.PrefixedPage]
class PrefixedRoute extends _i9.PageRouteInfo<void> {
  const PrefixedRoute({List<_i9.PageRouteInfo>? children})
    : super(PrefixedRoute.name, initialChildren: children);

  static const String name = 'PrefixedRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i8.PrefixedPage();
    },
  );
}

/// generated route for
/// [_i3.SameKeysPage]
class SameKeysRoute extends _i9.PageRouteInfo<SameKeysRouteArgs> {
  SameKeysRoute({
    String? a,
    String? b,
    String? c,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         SameKeysRoute.name,
         args: SameKeysRouteArgs(a: a, b: b, c: c),
         rawPathParams: {'id': b},
         rawQueryParams: {'it\'s': c},
         initialChildren: children,
       );

  static const String name = 'SameKeysRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<SameKeysRouteArgs>(
        orElse: () => SameKeysRouteArgs(
          a: pathParams.optString('id'),
          b: pathParams.optString('id'),
          c: queryParams.optString('it\'s'),
        ),
      );
      return _i3.SameKeysPage(a: args.a, b: args.b, c: args.c);
    },
  );
}

class SameKeysRouteArgs {
  const SameKeysRouteArgs({this.a, this.b, this.c});

  final String? a;

  final String? b;

  final String? c;

  @override
  String toString() {
    return 'SameKeysRouteArgs{a: $a, b: $b, c: $c}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SameKeysRouteArgs) return false;
    return a == other.a && b == other.b && c == other.c;
  }

  @override
  int get hashCode => a.hashCode ^ b.hashCode ^ c.hashCode;
}

/// generated route for
/// [_i3.SuperPage]
class SuperRoute extends _i9.PageRouteInfo<SuperRouteArgs> {
  SuperRoute({
    _i11.Key? key,
    int inherited = 5,
    required String needed,
    _i12.User? type,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         SuperRoute.name,
         args: SuperRouteArgs(
           key: key,
           inherited: inherited,
           needed: needed,
           type: type,
         ),
         initialChildren: children,
       );

  static const String name = 'SuperRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SuperRouteArgs>();
      return _i3.SuperPage(
        key: args.key,
        inherited: args.inherited,
        needed: args.needed,
        type: args.type,
      );
    },
  );
}

class SuperRouteArgs {
  const SuperRouteArgs({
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
    return 'SuperRouteArgs{key: $key, inherited: $inherited, needed: $needed, type: $type}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SuperRouteArgs) return false;
    return key == other.key &&
        inherited == other.inherited &&
        needed == other.needed &&
        type == other.type;
  }

  @override
  int get hashCode =>
      key.hashCode ^ inherited.hashCode ^ needed.hashCode ^ type.hashCode;
}

/// generated route for
/// [_i1.TabsView]
class TabsView extends _i9.PageRouteInfo<void> {
  const TabsView({List<_i9.PageRouteInfo>? children})
    : super(TabsView.name, initialChildren: children);

  static const String name = 'TabsView';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i1.TabsView();
    },
  );
}

/// generated route for
/// [_i5.TypesPage]
class TypesRoute extends _i9.PageRouteInfo<TypesRouteArgs> {
  TypesRoute({
    required void Function() onTap,
    required _i11.Widget Function(_i6.User, [int?, String?]) build,
    _i13.Future<void> Function({
      required int a,
      required String b,
      _i6.Box<_i6.User>? box,
    })?
    changed,
    _i13.Future<void>? future,
    _i13.StreamController<_i6.User>? stream,
    _i14.Uint8List? bytes,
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
    _i15.Card? card,
    _i11.VoidCallback? callback,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         TypesRoute.name,
         args: TypesRouteArgs(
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
       );

  static const String name = 'TypesRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TypesRouteArgs>();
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

class TypesRouteArgs {
  const TypesRouteArgs({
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

  final _i13.Future<void> Function({
    required int a,
    required String b,
    _i6.Box<_i6.User>? box,
  })?
  changed;

  final _i13.Future<void>? future;

  final _i13.StreamController<_i6.User>? stream;

  final _i14.Uint8List? bytes;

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

  final _i15.Card? card;

  final _i11.VoidCallback? callback;

  @override
  String toString() {
    return 'TypesRouteArgs{onTap: $onTap, build: $build, changed: $changed, future: $future, stream: $stream, bytes: $bytes, anything: $anything, object: $object, onUser: $onUser, maker: $maker, users: $users, pair: $pair, record: $record, single: $single, hidden: $hidden, functions: $functions, records: $records, card: $card, callback: $callback}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TypesRouteArgs) return false;
    return future == other.future &&
        stream == other.stream &&
        bytes == other.bytes &&
        anything == other.anything &&
        object == other.object &&
        onUser == other.onUser &&
        maker == other.maker &&
        users == other.users &&
        pair == other.pair &&
        record == other.record &&
        single == other.single &&
        hidden == other.hidden &&
        const _i10.ListEquality<void>().equals(functions, other.functions) &&
        const _i10.ListEquality<(int, String)>().equals(
          records,
          other.records,
        ) &&
        card == other.card &&
        callback == other.callback;
  }

  @override
  int get hashCode =>
      future.hashCode ^
      stream.hashCode ^
      bytes.hashCode ^
      anything.hashCode ^
      object.hashCode ^
      onUser.hashCode ^
      maker.hashCode ^
      users.hashCode ^
      pair.hashCode ^
      record.hashCode ^
      single.hashCode ^
      hidden.hashCode ^
      const _i10.ListEquality<void>().hash(functions) ^
      const _i10.ListEquality<(int, String)>().hash(records) ^
      card.hashCode ^
      callback.hashCode;
}

/// generated route for
/// [_i2.UnparsablePage]
class UnparsableRoute extends _i9.PageRouteInfo<UnparsableRouteArgs> {
  UnparsableRoute({
    required Object data,
    required num id,
    int? q,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         UnparsableRoute.name,
         args: UnparsableRouteArgs(data: data, id: id, q: q),
         rawPathParams: {'id': id},
         rawQueryParams: {'q': q},
         initialChildren: children,
       );

  static const String name = 'UnparsableRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UnparsableRouteArgs>();
      return _i2.UnparsablePage(args.data, id: args.id, q: args.q);
    },
  );
}

class UnparsableRouteArgs {
  const UnparsableRouteArgs({required this.data, required this.id, this.q});

  final Object data;

  final num id;

  final int? q;

  @override
  String toString() {
    return 'UnparsableRouteArgs{data: $data, id: $id, q: $q}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! UnparsableRouteArgs) return false;
    return data == other.data && id == other.id && q == other.q;
  }

  @override
  int get hashCode => data.hashCode ^ id.hashCode ^ q.hashCode;
}

/// generated route for
/// [_i1.WrappedArgsPage]
class WrappedArgsRoute extends _i9.PageRouteInfo<WrappedArgsRouteArgs> {
  WrappedArgsRoute({
    _i11.Key? key,
    required int id,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         WrappedArgsRoute.name,
         args: WrappedArgsRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'WrappedArgsRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WrappedArgsRouteArgs>();
      return _i9.WrappedRoute(
        child: _i1.WrappedArgsPage(key: args.key, id: args.id),
      );
    },
  );
}

class WrappedArgsRouteArgs {
  const WrappedArgsRouteArgs({this.key, required this.id});

  final _i11.Key? key;

  final int id;

  @override
  String toString() {
    return 'WrappedArgsRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WrappedArgsRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [_i1.WrappedPage]
class WrappedRoute extends _i9.PageRouteInfo<void> {
  const WrappedRoute({List<_i9.PageRouteInfo>? children})
    : super(WrappedRoute.name, initialChildren: children);

  static const String name = 'WrappedRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return _i9.WrappedRoute(child: const _i1.WrappedPage());
    },
  );
}

/// generated route for
/// [_PrivatePage]
class _PrivateRoute extends _i9.PageRouteInfo<void> {
  const _PrivateRoute({List<_i9.PageRouteInfo>? children})
    : super(_PrivateRoute.name, initialChildren: children);

  static const String name = '_PrivateRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _PrivatePage();
    },
  );
}
