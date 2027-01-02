// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extension_types.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$idsRoute];

RouteBase get $idsRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $IdsRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'bigint/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $BigIntIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'bool/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $BoolIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'datetime/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $DateTimeIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'double/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $DoubleIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'enum/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $EnumIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'int/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $IntIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'num/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $NumIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'string/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $StringIdRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'uri/:inPath/:orDefault',
      hasOverriddenOnExit: false,
      factory: $UriIdRoute._fromState,
    ),
  ],
);

mixin $IdsRoute on GoRouteData {
  static IdsRoute _fromState(GoRouterState state) => const IdsRoute();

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

mixin $BigIntIdRoute on GoRouteData {
  static BigIntIdRoute _fromState(GoRouterState state) => BigIntIdRoute(
    inPath: BigInt.parse(state.pathParameters['inPath']!) as BigIntId,
    orDefault:
        BigInt.tryParse(state.pathParameters['orDefault'] ?? '') as BigIntId?,
    inQuery: BigInt.parse(state.uri.queryParameters['in-query']!) as BigIntId,
    maybeNull: BigInt.tryParse(
      state.uri.queryParameters['maybe-null'] ?? '',
    ) as BigIntId?,
  );

  BigIntIdRoute get _self => this as BigIntIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/bigint/${Uri.encodeComponent(_self.inPath.toString())}/${Uri.encodeComponent(_self.orDefault!.toString() ?? '')}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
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

mixin $BoolIdRoute on GoRouteData {
  static BoolIdRoute _fromState(GoRouterState state) => BoolIdRoute(
    inPath: bool.parse(state.pathParameters['inPath']!) as BoolId,
    orDefault:
        bool.tryParse(state.pathParameters['orDefault'] ?? '') as BoolId? ??
        const BoolId(true),
    inQuery: bool.parse(state.uri.queryParameters['in-query']!) as BoolId,
    maybeNull:
        bool.tryParse(state.uri.queryParameters['maybe-null'] ?? '') as BoolId?,
    withDefault:
        bool.tryParse(state.uri.queryParameters['with-default'] ?? '')
            as BoolId? ??
        const BoolId(true),
  );

  BoolIdRoute get _self => this as BoolIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/bool/${Uri.encodeComponent(_self.inPath.toString())}/${Uri.encodeComponent(_self.orDefault.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != const BoolId(true))
        'with-default': _self.withDefault.toString(),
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

mixin $DateTimeIdRoute on GoRouteData {
  static DateTimeIdRoute _fromState(GoRouterState state) => DateTimeIdRoute(
    inPath: DateTime.parse(state.pathParameters['inPath']!) as DateTimeId,
    orDefault: DateTime.tryParse(
      state.pathParameters['orDefault'] ?? '',
    ) as DateTimeId?,
    inQuery:
        DateTime.parse(state.uri.queryParameters['in-query']!) as DateTimeId,
    maybeNull: DateTime.tryParse(
      state.uri.queryParameters['maybe-null'] ?? '',
    ) as DateTimeId?,
  );

  DateTimeIdRoute get _self => this as DateTimeIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/datetime/${Uri.encodeComponent(_self.inPath.toString())}/${Uri.encodeComponent(_self.orDefault!.toString() ?? '')}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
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

mixin $DoubleIdRoute on GoRouteData {
  static DoubleIdRoute _fromState(GoRouterState state) => DoubleIdRoute(
    inPath: double.parse(state.pathParameters['inPath']!) as DoubleId,
    orDefault:
        double.tryParse(state.pathParameters['orDefault'] ?? '') as DoubleId? ??
        const DoubleId(1.5),
    inQuery: double.parse(state.uri.queryParameters['in-query']!) as DoubleId,
    maybeNull: double.tryParse(
      state.uri.queryParameters['maybe-null'] ?? '',
    ) as DoubleId?,
    withDefault:
        double.tryParse(state.uri.queryParameters['with-default'] ?? '')
            as DoubleId? ??
        const DoubleId(1.5),
  );

  DoubleIdRoute get _self => this as DoubleIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/double/${Uri.encodeComponent(_self.inPath.toString())}/${Uri.encodeComponent(_self.orDefault.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != const DoubleId(1.5))
        'with-default': _self.withDefault.toString(),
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

mixin $EnumIdRoute on GoRouteData {
  static EnumIdRoute _fromState(GoRouterState state) => EnumIdRoute(
    inPath:
        _$ColorEnumMap._$fromName(state.pathParameters['inPath']!) as EnumId,
    orDefault:
        _$ColorEnumMap._$fromName(state.pathParameters['orDefault'])
            as EnumId? ??
        const EnumId(Color.darkBlue),
    inQuery: _$ColorEnumMap._$fromName(
      state.uri.queryParameters['in-query']!,
    ) as EnumId,
    maybeNull: _$ColorEnumMap._$fromName(
      state.uri.queryParameters['maybe-null'],
    ) as EnumId?,
    withDefault:
        _$ColorEnumMap._$fromName(state.uri.queryParameters['with-default'])
            as EnumId? ??
        const EnumId(Color.darkBlue),
  );

  EnumIdRoute get _self => this as EnumIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/enum/${Uri.encodeComponent(_$ColorEnumMap[_self.inPath as Color]!)}/${Uri.encodeComponent(_$ColorEnumMap[_self.orDefault as Color]!)}',
    queryParams: {
      'in-query': _$ColorEnumMap[_self.inQuery as Color]!,
      if (_self.maybeNull != null)
        'maybe-null': _$ColorEnumMap[_self.maybeNull! as Color]!,
      if (_self.withDefault != const EnumId(Color.darkBlue))
        'with-default': _$ColorEnumMap[_self.withDefault as Color]!,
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

const _$ColorEnumMap = {Color.red: 'red', Color.darkBlue: 'dark-blue'};

mixin $IntIdRoute on GoRouteData {
  static IntIdRoute _fromState(GoRouterState state) => IntIdRoute(
    inPath: int.parse(state.pathParameters['inPath']!) as IntId,
    orDefault:
        int.tryParse(state.pathParameters['orDefault'] ?? '') as IntId? ??
        const IntId(-1),
    inQuery: int.parse(state.uri.queryParameters['in-query']!) as IntId,
    maybeNull:
        int.tryParse(state.uri.queryParameters['maybe-null'] ?? '') as IntId?,
    withDefault:
        int.tryParse(state.uri.queryParameters['with-default'] ?? '')
            as IntId? ??
        const IntId(-1),
  );

  IntIdRoute get _self => this as IntIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/int/${Uri.encodeComponent(_self.inPath.toString())}/${Uri.encodeComponent(_self.orDefault.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != const IntId(-1))
        'with-default': _self.withDefault.toString(),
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

mixin $NumIdRoute on GoRouteData {
  static NumIdRoute _fromState(GoRouterState state) => NumIdRoute(
    inPath: num.parse(state.pathParameters['inPath']!) as NumId,
    orDefault:
        num.tryParse(state.pathParameters['orDefault'] ?? '') as NumId? ??
        const NumId(4),
    inQuery: num.parse(state.uri.queryParameters['in-query']!) as NumId,
    maybeNull:
        num.tryParse(state.uri.queryParameters['maybe-null'] ?? '') as NumId?,
    withDefault:
        num.tryParse(state.uri.queryParameters['with-default'] ?? '')
            as NumId? ??
        const NumId(4),
  );

  NumIdRoute get _self => this as NumIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/num/${Uri.encodeComponent(_self.inPath.toString())}/${Uri.encodeComponent(_self.orDefault.toString())}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
      if (_self.withDefault != const NumId(4))
        'with-default': _self.withDefault.toString(),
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

mixin $StringIdRoute on GoRouteData {
  static StringIdRoute _fromState(GoRouterState state) => StringIdRoute(
    inPath: state.pathParameters['inPath']! as StringId,
    orDefault:
        state.pathParameters['orDefault'] as StringId? ??
        const StringId('a\'b'),
    inQuery: state.uri.queryParameters['in-query']! as StringId,
    maybeNull: state.uri.queryParameters['maybe-null'] as StringId?,
    withDefault:
        state.uri.queryParameters['with-default'] as StringId? ??
        const StringId('a\'b'),
  );

  StringIdRoute get _self => this as StringIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/string/${Uri.encodeComponent(_self.inPath as String)}/${Uri.encodeComponent(_self.orDefault as String)}',
    queryParams: {
      'in-query': _self.inQuery as String,
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull! as String,
      if (_self.withDefault != const StringId('a\'b'))
        'with-default': _self.withDefault as String,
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

mixin $UriIdRoute on GoRouteData {
  static UriIdRoute _fromState(GoRouterState state) => UriIdRoute(
    inPath: Uri.parse(state.pathParameters['inPath']!) as UriId,
    orDefault: Uri.tryParse(state.pathParameters['orDefault'] ?? '') as UriId?,
    inQuery: Uri.parse(state.uri.queryParameters['in-query']!) as UriId,
    maybeNull:
        Uri.tryParse(state.uri.queryParameters['maybe-null'] ?? '') as UriId?,
  );

  UriIdRoute get _self => this as UriIdRoute;

  @override
  String get location => GoRouteData.$location(
    '/uri/${Uri.encodeComponent(_self.inPath.toString())}/${Uri.encodeComponent(_self.orDefault!.toString() ?? '')}',
    queryParams: {
      'in-query': _self.inQuery.toString(),
      if (_self.maybeNull != null) 'maybe-null': _self.maybeNull!.toString(),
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

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}
