import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'constants.g.dart';

void topLevel() {}

class Tools {
  static int twice(int a) => a * 2;
}

/// The constructor redirects to another class.
abstract class Shape {
  const factory Shape.round(int size, {int? edge}) = Circle;
  const factory Shape() = Square.unit;
}

class Circle implements Shape {
  const Circle(this.size, {this.edge});
  final int size;
  final int? edge;
}

class Square implements Shape {
  const Square.unit();
}

class Box {
  const Box(this.content);
  final Object? content;
}

@RestApi()
abstract class Constants {
  factory Constants(Dio dio) = _Constants;

  @GET('/a')
  @Extra({
    'function': topLevel,
    'method': Tools.twice,
    'round': Shape.round(1, edge: 2),
    'square': Shape(),
    'symbol': Box(#name),
    'inside': Box([topLevel, Tools.twice, Shape.round(3)]),
  })
  Future<void> get();
}
