import 'package:go_router/go_router.dart';

import 'shared/elsewhere.dart';

part 'shells.g.dart';
part 'shells_part.dart';

final root = GlobalKey<NavigatorState>();

@TypedShellRoute<OuterShell>(routes: [
  TypedGoRoute<HomeRoute>(path: '/start', name: 'home', routes: [
    TypedShellRoute<BareShell>(routes: [
      TypedGoRoute<DetailsRoute>(path: 'details/:detailsId', name: r'$details'),
    ]),
    TypedGoRoute<ElsewhereRoute>(path: 'elsewhere/:id', caseSensitive: false),
  ]),
])
class OuterShell extends ShellRouteData {
  const OuterShell();

  static final GlobalKey<NavigatorState> $navigatorKey = root;
  static final GlobalKey<NavigatorState> $parentNavigatorKey = root;
  static List<NavigatorObserver> $observers() => [];
  static String get $restorationScopeId => 'outer';
}

class BareShell extends ShellRouteData {
  // Not static, so it does not count.
  final String $restorationScopeId = '';
}

class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();
  static final $parentNavigatorKey = root;
}

class DetailsRoute extends GoRouteData with $DetailsRoute {
  DetailsRoute(this.detailsId);
  final String detailsId;

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) async => false;
}

@TypedStatefulShellRoute<Tabs>(branches: [
  TypedStatefulShellBranch<FirstTab>(routes: [
    TypedGoRoute<FirstRoute>(path: '/first', routes: [
      TypedRelativeGoRoute<ShareRoute>(path: 'share/:what', routes: [
        TypedRelativeGoRoute<SharedRoute>(path: 'done', caseSensitive: false),
      ]),
    ]),
  ]),
  TypedStatefulShellBranch<SecondTab>(routes: [
    TypedGoRoute<SecondRoute>(path: '/second', routes: [
      TypedRelativeGoRoute<ShareRoute>(path: 'share/:what', routes: [
        TypedRelativeGoRoute<SharedRoute>(path: 'done', caseSensitive: false),
      ]),
    ]),
  ]),
  TypedStatefulShellBranch<EmptyTab>(),
])
class Tabs extends StatefulShellRouteData {
  Tabs();
  static final $parentNavigatorKey = root;
  static const $restorationScopeId = 'tabs';
  static Object $navigatorContainerBuilder(BuildContext context) => context;
}

class FirstTab extends StatefulShellBranchData {
  const FirstTab();
  static final $navigatorKey = root;
  static const $initialLocation = '/first';
  static const $preload = true;
  static final $observers = <NavigatorObserver>[];
  static const $restorationScopeId = 'first';
}

class SecondTab extends StatefulShellBranchData {}

class EmptyTab extends StatefulShellBranchData {}

class FirstRoute extends GoRouteData with $FirstRoute {}

class SecondRoute extends GoRouteBase with $SecondRoute {}

abstract class GoRouteBase extends GoRouteData {}

class ShareRoute extends RelativeGoRouteData with $ShareRoute {
  const ShareRoute({required this.what, this.count = 0, this.$extra});
  final String what;
  final int count;
  final Object? $extra;
  static final $parentNavigatorKey = root;
}

class SharedRoute extends RelativeGoRouteData with $SharedRoute {
  const SharedRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) async => false;
}
