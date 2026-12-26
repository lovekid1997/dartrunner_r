import 'package:meta/meta.dart';
import 'package:mockito/annotations.dart';

const text = '''
part of nothing;
''';

class Setters {
  set hashCode(int value) {}
  set runtimeType(Type value) {}
}

@Immutable()
class NotMarked {}

@immutable
class Marked {}

class Base {}

mixin Bounded<T extends num> {}

class Options {
  const Options({this.a = 0, this.b = 0});
  final int a;
  final int b;
}

class Defaults {
  void inMap([Map<int, Options> x = const {1: Options(b: 1, a: 2)}]) {}
  void inSet([Set<Options> x = const {Options(b: 1, a: 2)}]) {}
}

@GenerateNiceMocks([MockSpec<Setters>(), MockSpec<NotMarked>()])
set first(int value) {}

@GenerateNiceMocks([
  MockSpec<Marked>(),
  MockSpec<Defaults>(),
  MockSpec<Base>(mixingIn: [Bounded]),
])
int get second => 0;
