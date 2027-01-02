// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edges.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $edgeRoute,
  $_PrivateRoute,
  $lowerRoute,
  $functionRoute,
  $recordRoute,
];

RouteBase get $edgeRoute => GoRouteData.$route(
  path: '/edge/:userId/:level',
  hasOverriddenOnExit: false,
  factory: $EdgeRoute._fromState,
);

mixin $EdgeRoute on GoRouteData {
  static EdgeRoute _fromState(GoRouterState state) => EdgeRoute(
    userId: int.parse(state.pathParameters['userId']!),
    level: _$LevelEnumMap._$fromName(state.pathParameters['level']!)!,
    names:
        state.uri.queryParametersAll['names']?.map((e) => e).toList() ??
        const <String>['a', "b'c", r'$d'],
    ids:
        state.uri.queryParametersAll['ids']
            ?.map(int.parse)
            .cast<int>()
            .toList() ??
        const [],
    view:
        state.uri.queryParametersAll['view']
            ?.map(int.parse)
            .cast<int>()
            .toList() ??
        const [],
    queue: state.uri.queryParametersAll['queue']
        ?.map(_$LevelEnumMap._$fromName)
        .cast<Level>(),
    maybe: int.tryParse(state.uri.queryParameters['maybe'] ?? '') as Maybe?,
    wrapped:
        _$LevelEnumMap._$fromName(state.uri.queryParameters['wrapped'])
            as Wrapped? ??
        const Wrapped(Level.veryHigh),
    wrappedList: state.uri.queryParametersAll['wrapped-list']
        ?.map((e) => e)
        .toList(),
    ratio:
        _$convertMapValue('ratio', state.uri.queryParameters, double.parse) ??
        double.infinity,
    limit:
        _$convertMapValue('limit', state.uri.queryParameters, int.parse) ??
        1 << 3,
    first:
        _$convertMapValue(
          'first',
          state.uri.queryParameters,
          _$LevelEnumMap._$fromName,
        ) ??
        Level.first,
    when: _$convertMapValue(
      'when',
      state.uri.queryParameters,
      DateTime.tryParse,
    ),
    text:
        state.uri.queryParameters['text'] ??
        'a'
            'b',
  );

  EdgeRoute get _self => this as EdgeRoute;

  @override
  String get location => GoRouteData.$location(
    '/edge/${Uri.encodeComponent(_self.userId.toString())}/${Uri.encodeComponent(_$LevelEnumMap[_self.level]!)}',
    queryParams: {
      if (!_$iterablesEqual(_self.names, const <String>['a', "b'c", r'$d']))
        'names': _self.names.map((e) => e).toList(),
      'ids': _self.ids.map((e) => e.toString()).toList(),
      'view': _self.view.map((e) => e.toString()).toList(),
      'queue': _self.queue.map((e) => _$LevelEnumMap[e]).toList(),
      if (_self.maybe != null) 'maybe': _self.maybe!.toString(),
      if (_self.wrapped != const Wrapped(Level.veryHigh))
        'wrapped': _$LevelEnumMap[_self.wrapped as Level]!,
      if (_self.wrappedList != null)
        'wrapped-list': _self.wrappedList
            ?.map((e) => _$LevelEnumMap[e as Level]!)
            .toList(),
      if (_self.ratio != double.infinity) 'ratio': _self.ratio.toString(),
      if (_self.limit != 1 << 3) 'limit': _self.limit.toString(),
      if (_self.first != Level.first) 'first': _$LevelEnumMap[_self.first],
      if (_self.when != null) 'when': _self.when!.toString(),
      if (_self.text !=
          'a'
              'b')
        'text': _self.text,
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

const _$LevelEnumMap = {Level.low: 'low', Level.veryHigh: 'very-high'};

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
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

RouteBase get $_PrivateRoute => GoRouteData.$route(
  path: '/private',
  hasOverriddenOnExit: false,
  factory: $_PrivateRoute._fromState,
);

mixin $_PrivateRoute on GoRouteData {
  static _PrivateRoute _fromState(GoRouterState state) => const _PrivateRoute();

  @override
  String get location => GoRouteData.$location('/private');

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

RouteBase get $lowerRoute => GoRouteData.$route(
  path: '/lower',
  hasOverriddenOnExit: false,
  factory: $lowerRoute._fromState,
);

mixin $lowerRoute on GoRouteData {
  static lowerRoute _fromState(GoRouterState state) =>
      lowerRoute(state.uri.queryParameters['a-b1-cd']);

  lowerRoute get _self => this as lowerRoute;

  @override
  String get location => GoRouteData.$location(
    '/lower',
    queryParams: {if (_self.aB1Cd != null) 'a-b1-cd': _self.aB1Cd},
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

RouteBase get $functionRoute => GoRouteData.$route(
  path: '/function',
  hasOverriddenOnExit: false,
  factory: $FunctionRoute._fromState,
);

mixin $FunctionRoute on GoRouteData {
  static FunctionRoute _fromState(GoRouterState state) =>
      FunctionRoute($extra: state.extra as void Function(int)?);

  FunctionRoute get _self => this as FunctionRoute;

  @override
  String get location => GoRouteData.$location('/function');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $recordRoute => GoRouteData.$route(
  path: '/record/:x1Y2',
  hasOverriddenOnExit: false,
  factory: $RecordRoute._fromState,
);

mixin $RecordRoute on GoRouteData {
  static RecordRoute _fromState(GoRouterState state) => RecordRoute(
    Uri.parse(state.pathParameters['x1Y2']!),
    state.extra as (int, {int? id, List<List<String>> names}),
  );

  RecordRoute get _self => this as RecordRoute;

  @override
  String get location => GoRouteData.$location(
    '/record/${Uri.encodeComponent(_self.x1Y2.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}
