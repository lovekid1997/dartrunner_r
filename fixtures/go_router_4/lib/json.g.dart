// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'json.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$jsonRoute];

RouteBase get $jsonRoute => GoRouteData.$route(
  path: '/json/:inPath',
  hasOverriddenOnExit: false,
  factory: $JsonRoute._fromState,
);

mixin $JsonRoute on GoRouteData {
  static JsonRoute _fromState(GoRouterState state) => JsonRoute(
    inPath: (String json0) {
      return Plain.fromJson(jsonDecode(json0) as Map<String, dynamic>);
    }(state.pathParameters['inPath']!),
    plain: (String json0) {
      return Plain.fromJson(jsonDecode(json0) as Map<String, dynamic>);
    }(state.uri.queryParameters['plain']!),
    orNull: _$convertMapValue('or-null', state.uri.queryParameters, (
      String json0,
    ) {
      return Plain.fromJson(jsonDecode(json0) as Map<String, dynamic>);
    }),
    mixed: (String json0) {
      return Mixed.fromJson(jsonDecode(json0) as Map<String, dynamic>);
    }(state.uri.queryParameters['mixed']!),
    declared: (String json0) {
      return Declared.fromJson(jsonDecode(json0) as Map<String, dynamic>);
    }(state.uri.queryParameters['declared']!),
    box: (String json0) {
      return Box.fromJson(jsonDecode(json0) as Map<String, dynamic>, (
        Object? json1,
      ) {
        return Plain.fromJson(json1 as Map<String, dynamic>);
      });
    }(state.uri.queryParameters['box']!),
    deep: _$convertMapValue('deep', state.uri.queryParameters, (String json0) {
      return Box.fromJson(jsonDecode(json0) as Map<String, dynamic>, (
        Object? json1,
      ) {
        return Box.fromJson(json1 as Map<String, dynamic>, (Object? json2) {
          return Plain.fromJson(json2 as Map<String, dynamic>);
        });
      });
    }),
    list:
        state.uri.queryParametersAll['list']
            ?.map((String json0) {
              return Plain.fromJson(jsonDecode(json0) as Map<String, dynamic>);
            })
            .cast<Plain>()
            .toList() ??
        const [],
    boxes: state.uri.queryParametersAll['boxes']
        ?.map((String json0) {
          return Box.fromJson(jsonDecode(json0) as Map<String, dynamic>, (
            Object? json1,
          ) {
            return Plain.fromJson(json1 as Map<String, dynamic>);
          });
        })
        .cast<Box<Plain?>>()
        .toSet(),
  );

  JsonRoute get _self => this as JsonRoute;

  @override
  String get location => GoRouteData.$location(
    '/json/${Uri.encodeComponent(jsonEncode(_self.inPath.toJson()))}',
    queryParams: {
      'plain': jsonEncode(_self.plain.toJson()),
      if (_self.orNull != null) 'or-null': jsonEncode(_self.orNull!.toJson()),
      'mixed': jsonEncode(_self.mixed.toJson()),
      'declared': jsonEncode(_self.declared.toJson()),
      'box': jsonEncode(_self.box.toJson()),
      if (_self.deep != null) 'deep': jsonEncode(_self.deep!.toJson()),
      'list': _self.list.map((e) => jsonEncode(e.toJson())).toList(),
      if (_self.boxes != null)
        'boxes': _self.boxes?.map((e) => jsonEncode(e.toJson())).toList(),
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}
