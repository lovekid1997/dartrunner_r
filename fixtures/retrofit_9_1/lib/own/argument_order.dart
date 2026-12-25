import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'argument_order.g.dart';

/// Named arguments keep the order of the call, not of the declaration.
class Point {
  const Point({this.x, this.y, this.next, this.all});
  const factory Point.flipped({int? x, int? y}) = Point;
  final int? x, y;
  final Point? next;
  final Object? all;
}

@RestApi()
abstract class ArgumentOrder {
  @GET('/a')
  @Extra({
    'declared': Point(x: 1, y: 2),
    'other': Point(y: 1, x: 2),
    'nested': (Point(next: Point(y: 3, x: 4), x: 5)),
    'collections': Point(
      all: [Point(y: 1, x: 2), Point(x: 3, y: 4), {'k': Point(y: 5, x: 6)}],
      y: 7,
    ),
    'redirected': Point.flipped(y: 8, x: 9),
  })
  Future<void> order();
}
