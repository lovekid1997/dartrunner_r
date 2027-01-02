// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paths.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$slashRoute];

RouteBase get $slashRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $SlashRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'trailing/',
      hasOverriddenOnExit: false,
      factory: $TrailingRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'child',
          hasOverriddenOnExit: false,
          factory: $ChildRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: ':id(\\d+)/:name([a-z]{2,3}(x)?)',
      hasOverriddenOnExit: false,
      factory: $PatternRoute._fromState,
    ),
    GoRouteData.$route(
      path: ':code(a\\)b)/x:more(.*)',
      hasOverriddenOnExit: false,
      factory: $EscapedRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'odd',
      name: "the 'odd' one",
      hasOverriddenOnExit: false,
      factory: $OddRoute._fromState,
    ),
  ],
);

mixin $SlashRoute on GoRouteData {
  static SlashRoute _fromState(GoRouterState state) => const SlashRoute();

  @override
  String get location => GoRouteData.$location('/');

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

mixin $TrailingRoute on GoRouteData {
  static TrailingRoute _fromState(GoRouterState state) => const TrailingRoute();

  @override
  String get location => GoRouteData.$location('/trailing/');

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

mixin $ChildRoute on GoRouteData {
  static ChildRoute _fromState(GoRouterState state) => const ChildRoute();

  @override
  String get location => GoRouteData.$location('/trailing/child');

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

mixin $PatternRoute on GoRouteData {
  static PatternRoute _fromState(GoRouterState state) => PatternRoute(
    int.parse(state.pathParameters['id']!),
    state.pathParameters['name']!,
  );

  PatternRoute get _self => this as PatternRoute;

  @override
  String get location => GoRouteData.$location(
    '/${Uri.encodeComponent(_self.id.toString())}/${Uri.encodeComponent(_self.name)}',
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

mixin $EscapedRoute on GoRouteData {
  static EscapedRoute _fromState(GoRouterState state) => EscapedRoute(
    code: state.pathParameters['code']!,
    more: state.pathParameters['more']!,
  );

  EscapedRoute get _self => this as EscapedRoute;

  @override
  String get location => GoRouteData.$location(
    '/${Uri.encodeComponent(_self.code)}/x${Uri.encodeComponent(_self.more)}',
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

mixin $OddRoute on GoRouteData {
  static OddRoute _fromState(GoRouterState state) => const OddRoute();

  @override
  String get location => GoRouteData.$location('/odd');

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
