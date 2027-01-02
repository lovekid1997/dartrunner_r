import 'package:envied/envied.dart';

part 'env.g.dart';

enum Level(final int code) { low(1), high(2) }

@Envied(path: 'assets/a.env')
abstract class Env() {
  @EnviedField(varName: 'KEY')
  static const String key = _Env.key;
  @EnviedField(varName: 'LEVEL')
  static const Level level = _Env.level;
  @EnviedField(varName: 'COUNT', defaultValue: 3)
  static const int count = _Env.count;
}

@Envied(path: 'assets/a.env', name: 'Own', useConstantCase: true)
final class Instance() implements Shape {
  @override
  @EnviedField()
  final String key = Own.key;
}

abstract class Shape(final int sides) {
  String get key;
}
