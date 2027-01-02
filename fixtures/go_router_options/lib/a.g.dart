// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'a.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$oneRoute, $twoRoute];

RouteBase get $oneRoute => GoRouteData.$route(
  path: '/same/:id',
  hasOverriddenOnExit: false,
  factory: $OneRoute._fromState,
);

mixin $OneRoute on GoRouteData {
  static OneRoute _fromState(GoRouterState state) =>
      OneRoute(int.parse(state.pathParameters['id']!));

  OneRoute get _self => this as OneRoute;

  @override
  String get location => GoRouteData.$location(
    '/same/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $twoRoute => GoRouteData.$route(
  path: '/same/:other',
  hasOverriddenOnExit: false,
  factory: $TwoRoute._fromState,
);

mixin $TwoRoute on GoRouteData {
  static TwoRoute _fromState(GoRouterState state) =>
      TwoRoute(int.parse(state.pathParameters['other']!));

  TwoRoute get _self => this as TwoRoute;

  @override
  String get location => GoRouteData.$location(
    '/same/${Uri.encodeComponent(_self.other.toString())}',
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
