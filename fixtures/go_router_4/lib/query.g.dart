// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$queryRoute];

RouteBase get $queryRoute => GoRouteData.$route(
  path: '/query/:id',
  hasOverriddenOnExit: false,
  factory: $QueryRoute._fromState,
);

mixin $QueryRoute on GoRouteData {
  static QueryRoute _fromState(GoRouterState state) => QueryRoute(
    id: int.parse(state.pathParameters['id']!),
    userName: state.uri.queryParameters['user_name']!,
    price:
        _$convertMapValue(r"it's $5", state.uri.queryParameters, int.parse) ??
        5,
    plainName: state.uri.queryParameters['plain-name'],
    tags:
        state.uri.queryParametersAll['tags[]']?.map((e) => e).toList() ??
        const [],
    maybe: _$convertMapValue(
      'maybe',
      state.uri.queryParameters,
      _$boolConverter,
    ),
    aURLValue: state.uri.queryParameters['a-u-r-l-value'],
  );

  QueryRoute get _self => this as QueryRoute;

  @override
  String get location => GoRouteData.$location(
    '/query/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {
      'user_name': _self.userName,
      if (_self.price != 5) r"it's $5": _self.price.toString(),
      if (_self.plainName != null) 'plain-name': _self.plainName,
      if (!_$iterablesEqual(_self.tags, const []))
        'tags[]': _self.tags.map((e) => e).toList(),
      if (_self.maybe != null) 'maybe': _self.maybe!.toString(),
      if (_self.aURLValue != null) 'a-u-r-l-value': _self.aURLValue,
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

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

bool _$iterablesEqual<T>(Iterable<T>? iterable1, Iterable<T>? iterable2) {
  if (identical(iterable1, iterable2)) return true;
  if (iterable1 == null || iterable2 == null) return false;
  final iterator1 = iterable1.iterator;
  final iterator2 = iterable2.iterator;
  while (true) {
    final hasNext1 = iterator1.moveNext();
    final hasNext2 = iterator2.moveNext();
    if (hasNext1 != hasNext2) return false;
    if (!hasNext1) return true;
    if (iterator1.current != iterator2.current) return false;
  }
}
