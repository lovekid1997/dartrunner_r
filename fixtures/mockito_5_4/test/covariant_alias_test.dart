import 'package:mockito/annotations.dart';

typedef F = void Function(int x);
typedef G<T> = T Function(T x);

class A {
  void inherited(covariant F? p) {}
  void written(covariant F? p) {}
  void generic({required covariant G<int> p}) {}
  void optional([covariant F? p]) {}
}

class B extends A {
  @override
  void inherited(p) {}
  @override
  void written(F? p) {}
  @override
  void generic({required p}) {}
  @override
  void optional([p]) {}
}

class C extends B {
  @override
  void inherited(p) {}
  @override
  void written(p) {}
}

@GenerateNiceMocks([MockSpec<B>(), MockSpec<C>()])
void main() {}
