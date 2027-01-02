// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i2;
import 'package:auto_route_primary_fixtures/pages.dart' as _i1;
import 'package:collection/collection.dart' as _i4;
import 'package:flutter/widgets.dart' as _i3;

/// generated route for
/// [_i1.DetailsPage]
class DetailsRoute extends _i2.PageRouteInfo<DetailsRouteArgs> {
  DetailsRoute({
    _i3.Key? key,
    required int id,
    String? q,
    _i1.Filter? filter,
    List<int> numbers = const [],
    List<_i2.PageRouteInfo>? children,
  }) : super(
         DetailsRoute.name,
         args: DetailsRouteArgs(
           key: key,
           id: id,
           q: q,
           filter: filter,
           numbers: numbers,
         ),
         rawPathParams: {'id': id},
         rawQueryParams: {'q': q},
         initialChildren: children,
       );

  static const String name = 'DetailsRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<DetailsRouteArgs>(
        orElse: () => DetailsRouteArgs(
          id: pathParams.getInt('id'),
          q: queryParams.optString('q'),
        ),
      );
      return _i1.DetailsPage(
        key: args.key,
        id: args.id,
        q: args.q,
        filter: args.filter,
        numbers: args.numbers,
      );
    },
  );
}

class DetailsRouteArgs {
  const DetailsRouteArgs({
    this.key,
    required this.id,
    this.q,
    this.filter,
    this.numbers = const [],
  });

  final _i3.Key? key;

  final int id;

  final String? q;

  final _i1.Filter? filter;

  final List<int> numbers;

  @override
  String toString() {
    return 'DetailsRouteArgs{key: $key, id: $id, q: $q, filter: $filter, numbers: $numbers}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailsRouteArgs) return false;
    return key == other.key &&
        id == other.id &&
        q == other.q &&
        filter == other.filter &&
        const _i4.ListEquality<int>().equals(numbers, other.numbers);
  }

  @override
  int get hashCode =>
      key.hashCode ^
      id.hashCode ^
      q.hashCode ^
      filter.hashCode ^
      const _i4.ListEquality<int>().hash(numbers);
}

/// generated route for
/// [_i1.KeyPage]
class KeyRoute extends _i2.PageRouteInfo<void> {
  const KeyRoute({List<_i2.PageRouteInfo>? children})
    : super(KeyRoute.name, initialChildren: children);

  static const String name = 'KeyRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      return const _i1.KeyPage();
    },
  );
}

/// generated route for
/// [_i1.PositionalPage]
class PositionalRoute extends _i2.PageRouteInfo<PositionalRouteArgs> {
  PositionalRoute({
    required int a,
    required String b = 'x',
    List<_i2.PageRouteInfo>? children,
  }) : super(
         PositionalRoute.name,
         args: PositionalRouteArgs(a: a, b: b),
         initialChildren: children,
       );

  static const String name = 'PositionalRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PositionalRouteArgs>();
      return _i1.PositionalPage(args.a, args.b);
    },
  );
}

class PositionalRouteArgs {
  const PositionalRouteArgs({required this.a, required this.b = 'x'});

  final int a;

  final String b;

  @override
  String toString() {
    return 'PositionalRouteArgs{a: $a, b: $b}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PositionalRouteArgs) return false;
    return a == other.a && b == other.b;
  }

  @override
  int get hashCode => a.hashCode ^ b.hashCode;
}

/// generated route for
/// [_i1.PrivatePage]
class PrivateRoute extends _i2.PageRouteInfo<PrivateRouteArgs> {
  PrivateRoute({
    _i3.Key? key,
    int? hidden,
    required String needed,
    void Function()? callback,
    List<_i2.PageRouteInfo>? children,
  }) : super(
         PrivateRoute.name,
         args: PrivateRouteArgs(
           key: key,
           hidden: hidden,
           needed: needed,
           callback: callback,
         ),
         initialChildren: children,
       );

  static const String name = 'PrivateRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PrivateRouteArgs>();
      return _i1.PrivatePage(
        key: args.key,
        hidden: args.hidden,
        needed: args.needed,
        callback: args.callback,
      );
    },
  );
}

class PrivateRouteArgs {
  const PrivateRouteArgs({
    this.key,
    this.hidden,
    required this.needed,
    this.callback,
  });

  final _i3.Key? key;

  final int? hidden;

  final String needed;

  final void Function()? callback;

  @override
  String toString() {
    return 'PrivateRouteArgs{key: $key, hidden: $hidden, needed: $needed, callback: $callback}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PrivateRouteArgs) return false;
    return key == other.key && hidden == other.hidden && needed == other.needed;
  }

  @override
  int get hashCode => key.hashCode ^ hidden.hashCode ^ needed.hashCode;
}
