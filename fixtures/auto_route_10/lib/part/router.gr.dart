// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [PartPage]
class PartRoute extends PageRouteInfo<PartRouteArgs> {
  PartRoute({
    Key? key,
    List<User> users = const [],
    Mode mode = Mode.dark,
    User user = const User('x'),
    List<PageRouteInfo>? children,
  }) : super(
         PartRoute.name,
         args: PartRouteArgs(key: key, users: users, mode: mode, user: user),
         initialChildren: children,
       );

  static const String name = 'PartRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PartRouteArgs>(
        orElse: () => const PartRouteArgs(),
      );
      return PartPage(
        key: args.key,
        users: args.users,
        mode: args.mode,
        user: args.user,
      );
    },
  );
}

class PartRouteArgs {
  const PartRouteArgs({
    this.key,
    this.users = const [],
    this.mode = Mode.dark,
    this.user = const User('x'),
  });

  final Key? key;

  final List<User> users;

  final Mode mode;

  final User user;

  @override
  String toString() {
    return 'PartRouteArgs{key: $key, users: $users, mode: $mode, user: $user}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PartRouteArgs) return false;
    return key == other.key &&
        const ListEquality<User>().equals(users, other.users) &&
        mode == other.mode &&
        user == other.user;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const ListEquality<User>().hash(users) ^
      mode.hashCode ^
      user.hashCode;
}
