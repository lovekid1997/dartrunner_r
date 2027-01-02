import 'package:go_router/go_router.dart';

part 'primary.g.dart';

String encode(String value) => value;
String decode(String value) => value;
int readInt(String value) => int.parse(value);
String? writeInt(int value) => '$value';

enum Color { red, darkBlue }

@TypedGoRoute<HomeRoute>(path: '/start', routes: [
  TypedGoRoute<UserRoute>(path: 'user/:id'),
  TypedGoRoute<HiddenRoute>(path: 'hidden/:id'),
  TypedShellRoute<Shell>(routes: [TypedRelativeGoRoute<ColorRoute>(path: ':color')]),
])
class const HomeRoute() extends GoRouteData with $HomeRoute;

class const UserRoute(
  final int id, {
  final Color color = Color.darkBlue,
  @CustomParameterCodec(encode: encode, decode: decode) final String? text,
  @TypedQueryParameter<int>(name: 'page', encoder: writeInt, decoder: readInt)
  final int pageNumber = 1,
  final Object? $extra,
}) extends GoRouteData with $UserRoute;

/// Private fields with public names of the parameters.
class HiddenRoute extends GoRouteData with $HiddenRoute {
  const HiddenRoute({required this.id, this.names = const []});

  final BigInt id;
  final List<String> names;
}

class Shell() extends ShellRouteData {
  static const $restorationScopeId = 'shell';
}

class ColorRoute({required final Color color}) extends RelativeGoRouteData with $ColorRoute {
  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) async => true;
}
