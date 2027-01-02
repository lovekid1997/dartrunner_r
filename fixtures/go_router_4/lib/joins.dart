import 'package:go_router/go_router.dart';

part 'joins.g.dart';

/// Paths that the versions join and read in different ways.
@TypedGoRoute<BaseRoute>(path: '/base', routes: [
  TypedGoRoute<AbsoluteRoute>(path: '/absolute', routes: [
    TypedGoRoute<BelowRoute>(path: 'below/'),
  ]),
  TypedGoRoute<SchemeRoute>(path: 'item:id/more', routes: [
    TypedGoRoute<AfterRoute>(path: '/after'),
  ]),
  TypedGoRoute<GroupRoute>(path: '/:id((?:abc)+)/end'),
  TypedGoRoute<EmptyRoute>(path: ''),
])
class BaseRoute extends GoRouteData with $BaseRoute {
  const BaseRoute();
}

class AbsoluteRoute extends GoRouteData with $AbsoluteRoute {
  const AbsoluteRoute();
}

class BelowRoute extends GoRouteData with $BelowRoute {
  const BelowRoute();
}

class SchemeRoute extends GoRouteData with $SchemeRoute {
  const SchemeRoute(this.id);
  final int id;
}

class AfterRoute extends GoRouteData with $AfterRoute {
  const AfterRoute(this.id);
  final int id;
}

class GroupRoute extends GoRouteData with $GroupRoute {
  const GroupRoute({required this.id, required this.abc});
  final String id;
  final String abc;
}

class EmptyRoute extends GoRouteData with $EmptyRoute {
  const EmptyRoute();
}
