// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joins.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$baseRoute];

RouteBase get $baseRoute => GoRouteData.$route(
  path: '/base',
  hasOverriddenOnExit: false,
  factory: $BaseRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: '/absolute',
      hasOverriddenOnExit: false,
      factory: $AbsoluteRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'below/',
          hasOverriddenOnExit: false,
          factory: $BelowRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: 'item:id/more',
      hasOverriddenOnExit: false,
      factory: $SchemeRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: '/after',
          hasOverriddenOnExit: false,
          factory: $AfterRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/:id((?:abc)+)/end',
      hasOverriddenOnExit: false,
      factory: $GroupRoute._fromState,
    ),
    GoRouteData.$route(
      path: '',
      hasOverriddenOnExit: false,
      factory: $EmptyRoute._fromState,
    ),
  ],
);

mixin $BaseRoute on GoRouteData {
  static BaseRoute _fromState(GoRouterState state) => const BaseRoute();

  @override
  String get location => GoRouteData.$location('/base');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AbsoluteRoute on GoRouteData {
  static AbsoluteRoute _fromState(GoRouterState state) => const AbsoluteRoute();

  @override
  String get location => GoRouteData.$location('/base/absolute');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $BelowRoute on GoRouteData {
  static BelowRoute _fromState(GoRouterState state) => const BelowRoute();

  @override
  String get location => GoRouteData.$location('/base/absolute/below/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SchemeRoute on GoRouteData {
  static SchemeRoute _fromState(GoRouterState state) =>
      SchemeRoute(int.parse(state.pathParameters['id']!));

  SchemeRoute get _self => this as SchemeRoute;

  @override
  String get location => GoRouteData.$location(
    '/base/item${Uri.encodeComponent(_self.id.toString())}/more',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $AfterRoute on GoRouteData {
  static AfterRoute _fromState(GoRouterState state) =>
      AfterRoute(int.parse(state.pathParameters['id']!));

  AfterRoute get _self => this as AfterRoute;

  @override
  String get location => GoRouteData.$location(
    '/base/item${Uri.encodeComponent(_self.id.toString())}/more/after',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $GroupRoute on GoRouteData {
  static GroupRoute _fromState(GoRouterState state) => GroupRoute(
    id: state.pathParameters['id']!,
    abc: state.uri.queryParameters['abc']!,
  );

  GroupRoute get _self => this as GroupRoute;

  @override
  String get location => GoRouteData.$location(
    '/base/${Uri.encodeComponent(_self.id)}/end',
    queryParams: {'abc': _self.abc},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $EmptyRoute on GoRouteData {
  static EmptyRoute _fromState(GoRouterState state) => const EmptyRoute();

  @override
  String get location => GoRouteData.$location('/base');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
