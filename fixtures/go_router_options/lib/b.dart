import 'package:go_router/go_router.dart';

part 'b.g.dart';

@TypedGoRoute<OneRoute>(path: '/same/:id')
class OneRoute extends GoRouteData with $OneRoute {
  const OneRoute(this.id);
  final int id;
}

@TypedGoRoute<TwoRoute>(path: '/same/:other')
class TwoRoute extends GoRouteData with $TwoRoute {
  const TwoRoute(this.other);
  final int other;
}
