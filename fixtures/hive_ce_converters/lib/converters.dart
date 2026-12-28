import 'package:hive_ce/hive_ce.dart';

class Color {
  const Color(this.value);
  final int value;
}

class Point {
  const Point(this.x);
  final double x;
}

class Wrapped<T extends Object> {
  Wrapped(this.items);
  final List<T> items;
}

class Pair<A extends Object, B extends Object> {
  Pair(this.a, this.b);
  final A a;
  final B b;
}

class ColorConverter implements HiveConverter<Color, int> {
  const ColorConverter({this.mask = 0, this.mode = Mode.fast, this.offset = 0});
  final int mask;
  final Mode mode;
  final int offset;
  @override
  Color fromHive(int value) => Color(value);
  @override
  int toHive(Color value) => value.value;
}

enum Mode { fast, slow }

class PointConverter implements HiveConverter<Point, Map<String, Color>> {
  const PointConverter.named(this.other);
  final Mode other;
  @override
  Point fromHive(Map<String, Color> value) => const Point(0);
  @override
  Map<String, Color> toHive(Point value) => {};
}

class WrappedConverter<T extends Object>
    implements HiveConverter<Wrapped<T>, List<T>> {
  const WrappedConverter();
  @override
  Wrapped<T> fromHive(List<T> value) => Wrapped(value);
  @override
  List<T> toHive(Wrapped<T> value) => value.items;
}

/// Registered with arguments: only for this type.
class PairConverter<A extends Object, B extends Object>
    implements HiveConverter<Pair<A, B>, List<Object>> {
  const PairConverter();
  @override
  Pair<A, B> fromHive(List<Object> value) =>
      Pair(value[0] as A, value[1] as B);
  @override
  List<Object> toHive(Pair<A, B> value) => [value.a, value.b];
}
