import 'package:json_annotation/json_annotation.dart';

part 'generic_parents.g.dart';

class A<T> {
  A(this.x);
  final T x;
  List<T>? get all => null;
}

mixin M<V> {
  V? m;
  Map<String, V>? byName;
}

@JsonSerializable(genericArgumentFactories: true)
class Same<T> extends A<String> {
  Same(super.x, this.y);
  final T y;
}

@JsonSerializable(genericArgumentFactories: true)
class Passed<T> extends A<T> with M<int> {
  Passed(super.x);
}

@JsonSerializable(genericArgumentFactories: true)
class Swapped<T, U> extends A<U> with M<T> {
  Swapped(super.x, this.t);
  final T t;
}

@JsonSerializable(genericArgumentFactories: true)
class Nested<T> extends A<List<T>> {
  Nested(super.x);
}

class Middle<S> extends A<List<S>> {
  Middle(super.x);
}

@JsonSerializable()
class Plain extends Middle<DateTime> with M<Uri> {
  Plain(super.x);
}
