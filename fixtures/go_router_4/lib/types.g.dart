// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'types.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$typesRoute];

RouteBase get $typesRoute => GoRouteData.$route(
  path: '/types',
  hasOverriddenOnExit: false,
  factory: $TypesRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'bigint/:inPath',
      hasOverriddenOnExit: false,
      factory: $BigIntRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-bigint/:first/:second',
      hasOverriddenOnExit: false,
      factory: $BigIntOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'bool/:inPath',
      hasOverriddenOnExit: false,
      factory: $BoolRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-bool/:first/:second',
      hasOverriddenOnExit: false,
      factory: $BoolOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'datetime/:inPath',
      hasOverriddenOnExit: false,
      factory: $DateTimeRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-datetime/:first/:second',
      hasOverriddenOnExit: false,
      factory: $DateTimeOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'double/:inPath',
      hasOverriddenOnExit: false,
      factory: $DoubleRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-double/:first/:second',
      hasOverriddenOnExit: false,
      factory: $DoubleOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'enum/:inPath',
      hasOverriddenOnExit: false,
      factory: $EnumRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-enum/:first/:second',
      hasOverriddenOnExit: false,
      factory: $EnumOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'int/:inPath',
      hasOverriddenOnExit: false,
      factory: $IntRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-int/:first/:second',
      hasOverriddenOnExit: false,
      factory: $IntOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'num/:inPath',
      hasOverriddenOnExit: false,
      factory: $NumRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-num/:first/:second',
      hasOverriddenOnExit: false,
      factory: $NumOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'string/:inPath',
      hasOverriddenOnExit: false,
      factory: $StringRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-string/:first/:second',
      hasOverriddenOnExit: false,
      factory: $StringOptional._fromState,
    ),
    GoRouteData.$route(
      path: 'uri/:inPath',
      hasOverriddenOnExit: false,
      factory: $UriRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'optional-uri/:first/:second',
      hasOverriddenOnExit: false,
      factory: $UriOptional._fromState,
    ),
  ],
);

