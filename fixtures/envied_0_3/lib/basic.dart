import 'package:envied/envied.dart';

part 'basic.g.dart';

@Envied(path: 'fixture.env')
abstract class Basic {
  @EnviedField()
  static const String text = _Basic.text;
  @EnviedField()
  static const String exported = _Basic.exported;
  @EnviedField()
  static const String hash = _Basic.hash;
  @EnviedField(varName: 'single')
  static const String renamed = _Basic.renamed;
  @EnviedField()
  static const String empty = _Basic.empty;
  @EnviedField()
  static const String interpolated = _Basic.interpolated;
  @EnviedField()
  static const String backslash = _Basic.backslash;
  @EnviedField()
  static const String unicode = _Basic.unicode;
  @EnviedField()
  static const int number = _Basic.number;
  @EnviedField()
  static const int negative = _Basic.negative;
  @EnviedField()
  static const int hex = _Basic.hex;
  @EnviedField()
  static const double decimal = _Basic.decimal;
  @EnviedField()
  static const double exponent = _Basic.exponent;
  @EnviedField()
  static const double whole = _Basic.whole;
  @EnviedField(varName: 'whole')
  static const num wholeNum = _Basic.wholeNum;
  @EnviedField(varName: 'decimal')
  static const num decimalNum = _Basic.decimalNum;
  @EnviedField()
  static const bool yes = _Basic.yes;
  @EnviedField()
  static const bool? no = _Basic.no;
  @EnviedField(varName: 'text')
  static const dynamic anything = _Basic.anything;
  @EnviedField(varName: 'DRR_FIXTURE_VAR')
  static const String fromSystem = _Basic.fromSystem;
  @EnviedField(defaultValue: 'fall back')
  static const String missingText = _Basic.missingText;
  @EnviedField(defaultValue: 12)
  static const int missingNumber = _Basic.missingNumber;
  @EnviedField(defaultValue: true)
  static const bool missingBool = _Basic.missingBool;
  @EnviedField()
  static const bool YES = _Basic.YES;
}

@Envied(path: 'fixture.env', obfuscate: true)
abstract class Secure {
  @EnviedField()
  static final String text = _Secure.text;
  @EnviedField()
  static final String unicode = _Secure.unicode;
  @EnviedField()
  static final String empty = _Secure.empty;
  @EnviedField()
  static final int number = _Secure.number;
  @EnviedField(varName: 'negative')
  static final int? nullable = _Secure.nullable;
  @EnviedField()
  static final bool yes = _Secure.yes;
  @EnviedField(varName: 'text')
  static final dynamic anything = _Secure.anything;
  @EnviedField(obfuscate: false, varName: 'text')
  static const String visible = _Secure.visible;
}

@Envied(path: 'missing.env', name: 'Renamed')
class NoFile {
  @EnviedField(defaultValue: 'x')
  static const String text = _Renamed.text;
  @EnviedField(defaultValue: 'x', obfuscate: true)
  static final String hidden = _Renamed.hidden;
  static const String notAnnotated = 'x';
}
