typedef Callback = void Function();
typedef Transform<A, B> = B Function(A value);
typedef Names = List<String>;

abstract class Animal {}

abstract class Pet implements Animal {}

class Dog implements Pet {}

class Cat implements Pet {}

class Ids extends Iterable<int> {
  @override
  Iterator<int> get iterator => const <int>[].iterator;
}
