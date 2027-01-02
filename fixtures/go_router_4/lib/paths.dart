import 'package:go_router/go_router.dart';

part 'paths.g.dart';

@TypedGoRoute<SlashRoute>(path: '/', routes: [
  TypedGoRoute<TrailingRoute>(path: 'trailing/', routes: [
    TypedGoRoute<ChildRoute>(path: 'child'),
  ]),
  TypedGoRoute<PatternRoute>(path: r':id(\d+)/:name([a-z]{2,3}(x)?)'),
  TypedGoRoute<EscapedRoute>(path: r':code(a\)b)/x:more(.*)'),
  TypedGoRoute<OddRoute>(path: 'odd' , name: "the 'odd' one"),
])
class SlashRoute extends GoRouteData with $SlashRoute {
  const SlashRoute();
}

class TrailingRoute extends GoRouteData with $TrailingRoute {
  const TrailingRoute();
}

class ChildRoute extends GoRouteData with $ChildRoute {
  const ChildRoute();
}

class PatternRoute extends GoRouteData with $PatternRoute {
  const PatternRoute(this.id, this.name);
  final int id;
  final String name;
}

class EscapedRoute extends GoRouteData with $EscapedRoute {
  const EscapedRoute({required this.code, required this.more});
  final String code;
  final String more;
}

class OddRoute extends GoRouteData with $OddRoute {
  const OddRoute();
}
