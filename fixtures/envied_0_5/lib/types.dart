import 'package:envied/envied.dart';

import 'color.dart';

part 'types.g.dart';

@Envied(path: 'fixture.env')
abstract class Types {
  @EnviedField()
  static final Uri link = _Types.link;
  @EnviedField()
  static final DateTime date = _Types.date;
  @EnviedField()
  static final Color color = _Types.color;
  @EnviedField(useConstantCase: true)
  static const String constantCaseName = _Types.constantCaseName;
  @EnviedField(optional: true)
  static final Uri? missing = _Types.missing;
}

@Envied(path: 'fixture.env', obfuscate: true)
abstract class SecureTypes {
  @EnviedField()
  static final Uri link = _SecureTypes.link;
  @EnviedField()
  static final DateTime date = _SecureTypes.date;
  @EnviedField(optional: true)
  static final Color? color = _SecureTypes.color;
  @EnviedField()
  static final double decimal = _SecureTypes.decimal;
  @EnviedField(varName: 'whole')
  static final num whole = _SecureTypes.whole;
}

@Envied(path: 'fixture.env', rawStrings: true, interpolate: false)
abstract class Raw {
  @EnviedField()
  static const String interpolated = _Raw.interpolated;
  @EnviedField(interpolate: true)
  static const String escaped = _Raw.escaped;
  @EnviedField(rawString: false, varName: 'backslash')
  static const String notRaw = _Raw.notRaw;
}
