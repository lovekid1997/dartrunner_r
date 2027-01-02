// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'primary.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$homeRoute];

RouteBase get $homeRoute => GoRouteData.$route(
  path: '/start',
  hasOverriddenOnExit: false,
  factory: $HomeRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'user/:id',
      hasOverriddenOnExit: false,
      factory: $UserRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'hidden/:id',
      hasOverriddenOnExit: false,
      factory: $HiddenRoute._fromState,
    ),
    ShellRouteData.$route(
      restorationScopeId: Shell.$restorationScopeId,
      factory: $ShellExtension._fromState,
      routes: [
        RelativeGoRouteData.$route(
          path: ':color',
          hasOverriddenOnExit: true,
          factory: $ColorRoute._fromState,
        ),
      ],
    ),
  ],
);

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/start');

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

mixin $UserRoute on GoRouteData {
  static UserRoute _fromState(GoRouterState state) => UserRoute(
    int.parse(state.pathParameters['id']!),
    color:
        _$convertMapValue(
          'color',
          state.uri.queryParameters,
          _$ColorEnumMap._$fromName,
        ) ??
        Color.darkBlue,
    text: decode(state.uri.queryParameters['text']),
    pageNumber:
        (state.uri.queryParameters['page'] == null
            ? null
            : readInt(state.uri.queryParameters['page']!)) ??
        1,
    $extra: state.extra as Object?,
  );

  UserRoute get _self => this as UserRoute;

  @override
  String get location => GoRouteData.$location(
    '/start/user/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {
      if (_self.color != Color.darkBlue) 'color': _$ColorEnumMap[_self.color],
      if (_self.text != null) 'text': encode(_self.text),
      if (_self.pageNumber != 1) 'page': writeInt(_self.pageNumber),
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

const _$ColorEnumMap = {Color.red: 'red', Color.darkBlue: 'dark-blue'};

mixin $HiddenRoute on GoRouteData {
  static HiddenRoute _fromState(GoRouterState state) => HiddenRoute(
    id: BigInt.parse(state.pathParameters['id']!),
    names:
        state.uri.queryParametersAll['names']?.map((e) => e).toList() ??
        const [],
  );

  HiddenRoute get _self => this as HiddenRoute;

  @override
  String get location => GoRouteData.$location(
    '/start/hidden/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {
      if (!_$iterablesEqual(_self.names, const []))
        'names': _self.names.map((e) => e).toList(),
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

extension $ShellExtension on Shell {
  static Shell _fromState(GoRouterState state) => Shell();
}

mixin $ColorRoute on RelativeGoRouteData {
  static ColorRoute _fromState(GoRouterState state) => ColorRoute(
    color: _$ColorEnumMap._$fromName(state.pathParameters['color']!)!,
  );

  ColorRoute get _self => this as ColorRoute;

  @override
  String get subLocation => RelativeGoRouteData.$location(
    '${Uri.encodeComponent(_$ColorEnumMap[_self.color]!)}',
  );

  @override
  String get relativeLocation => './$subLocation';

  @override
  void goRelative(BuildContext context) => context.go(relativeLocation);

  @override
  Future<T?> pushRelative<T>(BuildContext context) =>
      context.push<T>(relativeLocation);

  @override
  void pushReplacementRelative(BuildContext context) =>
      context.pushReplacement(relativeLocation);

  @override
  void replaceRelative(BuildContext context) =>
      context.replace(relativeLocation);
}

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