mixin $TypesRoute on GoRouteData {
  static TypesRoute _fromState(GoRouterState state) => const TypesRoute();

  @override
  String get location => GoRouteData.$location('/types');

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

mixin $BigIntRoute on GoRouteData {
  static BigIntRoute _fromState(GoRouterState state) => BigIntRoute(
    inPath: BigInt.parse(state.pathParameters['inPath']!),
    inQuery: BigInt.parse(state.uri.queryParameters['in-query']!),
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      BigInt.tryParse,
    ),
    $extra: state.extra as BigInt?,
  );

  BigIntRoute get _self => this as BigIntRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/bigint/${Uri.encodeComponent(_self.inPath.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
    },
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

mixin $BigIntOptional on GoRouteData {
  static BigIntOptional _fromState(GoRouterState state) => BigIntOptional(
    BigInt.parse(state.pathParameters['second']!),
    first: BigInt.tryParse(state.pathParameters['first'] ?? '')!,
  );

  BigIntOptional get _self => this as BigIntOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-bigint/${Uri.encodeComponent(_self.first!.toString() ?? '')}/${Uri.encodeComponent(_self.second.toString())}',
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

mixin $BoolRoute on GoRouteData {
  static BoolRoute _fromState(GoRouterState state) => BoolRoute(
    inPath: _$boolConverter(state.pathParameters['inPath']!),
    inQuery: _$boolConverter(state.uri.queryParameters['in-query']!),
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      _$boolConverter,
    ),
    withDefault:
        _$convertMapValue(
          'with-default',
          state.uri.queryParameters,
          _$boolConverter,
        ) ??
        true,
    $extra: state.extra as bool?,
  );

  BoolRoute get _self => this as BoolRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/bool/${Uri.encodeComponent(_self.inPath.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != true)
        'with-default': _self.withDefault.toString(),
    },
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

mixin $BoolOptional on GoRouteData {
  static BoolOptional _fromState(GoRouterState state) => BoolOptional(
    _$boolConverter(state.pathParameters['second']!),
    first: _$boolConverter(state.pathParameters['first'] ?? '') ?? true,
  );

  BoolOptional get _self => this as BoolOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-bool/${Uri.encodeComponent(_self.first.toString())}/${Uri.encodeComponent(_self.second.toString())}',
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

mixin $DateTimeRoute on GoRouteData {
  static DateTimeRoute _fromState(GoRouterState state) => DateTimeRoute(
    inPath: DateTime.parse(state.pathParameters['inPath']!),
    inQuery: DateTime.parse(state.uri.queryParameters['in-query']!),
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      DateTime.tryParse,
    ),
    $extra: state.extra as DateTime?,
  );

  DateTimeRoute get _self => this as DateTimeRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/datetime/${Uri.encodeComponent(_self.inPath.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
    },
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

mixin $DateTimeOptional on GoRouteData {
  static DateTimeOptional _fromState(GoRouterState state) => DateTimeOptional(
    DateTime.parse(state.pathParameters['second']!),
    first: DateTime.tryParse(state.pathParameters['first'] ?? '')!,
  );

  DateTimeOptional get _self => this as DateTimeOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-datetime/${Uri.encodeComponent(_self.first!.toString() ?? '')}/${Uri.encodeComponent(_self.second.toString())}',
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

mixin $DoubleRoute on GoRouteData {
  static DoubleRoute _fromState(GoRouterState state) => DoubleRoute(
    inPath: double.parse(state.pathParameters['inPath']!),
    inQuery: double.parse(state.uri.queryParameters['in-query']!),
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      double.tryParse,
    ),
    withDefault:
        _$convertMapValue(
          'with-default',
          state.uri.queryParameters,
          double.parse,
        ) ??
        1.5,
    $extra: state.extra as double?,
  );

  DoubleRoute get _self => this as DoubleRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/double/${Uri.encodeComponent(_self.inPath.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != 1.5)
        'with-default': _self.withDefault.toString(),
    },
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

mixin $DoubleOptional on GoRouteData {
  static DoubleOptional _fromState(GoRouterState state) => DoubleOptional(
    double.parse(state.pathParameters['second']!),
    first: double.parse(state.pathParameters['first'] ?? '') ?? 1.5,
  );

  DoubleOptional get _self => this as DoubleOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-double/${Uri.encodeComponent(_self.first.toString())}/${Uri.encodeComponent(_self.second.toString())}',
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

mixin $EnumRoute on GoRouteData {
  static EnumRoute _fromState(GoRouterState state) => EnumRoute(
    inPath: _$ColorEnumMap._$fromName(state.pathParameters['inPath']!)!,
    inQuery: _$ColorEnumMap._$fromName(state.uri.queryParameters['in-query']!)!,
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      _$ColorEnumMap._$fromName,
    ),
    withDefault:
        _$convertMapValue(
          'with-default',
          state.uri.queryParameters,
          _$ColorEnumMap._$fromName,
        ) ??
        Color.darkBlue,
    $extra: state.extra as Color?,
  );

  EnumRoute get _self => this as EnumRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/enum/${Uri.encodeComponent(_$ColorEnumMap[_self.inPath]!)}',
    queryParams: {
      'in-query': _$ColorEnumMap[_self.inQuery],
      if (_self.maybeNull != null)
        'maybe-null': _$ColorEnumMap[_self.maybeNull!],
      if (_self.withDefault != Color.darkBlue)
        'with-default': _$ColorEnumMap[_self.withDefault],
    },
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

const _$ColorEnumMap = {
  Color.red: 'red',
  Color.darkBlue: 'dark-blue',
  Color._hidden: '_hidden',
  Color.$odd: r'$odd',
};

mixin $EnumOptional on GoRouteData {
  static EnumOptional _fromState(GoRouterState state) => EnumOptional(
    _$ColorEnumMap._$fromName(state.pathParameters['second']!)!,
    first:
        _$ColorEnumMap._$fromName(state.pathParameters['first'] ?? '')! ??
        Color.darkBlue,
  );

  EnumOptional get _self => this as EnumOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-enum/${Uri.encodeComponent(_$ColorEnumMap[_self.first]!)}/${Uri.encodeComponent(_$ColorEnumMap[_self.second]!)}',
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

mixin $IntRoute on GoRouteData {
  static IntRoute _fromState(GoRouterState state) => IntRoute(
    inPath: int.parse(state.pathParameters['inPath']!),
    inQuery: int.parse(state.uri.queryParameters['in-query']!),
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      int.tryParse,
    ),
    withDefault:
        _$convertMapValue(
          'with-default',
          state.uri.queryParameters,
          int.parse,
        ) ??
        -1,
    $extra: state.extra as int?,
  );

  IntRoute get _self => this as IntRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/int/${Uri.encodeComponent(_self.inPath.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != -1) 'with-default': _self.withDefault.toString(),
    },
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

mixin $IntOptional on GoRouteData {
  static IntOptional _fromState(GoRouterState state) => IntOptional(
    int.parse(state.pathParameters['second']!),
    first: int.parse(state.pathParameters['first'] ?? '') ?? -1,
  );

  IntOptional get _self => this as IntOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-int/${Uri.encodeComponent(_self.first.toString())}/${Uri.encodeComponent(_self.second.toString())}',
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

mixin $NumRoute on GoRouteData {
  static NumRoute _fromState(GoRouterState state) => NumRoute(
    inPath: num.parse(state.pathParameters['inPath']!),
    inQuery: num.parse(state.uri.queryParameters['in-query']!),
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      num.tryParse,
    ),
    withDefault:
        _$convertMapValue(
          'with-default',
          state.uri.queryParameters,
          num.parse,
        ) ??
        4,
    $extra: state.extra as num?,
  );

  NumRoute get _self => this as NumRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/num/${Uri.encodeComponent(_self.inPath.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != 4) 'with-default': _self.withDefault.toString(),
    },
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

mixin $NumOptional on GoRouteData {
  static NumOptional _fromState(GoRouterState state) => NumOptional(
    num.parse(state.pathParameters['second']!),
    first: num.parse(state.pathParameters['first'] ?? '') ?? 4,
  );

  NumOptional get _self => this as NumOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-num/${Uri.encodeComponent(_self.first.toString())}/${Uri.encodeComponent(_self.second.toString())}',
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

mixin $StringRoute on GoRouteData {
  static StringRoute _fromState(GoRouterState state) => StringRoute(
    inPath: state.pathParameters['inPath']!,
    inQuery: state.uri.queryParameters['in-query']!,
    maybeNull: state.uri.queryParameters['maybe-null'],
    withDefault: state.uri.queryParameters['with-default'] ?? 'a\'b',
    $extra: state.extra as String?,
  );

  StringRoute get _self => this as StringRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/string/${Uri.encodeComponent(_self.inPath)}',
    queryParams: {
      'in-query': _self.inQuery,
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull,
      if (_self.withDefault != 'a\'b') 'with-default': _self.withDefault,
    },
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

mixin $StringOptional on GoRouteData {
  static StringOptional _fromState(GoRouterState state) => StringOptional(
    state.pathParameters['second']!,
    first: state.pathParameters['first'] ?? 'a\'b',
  );

  StringOptional get _self => this as StringOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-string/${Uri.encodeComponent(_self.first)}/${Uri.encodeComponent(_self.second)}',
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

mixin $UriRoute on GoRouteData {
  static UriRoute _fromState(GoRouterState state) => UriRoute(
    inPath: Uri.parse(state.pathParameters['inPath']!),
    inQuery: Uri.parse(state.uri.queryParameters['in-query']!),
    maybeNull: _$convertMapValue(
      'maybe-null',
      state.uri.queryParameters,
      Uri.tryParse,
    ),
    $extra: state.extra as Uri?,
  );

  UriRoute get _self => this as UriRoute;

  @override
  String get location => GoRouteData.$location(
    '/types/uri/${Uri.encodeComponent(_self.inPath.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
    },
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

mixin $UriOptional on GoRouteData {
  static UriOptional _fromState(GoRouterState state) => UriOptional(
    Uri.parse(state.pathParameters['second']!),
    first: Uri.tryParse(state.pathParameters['first'] ?? '')!,
  );

  UriOptional get _self => this as UriOptional;

  @override
  String get location => GoRouteData.$location(
    '/types/optional-uri/${Uri.encodeComponent(_self.first!.toString() ?? '')}/${Uri.encodeComponent(_self.second.toString())}',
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

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}
