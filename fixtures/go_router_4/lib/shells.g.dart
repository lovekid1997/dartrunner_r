// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shells.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$outerShell, $tabs, $plainTabs, $looseRoute];

RouteBase get $outerShell => ShellRouteData.$route(
  navigatorKey: OuterShell.$navigatorKey,
  parentNavigatorKey: OuterShell.$parentNavigatorKey,
  observers: OuterShell.$observers,
  restorationScopeId: OuterShell.$restorationScopeId,
  factory: $OuterShellExtension._fromState,
  routes: [
    GoRouteData.$route(
      path: '/start',
      name: 'home',
      hasOverriddenOnExit: false,
      parentNavigatorKey: HomeRoute.$parentNavigatorKey,
      factory: $HomeRoute._fromState,
      routes: [
        ShellRouteData.$route(
          factory: $BareShellExtension._fromState,
          routes: [
            GoRouteData.$route(
              path: 'details/:detailsId',
              name: r'$details',
              hasOverriddenOnExit: true,
              factory: $DetailsRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: 'elsewhere/:id',
          caseSensitive: false,
          hasOverriddenOnExit: false,
          factory: $ElsewhereRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $OuterShellExtension on OuterShell {
  static OuterShell _fromState(GoRouterState state) => const OuterShell();
}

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

extension $BareShellExtension on BareShell {
  static BareShell _fromState(GoRouterState state) => BareShell();
}

mixin $DetailsRoute on GoRouteData {
  static DetailsRoute _fromState(GoRouterState state) =>
      DetailsRoute(state.pathParameters['detailsId']!);

  DetailsRoute get _self => this as DetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/start/details/${Uri.encodeComponent(_self.detailsId)}',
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

mixin $ElsewhereRoute on GoRouteData {
  static ElsewhereRoute _fromState(GoRouterState state) => ElsewhereRoute(
    id: state.pathParameters['id']!,
    size:
        _$convertMapValue(
          'size',
          state.uri.queryParameters,
          _$SizeEnumMap._$fromName,
        ) ??
        Size.extraLarge,
    $extra: state.extra as int,
  );

  ElsewhereRoute get _self => this as ElsewhereRoute;

  @override
  String get location => GoRouteData.$location(
    '/start/elsewhere/${Uri.encodeComponent(_self.id)}',
    queryParams: {
      if (_self.size != Size.extraLarge) 'size': _$SizeEnumMap[_self.size],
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

const _$SizeEnumMap = {Size.small: 'small', Size.extraLarge: 'extra-large'};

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

RouteBase get $tabs => StatefulShellRouteData.$route(
  parentNavigatorKey: Tabs.$parentNavigatorKey,
  restorationScopeId: Tabs.$restorationScopeId,
  navigatorContainerBuilder: Tabs.$navigatorContainerBuilder,
  factory: $TabsExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      navigatorKey: FirstTab.$navigatorKey,
      restorationScopeId: FirstTab.$restorationScopeId,
      initialLocation: FirstTab.$initialLocation,
      observers: FirstTab.$observers,
      preload: FirstTab.$preload,
      routes: [
        GoRouteData.$route(
          path: '/first',
          hasOverriddenOnExit: false,
          factory: $FirstRoute._fromState,
          routes: [
            RelativeGoRouteData.$route(
              path: 'share/:what',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ShareRoute.$parentNavigatorKey,
              factory: $ShareRoute._fromState,
              routes: [
                RelativeGoRouteData.$route(
                  path: 'done',
                  caseSensitive: false,
                  hasOverriddenOnExit: true,
                  factory: $SharedRoute._fromState,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/second',
          hasOverriddenOnExit: false,
          factory: $SecondRoute._fromState,
          routes: [
            RelativeGoRouteData.$route(
              path: 'share/:what',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ShareRoute.$parentNavigatorKey,
              factory: $ShareRoute._fromState,
              routes: [
                RelativeGoRouteData.$route(
                  path: 'done',
                  caseSensitive: false,
                  hasOverriddenOnExit: true,
                  factory: $SharedRoute._fromState,
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    StatefulShellBranchData.$branch(),
  ],
);

extension $TabsExtension on Tabs {
  static Tabs _fromState(GoRouterState state) => Tabs();
}

mixin $FirstRoute on GoRouteData {
  static FirstRoute _fromState(GoRouterState state) => FirstRoute();

  @override
  String get location => GoRouteData.$location('/first');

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

mixin $ShareRoute on RelativeGoRouteData {
  static ShareRoute _fromState(GoRouterState state) => ShareRoute(
    what: state.pathParameters['what']!,
    count:
        _$convertMapValue('count', state.uri.queryParameters, int.parse) ?? 0,
    $extra: state.extra as Object?,
  );

  ShareRoute get _self => this as ShareRoute;

  @override
  String get subLocation => RelativeGoRouteData.$location(
    'share/${Uri.encodeComponent(_self.what)}',
    queryParams: {if (_self.count != 0) 'count': _self.count.toString()},
  );

  @override
  String get relativeLocation => './$subLocation';

  @override
  void goRelative(BuildContext context) =>
      context.go(relativeLocation, extra: _self.$extra);

  @override
  Future<T?> pushRelative<T>(BuildContext context) =>
      context.push<T>(relativeLocation, extra: _self.$extra);

  @override
  void pushReplacementRelative(BuildContext context) =>
      context.pushReplacement(relativeLocation, extra: _self.$extra);

  @override
  void replaceRelative(BuildContext context) =>
      context.replace(relativeLocation, extra: _self.$extra);
}

mixin $SharedRoute on RelativeGoRouteData {
  static SharedRoute _fromState(GoRouterState state) => const SharedRoute();

  @override
  String get subLocation => RelativeGoRouteData.$location('done');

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

mixin $SecondRoute on GoRouteData {
  static SecondRoute _fromState(GoRouterState state) => SecondRoute();

  @override
  String get location => GoRouteData.$location('/second');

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

RouteBase get $plainTabs =>
    StatefulShellRouteData.$route(factory: $PlainTabsExtension._fromState);

extension $PlainTabsExtension on PlainTabs {
  static PlainTabs _fromState(GoRouterState state) => const PlainTabs();
}

RouteBase get $looseRoute => RelativeGoRouteData.$route(
  path: 'loose/:a/:b',
  hasOverriddenOnExit: false,
  factory: $LooseRoute._fromState,
  routes: [
    RelativeGoRouteData.$route(
      path: ':c',
      hasOverriddenOnExit: false,
      factory: $LooseChild._fromState,
    ),
  ],
);

mixin $LooseRoute on RelativeGoRouteData {
  static LooseRoute _fromState(GoRouterState state) => LooseRoute(
    int.parse(state.pathParameters['a']!),
    int.parse(state.pathParameters['b']!),
  );

  LooseRoute get _self => this as LooseRoute;

  @override
  String get subLocation => RelativeGoRouteData.$location(
    'loose/${Uri.encodeComponent(_self.a.toString())}/${Uri.encodeComponent(_self.b.toString())}',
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

mixin $LooseChild on RelativeGoRouteData {
  static LooseChild _fromState(GoRouterState state) => LooseChild(
    c: int.parse(state.pathParameters['c']!),
    $extra: state.extra as Map<String, List<int?>>,
  );

  LooseChild get _self => this as LooseChild;

  @override
  String get subLocation => RelativeGoRouteData.$location(
    '${Uri.encodeComponent(_self.c.toString())}',
  );

  @override
  String get relativeLocation => './$subLocation';

  @override
  void goRelative(BuildContext context) =>
      context.go(relativeLocation, extra: _self.$extra);

  @override
  Future<T?> pushRelative<T>(BuildContext context) =>
      context.push<T>(relativeLocation, extra: _self.$extra);

  @override
  void pushReplacementRelative(BuildContext context) =>
      context.pushReplacement(relativeLocation, extra: _self.$extra);

  @override
  void replaceRelative(BuildContext context) =>
      context.replace(relativeLocation, extra: _self.$extra);
}
