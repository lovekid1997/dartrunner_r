part of 'shells.dart';

@TypedStatefulShellRoute<PlainTabs>()
class PlainTabs extends StatefulShellRouteData {
  const PlainTabs();
}

@TypedRelativeGoRoute<LooseRoute>(path: 'loose/:a/:b', routes: [
  TypedRelativeGoRoute<LooseChild>(path: ':c'),
])
class LooseRoute extends RelativeGoRouteData with $LooseRoute {
  const LooseRoute(this.a, this.b);
  final int a;
  final int b;
}

class LooseChild extends RelativeGoRouteData with $LooseChild {
  const LooseChild({required this.c, required this.$extra});
  final int c;
  final Map<String, List<int?>> $extra;
}
