class BuildContext {
  void go(String location, {Object? extra}) {}
  Future<T?> push<T>(String location, {Object? extra}) async => null;
  void pushReplacement(String location, {Object? extra}) {}
  void replace(String location, {Object? extra}) {}
}

class NavigatorState {}

class NavigatorObserver {}

class GlobalKey<T> {}

class GoRouterState {
  Uri get uri => Uri();
  Map<String, String> get pathParameters => const {};
  Object? get extra => null;
}

abstract class RouteBase {}

class StatefulShellBranch {}

abstract class RouteData {
  const RouteData();
}

abstract class GoRouteData extends RouteData {
  const GoRouteData();

  static String $location(String path, {Map<String, dynamic>? queryParams}) => path;

  static RouteBase $route<T extends GoRouteData>({
    required String path,
    String? name,
    bool caseSensitive = true,
    bool hasOverriddenOnExit = true,
    required T Function(GoRouterState) factory,
    GlobalKey<NavigatorState>? parentNavigatorKey,
    List<RouteBase> routes = const [],
  }) => throw UnimplementedError();

  String get location => throw UnimplementedError();
  void go(BuildContext context) {}
  Future<T?> push<T>(BuildContext context) async => null;
  void pushReplacement(BuildContext context) {}
  void replace(BuildContext context) {}
  Future<bool> onExit(BuildContext context, GoRouterState state) async => true;
}

abstract class RelativeGoRouteData extends RouteData {
  const RelativeGoRouteData();

  static String $location(String path, {Map<String, dynamic>? queryParams}) => path;

  static RouteBase $route<T extends RelativeGoRouteData>({
    required String path,
    bool caseSensitive = true,
    bool hasOverriddenOnExit = true,
    required T Function(GoRouterState) factory,
    GlobalKey<NavigatorState>? parentNavigatorKey,
    List<RouteBase> routes = const [],
  }) => throw UnimplementedError();

  String get subLocation => throw UnimplementedError();
  String get relativeLocation => throw UnimplementedError();
  void goRelative(BuildContext context) {}
  Future<T?> pushRelative<T>(BuildContext context) async => null;
  void pushReplacementRelative(BuildContext context) {}
  void replaceRelative(BuildContext context) {}
  Future<bool> onExit(BuildContext context, GoRouterState state) async => true;
}

abstract class ShellRouteData extends RouteData {
  const ShellRouteData();

  static RouteBase $route<T extends ShellRouteData>({
    required T Function(GoRouterState) factory,
    GlobalKey<NavigatorState>? navigatorKey,
    GlobalKey<NavigatorState>? parentNavigatorKey,
    List<RouteBase> routes = const [],
    List<NavigatorObserver>? observers,
    String? restorationScopeId,
  }) => throw UnimplementedError();
}

abstract class StatefulShellRouteData extends RouteData {
  const StatefulShellRouteData();

  static RouteBase $route<T extends StatefulShellRouteData>({
    required T Function(GoRouterState) factory,
    required List<StatefulShellBranch> branches,
    GlobalKey<NavigatorState>? parentNavigatorKey,
    Object? navigatorContainerBuilder,
    String? restorationScopeId,
  }) => throw UnimplementedError();
}

abstract class StatefulShellBranchData {
  const StatefulShellBranchData();

  static StatefulShellBranch $branch<T extends StatefulShellBranchData>({
    GlobalKey<NavigatorState>? navigatorKey,
    List<RouteBase> routes = const [],
    List<NavigatorObserver>? observers,
    String? initialLocation,
    String? restorationScopeId,
    bool preload = false,
  }) => throw UnimplementedError();
}

class TypedRoute<T extends RouteData> {
  const TypedRoute();
}

class TypedGoRoute<T extends GoRouteData> extends TypedRoute<T> {
  const TypedGoRoute({
    required this.path,
    this.name,
    this.routes = const <TypedRoute<RouteData>>[],
    this.caseSensitive = true,
  });

  final String path;
  final String? name;
  final List<TypedRoute<RouteData>> routes;
  final bool caseSensitive;
}

class TypedRelativeGoRoute<T extends RelativeGoRouteData> extends TypedRoute<T> {
  const TypedRelativeGoRoute({
    required this.path,
    this.routes = const <TypedRoute<RouteData>>[],
    this.caseSensitive = true,
  });

  final String path;
  final List<TypedRoute<RouteData>> routes;
  final bool caseSensitive;
}

class TypedShellRoute<T extends ShellRouteData> extends TypedRoute<T> {
  const TypedShellRoute({this.routes = const <TypedRoute<RouteData>>[]});

  final List<TypedRoute<RouteData>> routes;
}

class TypedStatefulShellRoute<T extends StatefulShellRouteData> extends TypedRoute<T> {
  const TypedStatefulShellRoute({
    this.branches = const <TypedStatefulShellBranch<StatefulShellBranchData>>[],
  });

  final List<TypedStatefulShellBranch<StatefulShellBranchData>> branches;
}

class TypedStatefulShellBranch<T extends StatefulShellBranchData> {
  const TypedStatefulShellBranch({this.routes = const <TypedRoute<RouteData>>[]});

  final List<TypedRoute<RouteData>> routes;
}

class TypedQueryParameter<T> {
  const TypedQueryParameter({this.name, this.encoder, this.decoder, this.compare});

  final String? name;
  final String? Function(T)? encoder;
  final T Function(String)? decoder;
  final bool Function(T, T)? compare;
}
