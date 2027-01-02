import 'package:go_router/go_router.dart';

part 'coders.g.dart';

String? encodeInt(int value) => '$value';
int decodeInt(String value) => int.parse(value);
bool isOther(int a, int b) => a != b;

class Point {
  const Point(this.x);
  Point.decode(String value) : x = value.length;

  final int x;
  static String? encode(Point value) => '${value.x}';
  static bool isOther(Point a, Point b) => a.x != b.x;
}

const same = TypedQueryParameter<int>(encoder: encodeInt, decoder: decodeInt, compare: isOther);

@TypedGoRoute<CoderRoute>(path: '/coder/:inPath')
class CoderRoute extends GoRouteData with $CoderRoute {
  const CoderRoute({
    @same required this.inPath,
    @TypedQueryParameter<int>(name: 'n', encoder: encodeInt, decoder: decodeInt) required this.number,
    @same this.orNull,
    @same this.withDefault = 3,
    @TypedQueryParameter<Point>(encoder: Point.encode, decoder: Point.decode) required this.point,
    @TypedQueryParameter<Point>(encoder: Point.encode, decoder: Point.decode, compare: Point.isOther)
    this.center = const Point(0),
    @TypedQueryParameter<Point>(encoder: Point.encode, decoder: Point.decode) this.maybe,
  });

  final int inPath;
  final int number;
  final int? orNull;
  final int withDefault;
  final Point point;
  final Point center;
  final Point? maybe;
}
