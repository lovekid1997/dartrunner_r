import 'package:envied/envied.dart';

import '../color.dart';

part 'seeded.g.dart';

@Envied(path: 'assets/fixture.env', obfuscate: true, randomSeed: 42)
abstract class Seeded {
  @EnviedField()
  static final String text = _Seeded.text;
  @EnviedField(randomSeed: -5)
  static final String unicode = _Seeded.unicode;
  @EnviedField()
  static final String empty = _Seeded.empty;
  @EnviedField(varName: 'number')
  static final int number = _Seeded.number;
  @EnviedField(optional: true)
  static final int? negative = _Seeded.negative;
  @EnviedField()
  static final bool yes = _Seeded.yes;
  @EnviedField(randomSeed: 1, optional: true)
  static final bool? no = _Seeded.no;
  @EnviedField()
  static final double decimal = _Seeded.decimal;
  @EnviedField()
  static final num small = _Seeded.small;
  @EnviedField()
  static final Uri link = _Seeded.link;
  @EnviedField()
  static final DateTime date = _Seeded.date;
  @EnviedField(optional: true)
  static final Color? color = _Seeded.color;
  @EnviedField(varName: 'text')
  static final dynamic anything = _Seeded.anything;
  @EnviedField(obfuscate: false, varName: 'text')
  static const String visible = _Seeded.visible;
}

@Envied(path: 'assets/fixture.env', name: 'SeededA', obfuscate: true, randomSeed: 3)
@Envied(path: 'assets/other.env', name: 'SeededB', obfuscate: true, randomSeed: 4)
abstract interface class SeededSeveral {
  @EnviedField()
  abstract final String text;
}
