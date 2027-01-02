// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file
// ignore_for_file: public_member_api_docs
// ignore_for_file: unused_import

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i2;
import 'package:auto_route_options_fixtures/pages/pages.dart' as _i1;
import 'package:flutter/widgets.dart' as _i3;

/// generated route for
/// [_i1.FirstPage]
class FirstRoute extends _i2.PageRouteInfo<FirstRouteArgs> {
  FirstRoute({
    _i3.Key? key,
    required void Function(String)? onPressedWithALongName,
    required String anotherQuiteLongName,
    void Function({
      int? a,
      int b,
      String? c,
      String d,
    })? mixed,
    List<_i2.PageRouteInfo>? children,
  }) : super(
          FirstRoute.name,
          args: FirstRouteArgs(
            key: key,
            onPressedWithALongName: onPressedWithALongName,
            anotherQuiteLongName: anotherQuiteLongName,
            mixed: mixed,
          ),
          initialChildren: children,
        );

  static const String name = 'FirstRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FirstRouteArgs>();
      return _i1.FirstPage(
        key: args.key,
        onPressedWithALongName: args.onPressedWithALongName,
        anotherQuiteLongName: args.anotherQuiteLongName,
        mixed: args.mixed,
      );
    },
  );
}

class FirstRouteArgs {
  const FirstRouteArgs({
    this.key,
    required this.onPressedWithALongName,
    required this.anotherQuiteLongName,
    this.mixed,
  });

  final _i3.Key? key;

  final void Function(String)? onPressedWithALongName;

  final String anotherQuiteLongName;

  final void Function({
    int? a,
    int b,
    String? c,
    String d,
  })? mixed;

  @override
  String toString() {
    return 'FirstRouteArgs{key: $key, onPressedWithALongName: $onPressedWithALongName, anotherQuiteLongName: $anotherQuiteLongName, mixed: $mixed}';
  }
}

/// generated route for
/// [_i1.SecondPage]
class SecondRoute extends _i2.PageRouteInfo<SecondRouteArgs> {
  SecondRoute({
    _i3.Key? key,
    List<_i3.Widget> children0 = const [],
    Set<String> names = const {'a'},
    int? snakecase,
    void Function()? onTap,
    List<_i2.PageRouteInfo>? children,
  }) : super(
          SecondRoute.name,
          args: SecondRouteArgs(
            key: key,
            children: children,
            names: names,
            snakecase: snakecase,
            onTap: onTap,
          ),
          initialChildren: children,
        );

  static const String name = 'SecondRoute';

  static _i2.PageInfo page = _i2.PageInfo(
    name,
    builder: (data) {
      final args =
          data.argsAs<SecondRouteArgs>(orElse: () => const SecondRouteArgs());
      return _i1.SecondPage(
        key: args.key,
        children: args.children,
        names: args.names,
        snakecase: args.snakecase,
        onTap: args.onTap,
      );
    },
  );
}

class SecondRouteArgs {
  const SecondRouteArgs({
    this.key,
    this.children0 = const [],
    this.names = const {'a'},
    this.snakecase,
    this.onTap,
  });

  final _i3.Key? key;

  final List<_i3.Widget> children;

  final Set<String> names;

  final int? snakecase;

  final void Function()? onTap;

  @override
  String toString() {
    return 'SecondRouteArgs{key: $key, children: $children, names: $names, snakecase: $snakecase, onTap: $onTap}';
  }
}
