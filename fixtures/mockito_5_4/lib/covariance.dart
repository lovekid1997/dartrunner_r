class Animal {}

class Cat extends Animal {}

class Dog extends Animal {}

abstract class Keeper {
  void keep(Animal animal, {Animal? friend});
  bool same(covariant Object other);
}

abstract class CatKeeper implements Keeper {
  @override
  void keep(covariant Cat animal, {covariant Cat? friend});
  @override
  bool same(CatKeeper other);
  covariant Animal? pet;
  set toy(covariant Cat value);
}

abstract class KittenKeeper extends CatKeeper {
  @override
  void keep(Cat animal, {Cat? friend, int count = 0});
  @override
  set toy(Cat value);
}

abstract class A {
  int get x;
  set y(int value);
  int z = 0;
  void m(int a);
}

mixin B {
  String get b => '';
  void m(num a) {}
}

abstract class C {
  void m(Object a, [int? b]);
  int get last;
}

abstract class Mixed extends A with B implements C {
  int own = 1;
  int get second;
  void first() {}
}
