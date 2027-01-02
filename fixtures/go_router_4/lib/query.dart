import 'package:go_router/go_router.dart';

part 'query.g.dart';

@TypedGoRoute<QueryRoute>(path: '/query/:id')
class QueryRoute extends GoRouteData with $QueryRoute {
  const QueryRoute({
    @TypedQueryParameter(name: 'ignored') required this.id,
    @TypedQueryParameter(name: 'user_name') required this.userName,
    @TypedQueryParameter(name: r"it's $5") this.price = 5,
    @TypedQueryParameter() this.plainName,
    @TypedQueryParameter(name: 'tags[]') this.tags = const [],
    @TypedQueryParameter(name: 'maybe') this.maybe,
    this.aURLValue,
  });

  final int id;
  final String userName;
  final int price;
  final String? plainName;
  final List<String> tags;
  final bool? maybe;
  final String? aURLValue;
}
