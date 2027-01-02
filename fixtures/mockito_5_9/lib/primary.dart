class const Point(final int x, final int y);

enum Level(final int code) { low(1), high(2) }

sealed class Shape(final int sides);

class Square() extends Shape {
  this : super(4);
}

class Base(final int id, {final String? note, var bool flag = false});

class Child<T>(super.id, final T value, {super.note}) extends Base {
  T read(Point p, {Level level = Level.high, Point other = const Point(1, 2)}) => value;
}

class Service(Point origin, this.count) implements Api {
  final Point start = origin;
  int count;
  @override
  Point point() => start;
  @override
  Level level() => Level.low;
  @override
  Future<Base> base({Point p = const Point(1, 2)}) async => Base(1);
  @override
  Square square(Child<int> child) => Square();
}

abstract class Api {
  Point point();
  Level level();
  Future<Base> base({Point p = const Point(1, 2)});
  Square square(Child<int> child);
}

final class Closed(final int a);

abstract class UsesClosed(final Closed closed, final Shape shape) {
  Closed read();
}
