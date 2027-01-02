// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i3;
import 'package:auto_route_10_fixtures/deferred/eager.dart' as _i1;
import 'package:auto_route_10_fixtures/deferred/pages.dart' deferred as _i2;
import 'package:auto_route_10_fixtures/models/models.dart' as _i5;
import 'package:flutter/widgets.dart' as _i4;

/// generated route for
/// [_i1.EagerPage]
class EagerRoute extends _i3.PageRouteInfo<void> {
  const EagerRoute({List<_i3.PageRouteInfo>? children})
    : super(EagerRoute.name, initialChildren: children);

  static const String name = 'EagerRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.EagerPage();
    },
  );
}

/// generated route for
/// [_i2.LazyArgsPage]
class LazyArgsRoute extends _i3.PageRouteInfo<LazyArgsRouteArgs> {
  LazyArgsRoute({
    _i4.Key? key,
    required _i5.User user,
    List<_i3.PageRouteInfo>? children,
  }) : super(
         LazyArgsRoute.name,
         args: LazyArgsRouteArgs(key: key, user: user),
         initialChildren: children,
       );

  static const String name = 'LazyArgsRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LazyArgsRouteArgs>();
      return _i3.DeferredWidget(
        _i2.loadLibrary,
        () => _i2.LazyArgsPage(key: args.key, user: args.user),
      );
    },
  );
}

class LazyArgsRouteArgs {
  const LazyArgsRouteArgs({this.key, required this.user});

  final _i4.Key? key;

  final _i5.User user;

  @override
  String toString() {
    return 'LazyArgsRouteArgs{key: $key, user: $user}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LazyArgsRouteArgs) return false;
    return key == other.key && user == other.user;
  }

  @override
  int get hashCode => key.hashCode ^ user.hashCode;
}

/// generated route for
/// [_i2.LazyPage]
class LazyRoute extends _i3.PageRouteInfo<void> {
  const LazyRoute({List<_i3.PageRouteInfo>? children})
    : super(LazyRoute.name, initialChildren: children);

  static const String name = 'LazyRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return _i3.DeferredWidget(
        _i2.loadLibrary,
        () => _i3.WrappedRoute(child: _i2.LazyPage()),
      );
    },
  );
}

/// generated route for
/// [_i1.UndecidedPage]
class UndecidedRoute extends _i3.PageRouteInfo<UndecidedRouteArgs> {
  UndecidedRoute({_i4.Key? key, int? a, List<_i3.PageRouteInfo>? children})
    : super(
        UndecidedRoute.name,
        args: UndecidedRouteArgs(key: key, a: a),
        initialChildren: children,
      );

  static const String name = 'UndecidedRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UndecidedRouteArgs>(
        orElse: () => const UndecidedRouteArgs(),
      );
      return _i3.DeferredWidget(
        _i1.loadLibrary,
        () => _i1.UndecidedPage(key: args.key, a: args.a),
      );
    },
  );
}

class UndecidedRouteArgs {
  const UndecidedRouteArgs({this.key, this.a});

  final _i4.Key? key;

  final int? a;

  @override
  String toString() {
    return 'UndecidedRouteArgs{key: $key, a: $a}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! UndecidedRouteArgs) return false;
    return key == other.key && a == other.a;
  }

  @override
  int get hashCode => key.hashCode ^ a.hashCode;
}
