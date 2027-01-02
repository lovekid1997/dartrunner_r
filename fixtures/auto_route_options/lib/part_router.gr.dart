// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file
// ignore_for_file: public_member_api_docs
// ignore_for_file: unused_import

part of 'part_router.dart';

/// generated route for
/// [FirstPage]
class FirstRoute extends PageRouteInfo<FirstRouteArgs> {
  FirstRoute({
    Key? key,
    required void Function(String)? onPressedWithALongName,
    required String anotherQuiteLongName,
    void Function({
      int? a,
      int b,
      String? c,
      String d,
    })? mixed,
    List<PageRouteInfo>? children,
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

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FirstRouteArgs>();
      return FirstPage(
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

  final Key? key;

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
/// [SecondPage]
class SecondRoute extends PageRouteInfo<SecondRouteArgs> {
  SecondRoute({
    Key? key,
    List<Widget> children0 = const [],
    Set<String> names = const {'a'},
    int? snakecase,
    void Function()? onTap,
    List<PageRouteInfo>? children,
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

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args =
          data.argsAs<SecondRouteArgs>(orElse: () => const SecondRouteArgs());
      return SecondPage(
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

  final Key? key;

  final List<Widget> children;

  final Set<String> names;

  final int? snakecase;

  final void Function()? onTap;

  @override
  String toString() {
    return 'SecondRouteArgs{key: $key, children: $children, names: $names, snakecase: $snakecase, onTap: $onTap}';
  }
}
