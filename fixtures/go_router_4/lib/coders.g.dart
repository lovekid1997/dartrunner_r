// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coders.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$coderRoute];

RouteBase get $coderRoute => GoRouteData.$route(
  path: '/coder/:inPath',
  hasOverriddenOnExit: false,
  factory: $CoderRoute._fromState,
);

mixin $CoderRoute on GoRouteData {
  static CoderRoute _fromState(GoRouterState state) => CoderRoute(
    inPath: decodeInt(state.pathParameters['inPath']!),
    number: decodeInt(state.uri.queryParameters['n']!),
    orNull: (state.uri.queryParameters['or-null'] == null
        ? null
        : decodeInt(state.uri.queryParameters['or-null']!)),
    withDefault:
        (state.uri.queryParameters['with-default'] == null
            ? null
            : decodeInt(state.uri.queryParameters['with-default']!)) ??
        3,
    point: Point.decode(state.uri.queryParameters['point']!),
    center:
        (state.uri.queryParameters['center'] == null
            ? null
            : Point.decode(state.uri.queryParameters['center']!)) ??
        const Point(0),
    maybe: (state.uri.queryParameters['maybe'] == null
        ? null
        : Point.decode(state.uri.queryParameters['maybe']!)),
  );

  CoderRoute get _self => this as CoderRoute;

  @override
  String get location => GoRouteData.$location(
    '/coder/${Uri.encodeComponent(encodeInt(_self.inPath))}',
    queryParams: {
      'n': encodeInt(_self.number),
      if (_self.orNull != null)
        'or-null': _self.orNull != null ? encodeInt(_self.orNull!) : null,
      if (isOther(_self.withDefault, 3))
        'with-default': encodeInt(_self.withDefault),
      'point': Point.encode(_self.point),
      if (Point.isOther(_self.center, const Point(0)))
        'center': Point.encode(_self.center),
      if (_self.maybe != null)
        'maybe': _self.maybe != null ? Point.encode(_self.maybe!) : null,
    },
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
