import 'dart:collection';

import 'package:go_router/go_router.dart' as go;
import 'package:go_router/go_router.dart';

part 'edges.g.dart';

typedef UserId = int;
typedef Callback<T> = void Function(T value);
typedef Names = List<String>;

enum Level {
  low(1),
  veryHigh(2);

  const Level(this.value);
  static const first = Level.low;
  final int value;
}

extension type const Maybe(int? value) {}

extension type const Wrapped(Level value) implements Level {}

extension type const Outer(Maybe value) {}

@go.TypedGoRoute<EdgeRoute>(path: '/edge/:userId/:level')
class EdgeRoute extends GoRouteData with $EdgeRoute {
  EdgeRoute({
    required int userId,
    required this.level,
    this.names = const <String>['a', "b'c", r'$d'],
    required this.ids,
    required this.view,
    required this.queue,
    this.maybe,
    this.wrapped = const Wrapped(Level.veryHigh),
    this.wrappedList,
    this.ratio = double.infinity,
    this.limit = 1 << 3,
    this.first = Level.first,
    this.when,
    this.text = 'a' 'b',
  }) : _userId = userId;

  final int _userId;
  UserId get userId => _userId;
  final Level level;
  final Names names;
  final List<UserId> ids;
  final UnmodifiableListView<int> view;
  final Queue<Level> queue;
  final Maybe? maybe;
  final Wrapped wrapped;
  final List<Wrapped>? wrappedList;
  final double ratio;
  final int limit;
  final Level first;
  final DateTime? when;
  final String text;
}

@TypedGoRoute<_PrivateRoute>(path: '/private')
class _PrivateRoute extends GoRouteData with $_PrivateRoute {
  const _PrivateRoute();
}

@TypedGoRoute<lowerRoute>(path: '/lower')
class lowerRoute extends GoRouteData with $lowerRoute {
  const lowerRoute([this.aB1Cd]);
  final String? aB1Cd;
}

@TypedGoRoute<FunctionRoute>(path: '/function')
class FunctionRoute extends GoRouteData with $FunctionRoute {
  const FunctionRoute({this.$extra});
  final Callback<UserId>? $extra;
}

@TypedGoRoute<RecordRoute>(path: '/record/:x1Y2')
class RecordRoute extends GoRouteData with $RecordRoute {
  const RecordRoute(this.x1Y2, this.$extra);
  final Uri x1Y2;
  final (int, {UserId? id, List<Names> names}) $extra;
}
