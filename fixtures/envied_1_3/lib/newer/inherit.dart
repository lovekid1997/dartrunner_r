import 'package:envied/envied.dart';

part 'inherit.g.dart';

@Envied(path: 'assets/child.env', inheritFrom: ['assets/base.env', 'assets/none.env'])
abstract class Child {
  @EnviedField()
  static const String text = _Child.text;
  @EnviedField()
  static const String onlyBase = _Child.onlyBase;
  @EnviedField()
  static const String mixed = _Child.mixed;
  @EnviedField()
  static const String early = _Child.early;
  @EnviedField()
  static const String late = _Child.late;
}

@Envied(path: 'assets/child.env', name: 'A', inheritFrom: ['assets/base.env'])
@Envied(path: 'assets/other.env', name: 'B', inheritFrom: ['assets/base.env', 'assets/child.env'])
abstract interface class Both {
  @EnviedField()
  abstract final String text;
}

@Envied(path: '.hidden/values.env', requireEnvFile: true)
abstract class Hidden {
  @EnviedField()
  static const String text = _Hidden.text;
}

@Envied(path: './lib/../assets/other.env', requireEnvFile: true)
abstract class Normalized {
  @EnviedField()
  static const String text = _Normalized.text;
}
